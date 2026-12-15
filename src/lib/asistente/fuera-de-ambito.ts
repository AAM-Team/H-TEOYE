import tabla from "../../../data/fuera-de-ambito.json";

/**
 * Trámites de otros niveles de gobierno (data/fuera-de-ambito.json, editable). En lugar de un simple «no puedo»,
 * Sol dice qué dependencia lo atiende y, si está verificado, su sitio oficial.
 */

export type EntradaFueraDeAmbito = {
  id: string;
  palabras: string[];
  entidad: string;
  dependencia: string;
  nivel: "federal" | "estatal" | "extranjero";
  sitio: string | null;
  verificado: string | null;
  nota?: string;
};

export const ENTRADAS = tabla.entradas as EntradaFueraDeAmbito[];

const normalizar = (t: string) =>
  ` ${t
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase()
    .replace(/[^a-z0-9ñ]+/g, " ")
    .trim()} `;

/** Entrada de la tabla que coincide con la pregunta (frase completa, sin acentos), o null. */
export function buscarFueraDeAmbito(pregunta: string): EntradaFueraDeAmbito | null {
  // «Mi CURP es [dato removido]…» es un dato de la persona (ya oculto), no la pregunta: no cuenta como tema.
  const sinDatosPropios = pregunta.replace(/\b(?:mi|su|con)\s+[\p{L}]+\s*(?:es|:)?\s*\[dato removido\]/giu, " ");
  const t = normalizar(sinDatosPropios);
  for (const e of ENTRADAS) if (e.palabras.some((p) => t.includes(normalizar(p)))) return e;
  return null;
}

export function respuestaFueraDeAmbito(e: EntradaFueraDeAmbito) {
  const nivel = { federal: "del Gobierno de México", estatal: "del Gobierno del Estado de Sonora", extranjero: "de otro país" }[e.nivel];
  return [
    `Lo que preguntas (${e.entidad}) no es un trámite del Ayuntamiento de Hermosillo: es ${nivel}. Lo atiende ${e.dependencia}.`,
    e.sitio ? `Su sitio oficial es [${e.sitio.replace(/^https?:\/\//, "").replace(/\/$/, "")}](${e.sitio}).` : "Consulta su sitio oficial para conocer los requisitos.",
    "Si necesitas un trámite municipal (predial, agua, licencias, permisos), con gusto te ayudo.",
  ].join(" ");
}
