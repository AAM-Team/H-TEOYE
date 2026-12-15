import { z } from "zod";
import { LISTA_CAMPOS, tieneDato, tramitePorClave, type Campo } from "@/lib/asistente/catalogo";
import { consumirCupoCompartido } from "@/lib/limite-compartido";
import { prisma } from "@/lib/prisma";
import { ipCliente } from "@/lib/red/ip-cliente";
import { mismoOrigen } from "@/lib/red/origen";

/**
 * «Avísanos que falta este dato»: suma 1 al contador anónimo (trámite + campo + día).
 *
 * Privacidad: no hay texto libre ni se guarda la IP; el límite de uso guarda sólo un hash salado.
 * Cada conexión cuenta una vez por trámite, campo y día; además hay un tope por hora.
 * Sólo se aceptan campos que de verdad faltan en el catálogo (no se puede inflar un dato publicado).
 */
export const runtime = "nodejs";
export const dynamic = "force-dynamic";

const cuerpoSchema = z
  .object({
    clave: z.string().regex(/^HMO-\d{5}$/),
    campo: z.enum(LISTA_CAMPOS as [Campo, ...Campo[]]),
  })
  .strict();

const SIN_CACHE = { "cache-control": "no-store" };
const responder = (cuerpo: Record<string, unknown>, status = 200) => Response.json(cuerpo, { status, headers: SIN_CACHE });

export async function POST(req: Request) {
  if (process.env.ASISTENTE_DESACTIVADO === "1") return responder({ error: "El asistente está en mantenimiento." }, 503);
  if (!mismoOrigen(req)) return responder({ error: "Origen no permitido." }, 403);
  if (req.headers.get("x-hteoye-asistente") !== "1") return responder({ error: "Solicitud no válida." }, 400);
  if (Number(req.headers.get("content-length") ?? 0) > 512) return responder({ error: "Solicitud no válida." }, 413);

  const datos = cuerpoSchema.safeParse(await req.json().catch(() => null));
  if (!datos.success) return responder({ error: "Solicitud no válida." }, 400);
  const { clave, campo } = datos.data;
  const tramite = tramitePorClave(clave);
  if (!tramite || tieneDato(tramite, campo)) return responder({ error: "Ese dato no está marcado como faltante." }, 400);

  const ip = ipCliente(req.headers);
  const [hora, unico] = await Promise.all([
    consumirCupoCompartido("faltante-hora", ip, 20, 60 * 60_000),
    consumirCupoCompartido("faltante-unico", `${ip}|${clave}|${campo}`, 1, 24 * 60 * 60_000),
  ]);
  if (!hora.permitido) return responder({ error: "Enviaste muchos avisos seguidos. Intenta más tarde." }, 429);
  // Un aviso repetido del mismo dato el mismo día se agradece igual, pero no se cuenta dos veces.
  if (!unico.permitido) return responder({ ok: true, repetido: true });

  const dia = new Date(new Date().toISOString().slice(0, 10));
  try {
    await prisma.$executeRaw`
      INSERT INTO "FaltanteCatalogo" ("claveTramite", "campo", "dia", "conteo") VALUES (${clave}, ${campo}, ${dia}, 1)
      ON CONFLICT ("claveTramite", "campo", "dia") DO UPDATE SET "conteo" = "FaltanteCatalogo"."conteo" + 1`;
  } catch (e) {
    console.error("[faltante]", (e as Error).message);
    return responder({ error: "No pudimos registrar el aviso. Intenta más tarde." }, 503);
  }
  return responder({ ok: true });
}
