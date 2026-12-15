import corpus from "../../../data/corpus-legal.json";

/**
 * «Fundamento legal» de un trámite. El texto es el que publica el Portal de Trámites en el campo «fundamento» (no se
 * interpreta ni se resume). Si ese texto cita una norma con copia oficial verificada en data/corpus-legal.json, se
 * agrega el enlace al documento con su fecha de verificación. Si no la hay, se muestra el texto sin enlace.
 */
export type DocumentoLegal = {
  id: string;
  nombre: string;
  ambito: "municipal" | "estatal" | "federal";
  patron: string;
  url: string;
  sitio: string;
  paginas: number;
  ultimaReforma: string | null;
  nota?: string;
  verificado: string;
  sha256: string;
};

export const DOCUMENTOS_LEGALES = corpus.documentos as DocumentoLegal[];
export const SIN_FUENTE_OFICIAL = corpus.sinFuenteOficial as { nombre: string; motivo: string }[];

/** Mayúsculas sin acentos, como se comparan los patrones. */
export const normalizarLegal = (t: string) => t.normalize("NFD").replace(/[\u0300-\u036f]/g, "").toUpperCase().replace(/\s+/g, " ");

const PATRONES = DOCUMENTOS_LEGALES.map((d) => ({ d, re: new RegExp(d.patron) }));

/** Documentos oficiales que cita un texto de fundamento (sin repetir, en el orden de la tabla). */
export function documentosCitados(texto: string | undefined | null): DocumentoLegal[] {
  if (!texto?.trim()) return [];
  const t = normalizarLegal(texto);
  return PATRONES.filter((p) => p.re.test(t)).map((p) => p.d);
}

export type FundamentoLegal = {
  /** Texto del portal, tal cual (sólo espacios normalizados), recortado a 700 caracteres. */
  texto: string;
  /** Fundamento del cobro publicado por el portal (campo «fundamentoCobro»), si lo hay. */
  cobro: string | null;
  /** Documentos oficiales citados, con enlace y fecha de verificación. */
  documentos: Pick<DocumentoLegal, "id" | "nombre" | "url" | "sitio" | "verificado" | "ultimaReforma" | "nota">[];
};

export function fundamentoDe(t: { fundamento?: string; fundamentoCobro?: string }): FundamentoLegal | null {
  const texto = (t.fundamento ?? "").replace(/\s+/g, " ").trim();
  if (!texto || /^(n\/?a|no aplica|ninguno|sin dato)\.?$/i.test(texto)) return null;
  const documentos = documentosCitados(`${texto} ${t.fundamentoCobro ?? ""}`).map(({ id, nombre, url, sitio, verificado, ultimaReforma, nota }) => ({
    id,
    nombre,
    url,
    sitio,
    verificado,
    ultimaReforma,
    ...(nota ? { nota } : {}),
  }));
  const recortar = (x: string) => (x.length > 700 ? `${x.slice(0, 697).replace(/\s+\S*$/, "")}…` : x);
  const cobro = (t.fundamentoCobro ?? "").replace(/\s+/g, " ").trim();
  return { texto: recortar(texto), cobro: cobro && !/^(n\/?a|no aplica|ninguno|sin dato)\.?$/i.test(cobro) ? recortar(cobro) : null, documentos };
}

const fechaCorta = (iso: string) =>
  new Intl.DateTimeFormat("es-MX", { dateStyle: "long", timeZone: "UTC" }).format(new Date(`${iso}T12:00:00Z`));

/** Sección de texto para el chat (Markdown). */
export function textoFundamento(f: FundamentoLegal) {
  const docs = f.documentos.map(
    (d) => `- [${d.nombre}](${d.url}) · ${d.sitio}, verificado el ${fechaCorta(d.verificado)}${d.nota ? `. ${d.nota}` : ""}`,
  );
  return [
    `**Fundamento legal** (como lo publica el portal): ${f.texto}`,
    f.cobro ? `**Fundamento del cobro:** ${f.cobro}` : null,
    docs.length ? `Documentos oficiales:\n${docs.join("\n")}` : "No encontramos una copia oficial verificada de estas normas; el texto es el que publica el portal.",
  ]
    .filter(Boolean)
    .join("\n\n");
}
