/**
 * Escala de calificaciones 1–5: degradado continuo rojo → ámbar → verde.
 *
 * Validada con el script de dataviz (adyacentes): separación con daltonismo ΔE 18.0, visión normal ΔE 18.3.
 * La luminosidad no es monótona (el ámbar es el más claro), así que el número siempre se muestra junto al
 * color: el color nunca es la única señal.
 */
export const PARADAS = ["#b8283a", "#ec7440", "#fad35a", "#3b9f5a", "#0f6538"] as const;
/** Tinta oscura del sitio (--brand-navy-deep). */
export const TINTA = "#06262b";
const BLANCO = "#ffffff";

export type Celda = { fondo: string; texto: string };

/* ---------- Color: sRGB ↔ OKLab y contraste WCAG ---------- */

const aLineal = (c: number) => (c <= 0.04045 ? c / 12.92 : ((c + 0.055) / 1.055) ** 2.4);
const aGamma = (c: number) => (c <= 0.0031308 ? 12.92 * c : 1.055 * c ** (1 / 2.4) - 0.055);
const deHex = (h: string) => [1, 3, 5].map((i) => parseInt(h.slice(i, i + 2), 16) / 255);
const aHex = (rgb: number[]) => "#" + rgb.map((c) => Math.round(Math.min(1, Math.max(0, c)) * 255).toString(16).padStart(2, "0")).join("");

function aOklab(hex: string) {
  const [r, g, b] = deHex(hex).map(aLineal);
  const l = Math.cbrt(0.4122214708 * r + 0.5363325363 * g + 0.0514459929 * b);
  const m = Math.cbrt(0.2119034982 * r + 0.6806995451 * g + 0.1073969566 * b);
  const s = Math.cbrt(0.0883024619 * r + 0.2817188376 * g + 0.6299787005 * b);
  return [0.2104542553 * l + 0.793617785 * m - 0.0040720468 * s, 1.9779984951 * l - 2.428592205 * m + 0.4505937099 * s, 0.0259040371 * l + 0.7827717662 * m - 0.808675766 * s];
}

function deOklab([L, a, b]: number[]) {
  const l = (L + 0.3963377774 * a + 0.2158037573 * b) ** 3;
  const m = (L - 0.1055613458 * a - 0.0638541728 * b) ** 3;
  const s = (L - 0.0894841775 * a - 1.291485548 * b) ** 3;
  return aHex(
    [4.0767416621 * l - 3.3077115913 * m + 0.2309699292 * s, -1.2684380046 * l + 2.6097574011 * m - 0.3413193965 * s, -0.0041960863 * l - 0.7034186147 * m + 1.707614701 * s].map(aGamma),
  );
}

/** Mezcla en OKLab: t = 0 → a, t = 1 → b (igual que color-mix(in oklab, …)). */
export function mezclar(a: string, b: string, t: number) {
  const x = aOklab(a);
  const y = aOklab(b);
  return deOklab(x.map((v, i) => v + (y[i] - v) * t));
}

function luminancia(hex: string) {
  const [r, g, b] = deHex(hex).map(aLineal);
  return 0.2126 * r + 0.7152 * g + 0.0722 * b;
}

/** Razón de contraste WCAG 2.x entre dos colores hexadecimales. */
export function contraste(a: string, b: string) {
  const [x, y] = [luminancia(a), luminancia(b)].sort((m, n) => n - m);
  return (x + 0.05) / (y + 0.05);
}

/**
 * Color continuo para cualquier promedio entre 1 y 5 (mezcla en OKLab entre las dos paradas vecinas).
 * El texto es blanco o tinta oscura, el que tenga más contraste con el fondo. En la zona rojo-naranja
 * (≈1.6) ninguno llega a 4.5:1, así que el texto encima debe ser grande (≥ 18 px) o usar `tintaCalificacion`.
 */
export function colorCalificacion(valor: number | null): Celda {
  if (valor == null) return { fondo: "transparent", texto: "var(--muted-foreground)" };
  const v = Math.max(1, Math.min(5, valor));
  const i = Math.min(3, Math.floor(v - 1));
  const fondo = mezclar(PARADAS[i], PARADAS[i + 1], v - 1 - i);
  return { fondo, texto: contraste(fondo, BLANCO) >= contraste(fondo, TINTA) ? BLANCO : TINTA };
}

/**
 * Versión clara para insignias de texto pequeño: fondo pálido del mismo tono, borde del color pleno y texto
 * oscuro. Siempre supera 4.5:1 (lo comprueba una prueba).
 */
export function tintaCalificacion(valor: number | null): Celda & { borde: string } {
  const c = colorCalificacion(valor);
  if (valor == null) return { ...c, borde: "var(--border)" };
  return { fondo: mezclar(c.fondo, BLANCO, 0.78), texto: TINTA, borde: c.fondo };
}

/** Color fijo de cada estrella en la distribución. */
export const COLOR_ESTRELLA = PARADAS;

/** Degradado CSS para leyendas y barras de escala. */
export const DEGRADADO = `linear-gradient(90deg, ${PARADAS.join(", ")})`;

export type Veredicto = { etiqueta: string; descripcion: string };

/** Traducción a palabras de un promedio, para que cualquier persona lo entienda sin leer números. */
export function veredicto(valor: number | null): Veredicto {
  if (valor == null) return { etiqueta: "Sin datos", descripcion: "Aún no hay suficientes evaluaciones." };
  if (valor >= 4.2) return { etiqueta: "Muy bien", descripcion: "La gran mayoría quedó satisfecha." };
  if (valor >= 3.7) return { etiqueta: "Bien", descripcion: "La mayoría quedó satisfecha." };
  if (valor >= 3.0) return { etiqueta: "Regular", descripcion: "Opiniones divididas: hay que mejorar." };
  if (valor >= 2.3) return { etiqueta: "Mal", descripcion: "Más personas insatisfechas que satisfechas." };
  return { etiqueta: "Muy mal", descripcion: "La mayoría tuvo una mala experiencia." };
}
