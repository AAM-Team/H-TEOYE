import { z } from "zod";
import { recuperar } from "@/lib/asistente/conocimiento";
import { contarSinRespuesta } from "@/lib/asistente/contadores";
import { TIPO_NDJSON, type Evento } from "@/lib/asistente/eventos";
import { proveedorActivo } from "@/lib/asistente/llm";
import { responder } from "@/lib/asistente/responder";
import { consejoDeTramite } from "@/lib/consultas/consejos";
import { consumirCupoCompartido } from "@/lib/limite-compartido";
import { ipCliente } from "@/lib/red/ip-cliente";
import { mismoOrigen } from "@/lib/red/origen";

/**
 * API del asistente «Sol». Responde en NDJSON (un evento JSON por línea; ver src/lib/asistente/eventos.ts).
 *
 * Capas de protección (en orden):
 *  1. Interruptor de apagado (ASISTENTE_DESACTIVADO=1).
 *  2. Sólo mismo origen (src/lib/red/origen.ts). Bloquea el uso desde otras páginas.
 *  3. Encabezado propio obligatorio + Content-Type JSON (fuerza preflight CORS, que no se concede).
 *  4. Tamaño máximo del cuerpo y validación estricta con zod.
 *  5. Límites compartidos en PostgreSQL: por IP (ráfaga y por hora) y tope diario global
 *     para proteger la cuota y el costo de la IA. La IP sale de src/lib/red/ip-cliente.ts.
 *  6. Se ocultan datos personales antes de enviarlos a la IA (responder.ts).
 *  7. Instrucciones contra inyección de prompt, verificación de cifras y tiempo máximo de respuesta.
 *  8. Las consultas sin respuesta se cuentan de forma anónima (src/lib/asistente/contadores.ts): modo y clave, sin texto.
 * Sin clave de IA el asistente sigue respondiendo desde las fichas oficiales.
 * Los errores nunca exponen detalles internos.
 */

export const runtime = "nodejs";
export const dynamic = "force-dynamic";
export const maxDuration = 60;

const MAX_BYTES = 24 * 1024;
const MAX_CARACTERES_MENSAJE = 1000;
const MAX_CARACTERES_TOTAL = 8000;
const LIMITE_RAFAGA = { maximo: 8, ventanaMs: 60_000 };
const LIMITE_HORA = { maximo: 60, ventanaMs: 60 * 60_000 };
const LIMITE_DIARIO_GLOBAL = Number(process.env.ASISTENTE_LIMITE_DIARIO ?? 1500);
const TIEMPO_MAXIMO_MS = 55_000;
/** Debe coincidir con el que envía components/asistente/asistente-flotante.tsx. */
const ENCABEZADO_CLIENTE = "x-hteoye-asistente";

const cuerpoSchema = z
  .object({
    mensajes: z
      .array(
        z
          .object({
            rol: z.enum(["usuario", "asistente"]),
            texto: z.string().trim().min(1).max(MAX_CARACTERES_MENSAJE * 4),
          })
          .strict(),
      )
      .min(1)
      .max(20),
  })
  .strict()
  .refine((c) => c.mensajes.at(-1)?.rol === "usuario", "El último mensaje debe ser de la persona usuaria")
  .refine((c) => c.mensajes.filter((m) => m.rol === "usuario").every((m) => m.texto.length <= MAX_CARACTERES_MENSAJE), "Mensaje demasiado largo")
  .refine((c) => c.mensajes.reduce((s, m) => s + m.texto.length, 0) <= MAX_CARACTERES_TOTAL * 3, "Conversación demasiado larga");

const SIN_CACHE = { "cache-control": "no-store", "x-content-type-options": "nosniff" };

function error(mensaje: string, status: number, extra: Record<string, string> = {}) {
  return Response.json({ error: mensaje }, { status, headers: { ...SIN_CACHE, ...extra } });
}

