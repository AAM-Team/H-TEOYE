/**
 * Validación de archivos y audio por su contenido real (firma de bytes), no por la extensión ni por el tipo
 * declarado por el navegador. Módulo puro: no escribe en disco ni en la base de datos.
 */

export const TIPOS_ARCHIVO = ["image/jpeg", "image/png", "image/webp", "application/pdf"] as const;
export const TIPOS_AUDIO = ["audio/webm", "audio/ogg", "audio/mp4", "audio/wav"] as const;
export type TipoArchivo = (typeof TIPOS_ARCHIVO)[number];
export type TipoAudio = (typeof TIPOS_AUDIO)[number];

/** Máximo de páginas de un PDF «corto». */
export const MAX_PAGINAS_PDF = 10;

const empieza = (b: Uint8Array, firma: number[], desde = 0) => firma.every((v, i) => b[desde + i] === v);
const ascii = (s: string) => [...s].map((c) => c.charCodeAt(0));

/** Tipo real según los primeros bytes, o null si no es ninguno de los permitidos. */
export function detectarTipo(b: Uint8Array): TipoArchivo | TipoAudio | null {
  if (b.length < 12) return null;
  if (empieza(b, [0xff, 0xd8, 0xff])) return "image/jpeg";
  if (empieza(b, [0x89, 0x50, 0x4e, 0x47, 0x0d, 0x0a, 0x1a, 0x0a])) return "image/png";
  if (empieza(b, ascii("RIFF")) && empieza(b, ascii("WEBP"), 8)) return "image/webp";
  if (empieza(b, ascii("%PDF-"))) return "application/pdf";
  if (empieza(b, [0x1a, 0x45, 0xdf, 0xa3])) return "audio/webm";
  if (empieza(b, ascii("OggS"))) return "audio/ogg";
  if (empieza(b, ascii("ftyp"), 4)) return "audio/mp4";
  if (empieza(b, ascii("RIFF")) && empieza(b, ascii("WAVE"), 8)) return "audio/wav";
  return null;
}

/** Texto latin1 de una parte del PDF, para buscar marcadores de su estructura. */
function textoPdf(b: Uint8Array) {
  return new TextDecoder("latin1").decode(b);
}

/** ¿El PDF está cifrado o protegido con contraseña? (diccionario /Encrypt en el tráiler). */
export function pdfCifrado(b: Uint8Array) {
  return /\/Encrypt\b/.test(textoPdf(b));
}

/** Número aproximado de páginas (objetos /Type /Page, sin contar /Pages). */
export function paginasPdf(b: Uint8Array) {
  return (textoPdf(b).match(/\/Type\s*\/Page(?![s\w])/g) ?? []).length;
}

/** Tipo base sin parámetros («audio/webm;codecs=opus» → «audio/webm»). */
const tipoBase = (declarado: string | null) => (declarado ?? "").split(";")[0].trim().toLowerCase();

/** Tipos declarados que se aceptan como equivalentes del tipo real. */
const EQUIVALENTES: Record<string, string[]> = {
  "image/jpeg": ["image/jpeg", "image/jpg"],
  "audio/mp4": ["audio/mp4", "audio/m4a", "audio/x-m4a", "audio/aac", "video/mp4"],
  "audio/webm": ["audio/webm", "video/webm"],
  "audio/wav": ["audio/wav", "audio/x-wav", "audio/wave"],
};

export type Validacion<T> = { ok: true; tipo: T } | { ok: false; status: number; error: string };

export function validarArchivo(b: Uint8Array, declarado: string | null, maxBytes: number): Validacion<TipoArchivo> {
  if (!b.length) return { ok: false, status: 400, error: "El archivo está vacío." };
  if (b.length > maxBytes) return { ok: false, status: 413, error: `El archivo pesa más de ${Math.round(maxBytes / 1024 / 1024)} MB.` };
  const real = detectarTipo(b);
  if (!real || !(TIPOS_ARCHIVO as readonly string[]).includes(real)) return { ok: false, status: 415, error: "Sólo se aceptan imágenes JPEG, PNG o WebP y archivos PDF." };
  const base = tipoBase(declarado);
  if (base && !(EQUIVALENTES[real] ?? [real]).includes(base)) return { ok: false, status: 415, error: "El tipo del archivo no coincide con su contenido." };
  if (real === "application/pdf") {
    if (pdfCifrado(b)) return { ok: false, status: 422, error: "El PDF está protegido con contraseña: no se puede leer." };
    if (paginasPdf(b) > MAX_PAGINAS_PDF) return { ok: false, status: 413, error: `El PDF tiene más de ${MAX_PAGINAS_PDF} páginas.` };
  }
  return { ok: true, tipo: real as TipoArchivo };
}

export function validarAudio(b: Uint8Array, declarado: string | null, maxBytes: number): Validacion<TipoAudio> {
  if (!b.length) return { ok: false, status: 400, error: "La grabación está vacía." };
  if (b.length > maxBytes) return { ok: false, status: 413, error: "La grabación es demasiado larga." };
  const real = detectarTipo(b);
  if (!real || !(TIPOS_AUDIO as readonly string[]).includes(real)) return { ok: false, status: 415, error: "Formato de audio no permitido." };
  const base = tipoBase(declarado);
  if (base && !(EQUIVALENTES[real] ?? [real]).includes(base)) return { ok: false, status: 415, error: "El tipo del audio no coincide con su contenido." };
  return { ok: true, tipo: real as TipoAudio };
}
