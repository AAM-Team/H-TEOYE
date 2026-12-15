import base from "./tramites-hermosillo.json";
import { DEPENDENCIAS } from "@/lib/catalogo/dependencias";
import { nombreDependenciaLegible, nombreLegible, normalizarTexto, rutaEvaluacion, textoLegible } from "@/lib/catalogo/reglas";
import equivalencias from "@/lib/catalogo/equivalencias.json";
import { fundamentoDe, type FundamentoLegal } from "./fundamento";

/**
 * Catálogo del asistente: los trámites del Portal de Trámites del Ayuntamiento, tal como los extrae
 * `npm run asistente:extraer`, con utilidades puras (sin red ni base de datos) para las respuestas.
 */

export type Tramite = {
  clave: string;
  nombre: string;
  dependencia: string;
  sector: string;
  modalidad: string;
  objetivo: string;
  aplicaA: string;
  requisitos: string;
  documentos: string;
  fundamento?: string;
  fundamentoCobro?: string;
  costo: string;
  plazo: string;
  vigencia: string;
  documentoObtenido: string;
  horario: string;
  telefono: string;
  correo: string;
  domicilio: string;
  formato: string;
  enlaceEnLinea: string;
  enlaceOficial?: string;
};

export const TRAMITES: readonly Tramite[] = base.tramites as Tramite[];
export const FUENTE_TRAMITES = base._fuente;
/** Fecha (AAAA-MM-DD) de la última extracción del portal. */
export const FECHA_EXTRACCION = base._extraido;
export const URL_DENUNCIAS = "https://denuncias.hermosillo.gob.mx/";
export const URL_HDIGITAL = "https://hdigital.hermosillo.gob.mx/";
export const TOTAL_TRAMITES = TRAMITES.length;

const POR_CLAVE = new Map(TRAMITES.map((t) => [t.clave, t]));
export const tramitePorClave = (clave: string) => POR_CLAVE.get(clave);

/** «15 de diciembre de 2026». */
export function fechaLegible(iso = FECHA_EXTRACCION) {
  const [a, m, d] = iso.split("-").map(Number);
  return new Intl.DateTimeFormat("es-MX", { day: "numeric", month: "long", year: "numeric", timeZone: "UTC" }).format(Date.UTC(a, m - 1, d));
}

/* ---------- Nombres legibles ---------- */

const NOMBRE_VERIFICADO = new Map(equivalencias.tramites.map((e) => [e.clave, e.nombre]));
const DEPENDENCIA = new Map(DEPENDENCIAS.map((d) => [d.portal, d]));

export const nombreTramite = (t: Tramite) => NOMBRE_VERIFICADO.get(t.clave) ?? nombreLegible(t.nombre);
export const nombreDependencia = (t: Tramite) => DEPENDENCIA.get(t.dependencia)?.nombre ?? nombreDependenciaLegible(t.dependencia);
export const slugDependencia = (t: Tramite) => DEPENDENCIA.get(t.dependencia)?.slug ?? null;

/** Dirección en mayúscula inicial por palabra («GALEANA 39 CENTENARIO» → «Galeana 39 Centenario»). */
export function direccionLegible(texto: string) {
  return nombreDependenciaLegible(texto.replace(/\s+/g, " ").trim());
}

/* ---------- Campos y datos faltantes ---------- */

export const CAMPOS = {
  costo: "el costo",
  requisitos: "los requisitos",
  plazo: "el plazo de respuesta",
  horario: "el horario de atención",
  telefono: "el teléfono",
  domicilio: "la dirección de la oficina",
  correo: "el correo de contacto",
  vigencia: "la vigencia",
  fundamento: "el fundamento legal",
} as const;
export type Campo = keyof typeof CAMPOS;
export const LISTA_CAMPOS = Object.keys(CAMPOS) as Campo[];

/** Valores que el portal usa como «sin dato». «INDEFINIDO» sí es un dato publicado (se dice tal cual). */
const VACIOS = new Set(["", "n a", "na", "no aplica", "ninguno", "sin informacion", "sin dato", "no especificado", "pendiente", "por definir"]);

/** ¿El portal publica este dato del trámite? */
export function tieneDato(t: Tramite, campo: Campo) {
  const valor = normalizarTexto(String(t[campo] ?? ""));
  return !VACIOS.has(valor);
}

/** Campos que el trámite no publica (para la ficha y el observatorio). */
export const camposFaltantes = (t: Tramite) => LISTA_CAMPOS.filter((c) => !tieneDato(t, c));

