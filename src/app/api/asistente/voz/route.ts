import { validarAudio } from "@/lib/asistente/archivos";
import { LIMITE_AUDIO_BYTES, vozActiva } from "@/lib/asistente/capacidades";
import { proveedorActivo } from "@/lib/asistente/llm";
import { leerCuerpoLimitado } from "@/lib/red/cuerpo";
import { MENSAJE_MODERACION, moderarTexto } from "@/lib/asistente/moderacion";
import { redactarDatosPersonales } from "@/lib/validaciones/datos-personales";
import { LIMITES_AUDIO, aplicarLimites, rechazoComun, respuestaError } from "../comun";

/**
 * Transcripción de una grabación corta (respaldo cuando el navegador no tiene reconocimiento de voz, como Safari
 * de iOS). El audio llega en el cuerpo, se valida por su firma, se transcribe en memoria y se descarta: no se guarda
 * ni el audio ni el texto. El texto vuelve tachado de datos personales y la persona lo revisa antes de enviarlo
 * (entonces pasa por los mismos límites y el mismo tachado que cualquier mensaje).
 */
export const runtime = "nodejs";
export const dynamic = "force-dynamic";
export const maxDuration = 60;

export async function POST(req: Request) {
  const rechazo = rechazoComun(req);
  if (rechazo) return rechazo;
  const proveedor = proveedorActivo();
  if (!vozActiva() || !proveedor.transcribir || !proveedor.configurado()) return respuestaError("La transcripción de voz no está disponible.", 404);

  let bytes: Uint8Array;
  try {
    bytes = await leerCuerpoLimitado(req, LIMITE_AUDIO_BYTES);
  } catch {
    return respuestaError("La grabación es demasiado larga.", 413);
  }
  const v = validarAudio(bytes, req.headers.get("content-type"), LIMITE_AUDIO_BYTES);
  if (!v.ok) return respuestaError(v.error, v.status);

  const limite = await aplicarLimites(req, LIMITES_AUDIO, "Enviaste muchas grabaciones. Intenta más tarde o escribe tu pregunta.");
  if (limite) return limite;

  try {
    const texto = await proveedor.transcribir({ bytes, tipo: v.tipo }, AbortSignal.any([req.signal, AbortSignal.timeout(45_000)]));
    const limpio = redactarDatosPersonales(texto.replace(/\s+/g, " ").trim().slice(0, 1000)).texto;
    // Moderación antes de devolver el texto: no se muestra ni se guarda lo que la incumple.
    if (!moderarTexto(limpio).ok) return respuestaError(MENSAJE_MODERACION, 422);
    return Response.json({ texto: limpio }, { headers: { "cache-control": "no-store" } });
  } catch (e) {
    console.warn("[voz] no se pudo transcribir:", (e as Error).message.slice(0, 160));
    return respuestaError("No pude entender la grabación. Intenta de nuevo o escribe tu pregunta.", 502);
  }
}
