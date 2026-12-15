import { z } from "zod";
import { tramitePorClave } from "@/lib/asistente/catalogo";
import { contarValoracion } from "@/lib/asistente/contadores";
import type { ModoRespuesta } from "@/lib/asistente/eventos";
import { aplicarLimites, rechazoComun, respuestaError } from "../comun";

/**
 * «¿Te sirvió?» de una respuesta de Sol: suma 1 al contador anónimo (modo + trámite citado + sí/no + día).
 * Sin texto libre ni IP (el límite de uso guarda sólo un hash salado).
 */
export const runtime = "nodejs";
export const dynamic = "force-dynamic";

const MODOS = ["directa", "ia", "respaldo", "denuncia", "evaluar", "saludo", "sin_resultados", "aclaracion", "fuera_de_ambito", "rechazo"] as const satisfies readonly ModoRespuesta[];

const cuerpoSchema = z
  .object({
    modo: z.enum(MODOS),
    clave: z.string().regex(/^HMO-\d{5}$/).nullable(),
    util: z.boolean(),
  })
  .strict();

const HORA = 60 * 60_000;

export async function POST(req: Request) {
  const rechazo = rechazoComun(req);
  if (rechazo) return rechazo;
  if (Number(req.headers.get("content-length") ?? 0) > 256) return respuestaError("Solicitud no válida.", 413);
  const datos = cuerpoSchema.safeParse(await req.json().catch(() => null));
  if (!datos.success) return respuestaError("Solicitud no válida.", 400);
  const { modo, clave, util } = datos.data;
  if (clave && !tramitePorClave(clave)) return respuestaError("Solicitud no válida.", 400);
  const limitado = await aplicarLimites(
    req,
    [
      { ambito: "valoracion-hora", maximo: 30, ventanaMs: HORA },
      { ambito: "valoracion-global", maximo: Number(process.env.ASISTENTE_LIMITE_DIARIO ?? 1500), ventanaMs: 24 * HORA, global: true },
    ],
    "Enviaste muchas valoraciones seguidas. Intenta más tarde.",
  );
  if (limitado) return limitado;
  try {
    await contarValoracion(modo, clave, util);
  } catch (e) {
    console.error("[valoracion]", (e as Error).message.slice(0, 120));
    return respuestaError("No pudimos registrar tu respuesta. Intenta más tarde.", 503);
  }
  return Response.json({ ok: true }, { headers: { "cache-control": "no-store" } });
}