async function leerCuerpo(req: Request): Promise<unknown> {
  const declarado = Number(req.headers.get("content-length") ?? 0);
  if (declarado > MAX_BYTES) throw new Error("grande");
  if (!req.body) return null;
  const lector = req.body.getReader();
  const trozos: Uint8Array[] = [];
  let total = 0;
  while (true) {
    const { value, done } = await lector.read();
    if (done) break;
    total += value.byteLength;
    if (total > MAX_BYTES) {
      lector.cancel().catch(() => {});
      throw new Error("grande");
    }
    trozos.push(value);
  }
  const bytes = new Uint8Array(total);
  let pos = 0;
  for (const t of trozos) {
    bytes.set(t, pos);
    pos += t.byteLength;
  }
  return JSON.parse(new TextDecoder().decode(bytes));
}

export async function POST(req: Request) {
  if (process.env.ASISTENTE_DESACTIVADO === "1") return error("El asistente está en mantenimiento. Vuelve más tarde.", 503);

  if (!mismoOrigen(req)) return error("Origen no permitido.", 403);
  if (req.headers.get(ENCABEZADO_CLIENTE) !== "1") return error("Solicitud no válida.", 400);
  if (!req.headers.get("content-type")?.toLowerCase().startsWith("application/json")) return error("Solicitud no válida.", 415);

  let crudo: unknown;
  try {
    crudo = await leerCuerpo(req);
  } catch (e) {
    return (e as Error).message === "grande" ? error("Mensaje demasiado largo.", 413) : error("Solicitud no válida.", 400);
  }
  const datos = cuerpoSchema.safeParse(crudo);
  if (!datos.success) {
    const largo = datos.error.issues.some((i) => /largo|too_big/i.test(`${i.message} ${i.code}`));
    return error(largo ? `Tu mensaje es muy largo (máx. ${MAX_CARACTERES_MENSAJE} caracteres).` : "Mensaje no válido.", 400);
  }

  const ip = ipCliente(req.headers);
  const dia = new Date().toISOString().slice(0, 10);
  // Las tres comprobaciones van en paralelo: una sola espera a la base de datos en lugar de tres.
  const [rafaga, hora, global] = await Promise.all([
    consumirCupoCompartido("asistente-rafaga", ip, LIMITE_RAFAGA.maximo, LIMITE_RAFAGA.ventanaMs),
    consumirCupoCompartido("asistente-hora", ip, LIMITE_HORA.maximo, LIMITE_HORA.ventanaMs),
    consumirCupoCompartido("asistente-global", dia, LIMITE_DIARIO_GLOBAL, 24 * 60 * 60_000),
  ]);
  for (const cupo of [rafaga, hora]) {
    if (!cupo.permitido) {
      return error("Enviaste muchos mensajes seguidos. Espera un momento e inténtalo de nuevo.", 429, {
        "retry-after": String(cupo.reintentarEnS),
      });
    }
  }
  if (!global.permitido) {
    return error("El asistente alcanzó su límite de consultas de hoy. Vuelve mañana o consulta tramites.hermosillo.gob.mx.", 429, {
      "retry-after": String(global.reintentarEnS),
    });
  }

  const eventos = responder(datos.data, {
    proveedor: proveedorActivo(),
    recuperar,
    senal: req.signal,
    tiempoMaximoMs: TIEMPO_MAXIMO_MS,
    consejo: consejoDeTramite,
  });
  const codificador = new TextEncoder();
  const linea = (e: Evento) => codificador.encode(JSON.stringify(e) + "\n");
  const flujo = new ReadableStream<Uint8Array>({
    async pull(controlador) {
      try {
        const { value, done } = await eventos.next();
        if (done) controlador.close();
        else {
          // Consulta sin respuesta: contador anónimo (modo + lo que más se parecía), sin el texto de la pregunta.
          if (value.t === "meta") void contarSinRespuesta(value.modo, value.sospechado);
          controlador.enqueue(linea(value));
        }
      } catch (e) {
        console.error("[asistente]", (e as Error).message);
        controlador.enqueue(linea({ t: "error", mensaje: "No pude responder en este momento. Intenta de nuevo en un momento." }));
        controlador.close();
      }
    },
    cancel() {
      eventos.return(undefined).catch(() => {});
    },
  });
  return new Response(flujo, { headers: { "content-type": TIPO_NDJSON, ...SIN_CACHE } });
}
