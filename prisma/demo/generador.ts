import { PROBLEMAS_POR_CANAL } from "../../src/lib/constantes";

/**
 * Evaluaciones DEMOSTRATIVAS (esDemo = true) para todos los trámites del catálogo. Lo usan `prisma/seed.ts`
 * (base local) y `scripts/generar-seed-demo.ts` (escribe seed.sql para AWS Amplify): así las dos bases se ven igual.
 *
 * Es determinista: con el mismo catálogo siempre produce las mismas filas y los mismos folios, por eso el seed se
 * puede repetir sin duplicar. Nada de esto es información real: los folios empiezan con «DEMO-» y toda fila
 * lleva esDemo = true, que el sitio muestra como «datos demostrativos».
 *
 * Para ver la regla de muestra mínima, alrededor de 1 de cada 8 trámites recibe sólo 2 a 4 evaluaciones (menos de
 * las 5 que se necesitan para publicar su desglose), y el resto entre 6 y 26.
 */
export type Canal = "PRESENCIAL" | "EN_LINEA" | "TELEFONICO";
export type EstadoComentario = "SIN_COMENTARIO" | "PENDIENTE" | "APROBADO" | "RECHAZADO";

export type TramiteDemo = { clave: string; dependenciaSlug: string; modalidad?: "ventanilla" | "en_linea" | "con_formato" | string | null };

export type EvaluacionDemo = {
  clave: string;
  /** Folio ficticio, único por trámite: DEMO-<número de la clave>-<consecutivo>. */
  folio: string;
  trato: number;
  claridad: number;
  facilidad: number;
  rapidez: number;
  satisfaccion: number;
  canal: Canal;
  problemas: string[];
  pagoIndebido: boolean | null;
  comentario: string | null;
  estadoComentario: EstadoComentario;
  /** Hace cuántos días ocurrió (0 a 179); la fecha exacta la pone quien inserta. */
  hace: { dias: number; segundos: number };
};

/** Generador pseudoaleatorio determinista (mulberry32). */
export function prng(semilla: number) {
  let a = semilla;
  return () => {
    a |= 0;
    a = (a + 0x6d2b79f5) | 0;
    let t = Math.imul(a ^ (a >>> 15), 1 | a);
    t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t;
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
}

/** Número entero estable a partir de un texto (para dar a cada dependencia su propio sesgo). */
function hashTexto(s: string) {
  let h = 2166136261;
  for (const c of s) h = Math.imul(h ^ c.charCodeAt(0), 16777619);
  return h >>> 0;
}

const COMENTARIOS_DEMO = [
  "Comentario de demostración: el personal fue amable y resolvió mis dudas.",
  "Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.",
  "Comentario de demostración: no quedaba claro qué documentos debía llevar.",
  "Comentario de demostración: sería útil poder hacer este trámite en línea.",
  "Comentario de demostración: buena atención, instalaciones limpias.",
  "Comentario de demostración: tuve que regresar dos veces por falta de información.",
];

/** Sesgo de calificación por dependencia: diferencias plausibles en los tableros. */
const SESGO_FIJO: Record<string, number> = {
  "tesoreria-municipal": 0.4,
  "agua-de-hermosillo": -0.3,
  "ordenamiento-y-desarrollo-urbano": -0.1,
  "seguridad-publica-transito": -0.5,
  "dif-hermosillo": 0.6,
};
const sesgoDe = (slug: string) => SESGO_FIJO[slug] ?? ((hashTexto(slug) % 1000) / 1000 - 0.5) * 1.1;

function elegirProblemas(azar: () => number, base: number, canal: Canal): string[] {
  const r = azar();
  if (r < 0.2) return []; // no respondió la pregunta
  if (r < 0.2 + Math.max(0.1, (base - 2.5) * 0.25)) return ["NINGUNO"];
  const opciones = PROBLEMAS_POR_CANAL[canal].map((p) => p.valor).filter((v) => v !== "OTRO");
  return opciones.filter(() => azar() < 0.28).slice(0, 3);
}

function elegirCanal(azar: () => number, modalidad: TramiteDemo["modalidad"]): Canal {
  const r = azar();
  if (modalidad === "en_linea") return r < 0.8 ? "EN_LINEA" : r < 0.9 ? "TELEFONICO" : "PRESENCIAL";
  return r < 0.6 ? "PRESENCIAL" : r < 0.8 ? "EN_LINEA" : "TELEFONICO";
}

/** Cuántas evaluaciones demo recibe un trámite. */
function cuantas(azar: () => number) {
  return azar() < 0.125 ? 2 + Math.floor(azar() * 3) : 6 + Math.floor(azar() * 21);
}

const ESTADOS: EstadoComentario[] = ["PENDIENTE", "APROBADO", "APROBADO", "RECHAZADO"];

/** Evaluaciones demo de un trámite. Depende sólo de su clave: agregar trámites no cambia las de los demás. */
export function evaluacionesDemoDe(t: TramiteDemo): EvaluacionDemo[] {
  const numero = t.clave.replace(/\D/g, "");
  const azar = prng(20261111 + Number(numero));
  const n = cuantas(azar);
  const base = 3.4 + sesgoDe(t.dependenciaSlug) + (azar() - 0.5) * 0.6;
  // Tendencia: cada dependencia mejora poco a poco en los últimos seis meses (entre 0.2 y 0.9 estrellas en total,
  // según la dependencia), para que la gráfica de evolución muestre algo y no una línea plana.
  const pendiente = 0.2 + (((hashTexto(t.dependenciaSlug) >>> 3) % 100) / 100) * 0.7;
  let tendencia = 0;
  const estrella = (ajuste = 0) => Math.min(5, Math.max(1, Math.round(base + tendencia + ajuste + (azar() - 0.5) * 2.4)));
  const filas: EvaluacionDemo[] = [];
  for (let k = 1; k <= n; k++) {
    const hace = { dias: Math.floor(azar() * 180), segundos: Math.floor(azar() * 36_000) };
    tendencia = pendiente * (0.5 - hace.dias / 180);
    const conComentario = azar() < 0.28;
    const canal = elegirCanal(azar, t.modalidad);
    filas.push({
      clave: t.clave,
      folio: `DEMO-${numero}-${String(k).padStart(3, "0")}`,
      trato: estrella(0.3),
      claridad: estrella(-0.2),
      facilidad: estrella(-0.4),
      rapidez: estrella(-0.5),
      satisfaccion: estrella(),
      canal,
      problemas: elegirProblemas(azar, base, canal),
      pagoIndebido: azar() < 0.3 ? null : azar() < (t.dependenciaSlug === "seguridad-publica-transito" ? 0.08 : 0.02),
      comentario: conComentario ? COMENTARIOS_DEMO[Math.floor(azar() * COMENTARIOS_DEMO.length)] : null,
      estadoComentario: conComentario ? ESTADOS[Math.floor(azar() * ESTADOS.length)] : "SIN_COMENTARIO",
      hace,
    });
  }
  return filas;
}

/** Fecha de referencia fija: el mismo seed produce las mismas fechas. */
export const FECHA_REFERENCIA = "2026-12-15T18:00:00Z";
export const fechaDe = (e: EvaluacionDemo, referencia = Date.parse(FECHA_REFERENCIA)) =>
  new Date(referencia - e.hace.dias * 86_400_000 - e.hace.segundos * 1000);