/** Frase estándar cuando falta un dato. */
export function fraseFaltante(t: Tramite, campo: Campo) {
  const contacto = [
    tieneDato(t, "telefono") && `llama al ${telefonosLegibles(t.telefono).join(" o al ")}`,
    tieneDato(t, "correo") && `escribe a ${t.correo.trim().toLowerCase()}`,
  ].filter(Boolean);
  return (
    `El Ayuntamiento no publica ${CAMPOS[campo]} de este trámite en su portal.` +
    (contacto.length ? ` Para confirmarlo, ${contacto.join(" o ")}.` : ` Para confirmarlo, consulta la ficha en ${FUENTE_TRAMITES}.`)
  );
}

/** Teléfonos del portal sin repetir, en formato «662 212 3847». */
export function telefonosLegibles(texto: string) {
  const numeros = [...new Set((texto.match(/\d[\d\s-]{6,}\d/g) ?? []).map((n) => n.replace(/\D/g, "")).filter((n) => n.length >= 7))];
  return numeros.map((n) => (n.length === 10 ? `${n.slice(0, 3)} ${n.slice(3, 6)} ${n.slice(6)}` : n));
}

/** Texto legible de un campo largo (requisitos, horario, costo, plazo), sin cambiar cifras. */
export const campoLegible = (t: Tramite, campo: "requisitos" | "horario" | "costo" | "plazo" | "vigencia" | "documentoObtenido" | "objetivo") =>
  textoLegible(String(t[campo] ?? ""));

/* ---------- Fuente ---------- */

export type Fuente = {
  clave: string;
  nombre: string;
  dependencia: string;
  enlaceOficial: string;
  evaluar: string;
  consultado: string;
  /** Fundamento legal publicado por el portal y documentos oficiales que cita (data/corpus-legal.json). */
  fundamento?: FundamentoLegal | null;
};

export function fuenteDe(t: Tramite): Fuente {
  return {
    clave: t.clave,
    nombre: nombreTramite(t),
    dependencia: nombreDependencia(t),
    enlaceOficial: t.enlaceOficial || FUENTE_TRAMITES,
    evaluar: rutaEvaluacion(t.clave),
    consultado: fechaLegible(),
    fundamento: fundamentoDe(t),
  };
}

/** Ficha en texto para el contexto del modelo (incluye todos los datos verificables). */
export function fichaParaModelo(t: Tramite) {
  const slug = slugDependencia(t);
  const lineas = [
    `### ${nombreTramite(t)} (${t.clave})`,
    `Dependencia: ${nombreDependencia(t)}`,
    `Sector: ${t.sector} · Modalidad: ${t.modalidad || "No especificada"}`,
    t.objetivo && `Descripción: ${t.objetivo}`,
    t.aplicaA && `A quién aplica: ${t.aplicaA}`,
    `Requisitos: ${tieneDato(t, "requisitos") ? `\n${t.requisitos.slice(0, 1800)}${t.requisitos.length > 1800 ? "\n[…lista completa en el portal]" : ""}` : "NO PUBLICADO"}`,
    t.documentos && `Datos y documentos adicionales: ${t.documentos.slice(0, 600)}`,
    `Costo: ${tieneDato(t, "costo") ? t.costo : "NO PUBLICADO"}`,
    `Plazo de respuesta: ${tieneDato(t, "plazo") ? t.plazo.slice(0, 300) : "NO PUBLICADO"}`,
    tieneDato(t, "vigencia") && `Vigencia: ${t.vigencia}`,
    t.documentoObtenido && `Documento que obtienes: ${t.documentoObtenido}`,
    `Horario: ${tieneDato(t, "horario") ? t.horario : "NO PUBLICADO"}`,
    `Domicilio: ${tieneDato(t, "domicilio") ? t.domicilio : "NO PUBLICADO"}`,
    `Teléfono: ${tieneDato(t, "telefono") ? t.telefono : "NO PUBLICADO"}`,
    tieneDato(t, "correo") && `Correo: ${t.correo}`,
    t.enlaceEnLinea && `Hacerlo en línea: ${t.enlaceEnLinea}`,
    `Fundamento legal (publicado por el portal): ${tieneDato(t, "fundamento") ? (t.fundamento ?? "").slice(0, 700) : "NO PUBLICADO"}`,
    `Evaluar este trámite en H-TEOYE: ${rutaEvaluacion(t.clave)}`,
    slug && `Evaluar otro trámite de esta dependencia: /dependencias/${slug}`,
  ];
  return lineas.filter(Boolean).join("\n");
}

export const RESUMEN_DEPENDENCIAS = (() => {
  const conteo = new Map<string, number>();
  for (const t of TRAMITES) conteo.set(t.dependencia, (conteo.get(t.dependencia) ?? 0) + 1);
  return [...conteo.entries()]
    .sort((a, b) => b[1] - a[1])
    .map(([d, n]) => `${DEPENDENCIA.get(d)?.nombre ?? d} (${n})`)
    .join("; ");
})();
