/**
 * Moderación de lo que entra por voz o por archivo, antes de responder. Reglas fijas y lista corta: amenazas,
 * violencia, insultos graves y contenido sexual. No intenta juzgar quejas legítimas («me trataron mal», «es una
 * corrupción»): ésas se canalizan a denuncias. La IA del proveedor tiene además sus propios filtros (Gemini: SAFETY).
 */
const normalizar = (t: string) =>
  ` ${t
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase()
    .replace(/[^a-z0-9ñ]+/g, " ")
    .trim()} `;

const REGLAS: { motivo: "amenaza" | "insulto" | "sexual"; patron: RegExp }[] = [
  { motivo: "amenaza", patron: / (te voy a|los voy a|lo voy a|la voy a|vamos a) (matar|golpear|quemar|balacear|madrear|partir la madre)/ },
  { motivo: "amenaza", patron: / (bomba|explosivo|balacera|matar a|asesinar a) / },
  { motivo: "insulto", patron: / (hijo de puta|hija de puta|hijos de puta|pinche puto|puta madre|chinga tu madre|chingue su madre|vete a la verga) / },
  { motivo: "sexual", patron: / (porno|pornografia|desnud[ao]s?|sexo explicito|nudes) / },
];

export type Moderacion = { ok: true } | { ok: false; motivo: "amenaza" | "insulto" | "sexual" };

export function moderarTexto(texto: string): Moderacion {
  const t = normalizar(texto);
  const r = REGLAS.find((x) => x.patron.test(t));
  return r ? { ok: false, motivo: r.motivo } : { ok: true };
}

export const MENSAJE_MODERACION =
  "No puedo procesar ese contenido. Si necesitas ayuda con un trámite, escríbeme cuál es. Si estás en riesgo, llama al 911.";
