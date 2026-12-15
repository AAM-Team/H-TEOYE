import "server-only";
import { Prisma } from "@prisma/client";
import { DIMENSIONES, MIN_MUESTRA, PROBLEMAS } from "@/lib/constantes";
import { prisma } from "@/lib/prisma";

/**
 * Consejo breve para el asistente a partir de las evaluaciones ciudadanas de un trámite: sólo agregados, sólo si
 * hay al menos MIN_MUESTRA evaluaciones, y marcado como «datos demostrativos» si alguna lo es. Sin cifras inventadas:
 * el promedio y el porcentaje salen de la base de datos.
 */

const CONSEJO_POR_PROBLEMA: Record<string, string> = {
  FILAS_LARGAS: "considera llegar temprano o revisar si se puede hacer en línea",
  REQUISITOS_NO_VISIBLES: "lleva impresa la lista de requisitos oficiales",
  REQUISITOS_EXCESIVOS: "si te piden algo que no está en la lista oficial, pregunta en qué se basa",
  HORARIO_RESTRINGIDO: "confirma el horario por teléfono antes de ir",
  VENTANILLA_EN_VENTANILLA: "pregunta desde el principio a qué ventanilla debes ir",
  COSTOS_EXCESIVOS: "compara el cobro con el costo oficial del portal",
  PLATAFORMA_FALLA: "guarda capturas de pantalla si la plataforma falla",
  DIFICIL_ENCONTRAR: "usa el enlace oficial del trámite",
  SIN_RESPUESTA: "pide un folio y da seguimiento por teléfono",
  TUVO_QUE_IR_EN_PERSONA: "pregunta por teléfono si de verdad hay que ir en persona",
  NO_CONTESTARON: "intenta llamar a primera hora",
};

type Fila = { total: number; demo: number; trato: number; claridad: number; facilidad: number; rapidez: number; satisfaccion: number };

const cache = new Map<string, { hasta: number; valor: string | null }>();
const DURACION_CACHE_MS = 5 * 60_000;

export function redactarConsejo(f: Fila, problema: { clave: string; total: number; respondieron: number } | null) {
  if (f.total < MIN_MUESTRA) return null;
  const promedios = DIMENSIONES.filter((d) => d.clave !== "satisfaccion").map((d) => ({ titulo: d.titulo.toLowerCase(), valor: f[d.clave] }));
  const peor = promedios.sort((a, b) => a.valor - b.valor)[0];
  const demo = f.demo > 0 ? (f.demo === f.total ? " (datos demostrativos)" : ` (incluye ${f.demo} demostrativas)`) : "";
  const partes = [`Según ${f.total} evaluaciones ciudadanas en H-TEOYE${demo}, lo peor calificado de este trámite es ${peor.titulo} (${peor.valor.toFixed(1)} de 5)`];
  const etiqueta = problema && PROBLEMAS.find((p) => p.valor === problema.clave)?.etiqueta;
  if (problema && etiqueta && problema.respondieron >= MIN_MUESTRA) {
    const pct = Math.round((problema.total / problema.respondieron) * 100);
    partes.push(` y el problema más reportado es «${etiqueta.toLowerCase()}» (${pct} % de quienes respondieron)`);
    const consejo = CONSEJO_POR_PROBLEMA[problema.clave];
    if (consejo) partes.push(`. Consejo: ${consejo}`);
  }
  return `💡 ${partes.join("")}.`;
}

export async function consejoDeTramite(clave: string): Promise<string | null> {
  const guardado = cache.get(clave);
  if (guardado && guardado.hasta > Date.now()) return guardado.valor;
  let valor: string | null = null;
  try {
    const [fila] = await prisma.$queryRaw<Fila[]>`
      SELECT count(*)::int AS total, count(*) FILTER (WHERE e."esDemo")::int AS demo,
             avg(e."trato")::float AS trato, avg(e."claridad")::float AS claridad, avg(e."facilidad")::float AS facilidad,
             avg(e."rapidez")::float AS rapidez, avg(e."satisfaccion")::float AS satisfaccion
      FROM "Evaluacion" e JOIN "Tramite" t ON t.id = e."tramiteId"
      WHERE t.clave = ${clave}`;
    if (fila && fila.total >= MIN_MUESTRA) {
      const [problema] = await prisma.$queryRaw<{ clave: string; total: number; respondieron: number }[]>`
        WITH r AS (SELECT e."problemas" FROM "Evaluacion" e JOIN "Tramite" t ON t.id = e."tramiteId" WHERE t.clave = ${clave} AND cardinality(e."problemas") > 0)
        SELECT p::text AS clave, count(*)::int AS total, (SELECT count(*)::int FROM r) AS respondieron
        FROM r, unnest(r."problemas") AS p WHERE p <> 'NINGUNO' AND p <> 'OTRO'
        GROUP BY 1 ORDER BY 2 DESC LIMIT 1`;
      valor = redactarConsejo(fila, problema ?? null);
    }
  } catch (e) {
    if (!(e instanceof Prisma.PrismaClientInitializationError)) console.warn("[consejo]", (e as Error).message.slice(0, 120));
  }
  cache.set(clave, { hasta: Date.now() + DURACION_CACHE_MS, valor });
  return valor;
}
