import { responderArchivo } from "@/lib/asistente/archivo";
import { validarArchivo } from "@/lib/asistente/archivos";
import { archivosActivos, limiteArchivoBytes } from "@/lib/asistente/capacidades";
import { TIPO_NDJSON, type Evento } from "@/lib/asistente/eventos";
import { limpiarImagen } from "@/lib/asistente/imagen";
import { proveedorActivo } from "@/lib/asistente/llm";
import { leerCuerpoLimitado } from "@/lib/red/cuerpo";
import { LIMITES_ARCHIVO, aplicarLimites, rechazoComun, respuestaError } from "../comun";

/**
 * Archivo adjunto al asistente: una imagen (JPEG, PNG, WebP) o un PDF corto, uno por mensaje.
 *
 *  1. Se valida por su firma de bytes (no por extensión ni tipo declarado), el tamaño y, en PDF, que no esté
 *     cifrado y tenga pocas páginas.
 *  2. Las imágenes se vuelven a codificar en memoria: se comprueba que se puedan decodificar y se les quitan
 *     todos los metadatos (EXIF, GPS).
 *  3. La IA sólo extrae datos (JSON validado); las reglas deciden la respuesta (src/lib/asistente/archivo.ts).
 * Nada se escribe en disco ni en la base de datos (salvo los contadores anónimos de límite de uso).
 */
export const runtime = "nodejs";
export const dynamic = "force-dynamic";
export const maxDuration = 60;

export async function POST(req: Request) {
  const rechazo = rechazoComun(req);
  if (rechazo) return rechazo;
  const proveedor = proveedorActivo();
  if (!archivosActivos() || !proveedor.extraerDeArchivo || !proveedor.configurado()) return respuestaError("Adjuntar archivos no está disponible.", 404);

  const maximo = limiteArchivoBytes();
  let bytes: Uint8Array;
  try {
    bytes = await leerCuerpoLimitado(req, maximo);
  } catch {
    return respuestaError(`El archivo pesa más de ${Math.round(maximo / 1024 / 1024)} MB.`, 413);
  }
  const v = validarArchivo(bytes, req.headers.get("content-type"), maximo);
  if (!v.ok) return respuestaError(v.error, v.status);

  const limite = await aplicarLimites(req, LIMITES_ARCHIVO, "Ya enviaste varios archivos. Intenta más tarde o escribe qué dice el documento.");
  if (limite) return limite;

  let adjunto = { bytes, tipo: v.tipo as string };
  if (v.tipo !== "application/pdf") {
    try {
      adjunto = { bytes: await limpiarImagen(bytes), tipo: "image/jpeg" };
    } catch {
      return respuestaError("La imagen está dañada o no se puede leer.", 422);
    }
  }

  const eventos = responderArchivo(adjunto, proveedor, req.signal);
  const codificador = new TextEncoder();
  const linea = (e: Evento) => codificador.encode(JSON.stringify(e) + "\n");
  const flujo = new ReadableStream<Uint8Array>({
    async pull(c) {
      try {
        const { value, done } = await eventos.next();
        if (done) c.close();
        else c.enqueue(linea(value));
      } catch (e) {
        console.error("[archivo]", (e as Error).message);
        c.enqueue(linea({ t: "error", mensaje: "No pude leer el archivo en este momento." }));
        c.close();
      }
    },
  });
  return new Response(flujo, { headers: { "content-type": TIPO_NDJSON, "cache-control": "no-store" } });
}
