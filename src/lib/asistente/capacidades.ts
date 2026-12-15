/**
 * Funciones experimentales del asistente, controladas por variables de entorno. Todas vienen apagadas: sólo se
 * encienden con «1». Se leen al recibir cada petición (no al compilar), así que se pueden cambiar sin volver a
 * desplegar el código.
 *
 *   ASISTENTE_VOZ=1          Abre el micrófono (Permissions-Policy microphone=(self)) para dictar. Usa el
 *                            reconocimiento de voz del navegador y, si no existe, una grabación corta que se
 *                            transcribe con el proveedor de IA (requiere clave).
 *   ASISTENTE_ARCHIVOS=1     Permite adjuntar una imagen (JPEG, PNG, WebP) o un PDF corto (requiere clave).
 *   ASISTENTE_ARCHIVOS_MB    Tamaño máximo del archivo en MB (por defecto 5, entre 1 y 10).
 * Leer en voz alta (speechSynthesis del navegador) no necesita permisos ni servidor: siempre está disponible.
 */

export const LIMITE_AUDIO_SEGUNDOS = 30;
/** 30 s de Opus/AAC caben de sobra en 1 MB. */
export const LIMITE_AUDIO_BYTES = 1024 * 1024;

export type Entorno = Record<string, string | undefined>;

export function vozActiva(e: Entorno = process.env) {
  return e.ASISTENTE_VOZ === "1" && e.ASISTENTE_DESACTIVADO !== "1";
}

export function archivosActivos(e: Entorno = process.env) {
  return e.ASISTENTE_ARCHIVOS === "1" && e.ASISTENTE_DESACTIVADO !== "1";
}

export function limiteArchivoBytes(e: Entorno = process.env) {
  const mb = Number(e.ASISTENTE_ARCHIVOS_MB ?? 5);
  return Math.round((Number.isFinite(mb) ? Math.min(10, Math.max(1, mb)) : 5) * 1024 * 1024);
}

/** Permissions-Policy del sitio: el micrófono sólo se abre (para este mismo sitio) si la voz está activa. */
export function politicaPermisos(e: Entorno = process.env) {
  return `camera=(), microphone=${vozActiva(e) ? "(self)" : "()"}, geolocation=(), payment=(), usb=()`;
}

export type Capacidades = {
  /** Botón de micrófono (dictado del navegador o grabación transcrita). */
  voz: boolean;
  /** Transcripción por IA disponible (respaldo para Safari de iOS y navegadores sin reconocimiento de voz). */
  transcripcion: boolean;
  /** Botón de adjuntar archivo. */
  archivos: boolean;
  maxArchivoBytes: number;
  maxAudioSegundos: number;
};
