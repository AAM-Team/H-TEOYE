import "server-only";
import sharp from "sharp";

/** Lado máximo de la imagen que se envía al proveedor de IA. */
const LADO_MAXIMO = 1600;
/** Rechaza imágenes con dimensiones absurdas (bombas de descompresión). */
const PIXELES_MAXIMOS = 40_000_000;

/**
 * Vuelve a codificar la imagen en memoria: comprueba que de verdad se pueda decodificar (una firma falsa falla
 * aquí), la reduce y QUITA TODOS LOS METADATOS (EXIF, GPS, modelo de cámara): sharp no los copia salvo que se le
 * pida. Nunca escribe en disco.
 */
export async function limpiarImagen(bytes: Uint8Array): Promise<Uint8Array> {
  const salida = await sharp(bytes, { limitInputPixels: PIXELES_MAXIMOS, failOn: "error" })
    .rotate() // aplica la orientación del EXIF antes de descartarlo
    .resize({ width: LADO_MAXIMO, height: LADO_MAXIMO, fit: "inside", withoutEnlargement: true })
    .jpeg({ quality: 85 })
    .toBuffer();
  return new Uint8Array(salida);
}
