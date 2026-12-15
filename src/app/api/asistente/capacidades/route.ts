import { LIMITE_AUDIO_SEGUNDOS, archivosActivos, limiteArchivoBytes, vozActiva, type Capacidades } from "@/lib/asistente/capacidades";
import { proveedorActivo } from "@/lib/asistente/llm";

/** Qué funciones opcionales del asistente están encendidas (el widget oculta las que no). */
export const dynamic = "force-dynamic";

export function GET() {
  const p = proveedorActivo();
  const conIa = p.configurado();
  const capacidades: Capacidades = {
    voz: vozActiva(),
    transcripcion: vozActiva() && conIa && Boolean(p.transcribir),
    archivos: archivosActivos() && conIa && Boolean(p.extraerDeArchivo),
    maxArchivoBytes: limiteArchivoBytes(),
    maxAudioSegundos: LIMITE_AUDIO_SEGUNDOS,
  };
  return Response.json(capacidades, { headers: { "cache-control": "no-store" } });
}
