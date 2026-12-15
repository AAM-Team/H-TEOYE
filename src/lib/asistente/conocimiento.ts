import "server-only";
import indiceEmbeddings from "./embeddings-tramites.json";
import { TRAMITES, type Tramite } from "./catalogo";
import { buscarBM25 } from "./busqueda";
import type { LlmProvider } from "./llm/tipos";

/**
 * Recuperación híbrida (RAG) sobre el Portal de Trámites de Hermosillo:
 *  1. BM25 léxico (src/lib/asistente/busqueda.ts, sin red, siempre disponible).
 *  2. Similitud semántica con los embeddings del proveedor: los de los trámites están precalculados en
 *     embeddings-tramites.json (npm run asistente:indexar); en cada consulta sólo se calcula el de la pregunta.
 * Ambas listas se combinan con Reciprocal Rank Fusion. Si los embeddings fallan, se usa sólo BM25.
 */

const archivo = indiceEmbeddings as { modelo: string; dimensiones: number; vectores: Record<string, string> };

function vectoresPara(proveedor: LlmProvider) {
  const e = proveedor.embeddings;
  if (!e || archivo.modelo !== e.modelo || archivo.dimensiones !== e.dimensiones) return null;
  return TRAMITES.map((t) => {
    const b64 = archivo.vectores[t.clave];
    return b64 ? new Int8Array(Buffer.from(b64, "base64")) : null;
  });
}

const cache = new Map<string, (Int8Array | null)[] | null>();

/** Tras un 429 de cuota se deja de pedir embeddings un rato y se usa sólo BM25. */
let pausaSemanticaHasta = 0;

async function buscarSemantico(consulta: string, proveedor: LlmProvider, limite = 10) {
  if (!cache.has(proveedor.nombre)) cache.set(proveedor.nombre, vectoresPara(proveedor));
  const vectores = cache.get(proveedor.nombre);
  if (!vectores || !proveedor.configurado() || !proveedor.embeddings || Date.now() < pausaSemanticaHasta) return [];
  try {
    const [q] = await proveedor.embeddings.calcular([consulta], "consulta");
    return vectores
      .map((v, i) => {
        if (!v) return { i, s: -1 };
        // Coseno: cada vector int8 tiene su propia escala, así que se divide entre su norma.
        let s = 0;
        let n = 0;
        for (let k = 0; k < v.length; k++) {
          s += v[k] * q[k];
          n += v[k] * v[k];
        }
        return { i, s: s / (Math.sqrt(n) || 1) };
      })
      .sort((a, b) => b.s - a.s)
      .slice(0, limite);
  } catch (e) {
    const mensaje = (e as Error).message;
    if (mensaje.includes(" 429")) pausaSemanticaHasta = Date.now() + 60_000;
    console.warn("[asistente] búsqueda semántica no disponible, se usa BM25:", mensaje.slice(0, 120));
    return [];
  }
}

export async function recuperar(consulta: string, proveedor: LlmProvider, limite = 5): Promise<Tramite[]> {
  const [lexico, semantico] = await Promise.all([Promise.resolve(buscarBM25(consulta, 12)), buscarSemantico(consulta, proveedor, 12)]);
  const RRF = 60;
  const total = new Map<number, number>();
  lexico.forEach((r, rango) => total.set(r.i, (total.get(r.i) ?? 0) + 1 / (RRF + rango)));
  semantico.forEach((r, rango) => total.set(r.i, (total.get(r.i) ?? 0) + 1 / (RRF + rango)));
  return [...total.entries()]
    .sort((a, b) => b[1] - a[1])
    .slice(0, limite)
    .map(([i]) => TRAMITES[i]);
}
