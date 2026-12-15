/**
 * Reglas puras del catálogo de trámites (sin base de datos): nombres legibles, slugs,
 * modalidad y validación de claves. Las usan el importador, las páginas y las pruebas.
 */

export type ModalidadTramite = "VENTANILLA" | "EN_LINEA" | "CON_FORMATO";

/** Campos del catálogo extraído (src/lib/asistente/tramites-hermosillo.json) que usan estas reglas. */
export type TramitePortal = {
  clave: string;
  nombre: string;
  dependencia: string;
  modalidad: string;
  enlaceEnLinea: string;
};

/** Clave pública del Portal de Trámites, p. ej. «HMO-00061». */
export const PATRON_CLAVE_PORTAL = /^HMO-\d{5}$/;
/** Clave anterior del prototipo, p. ej. «agua-tarifa-social». */
export const PATRON_CLAVE_ANTERIOR = /^[a-z0-9]+(?:-[a-z0-9]+)*$/;

/**
 * Limpia una clave recibida en una URL o un filtro. Devuelve null si no tiene la forma de
 * ninguna clave válida (así nunca llega texto arbitrario a la base de datos).
 */
export function normalizarClave(entrada: string | null | undefined): string | null {
  const valor = (entrada ?? "").trim();
  if (!valor || valor.length > 80) return null;
  const mayusculas = valor.toUpperCase();
  if (PATRON_CLAVE_PORTAL.test(mayusculas)) return mayusculas;
  // Parece una clave del portal pero está mal escrita (p. ej. «HMO-0061»): no es una clave anterior.
  if (mayusculas.startsWith("HMO-")) return null;
  const minusculas = valor.toLowerCase();
  if (PATRON_CLAVE_ANTERIOR.test(minusculas)) return minusculas;
  return null;
}

/** Minúsculas sin acentos ni signos, para comparar y buscar. */
export function normalizarTexto(texto: string) {
  return texto
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase()
    .replace(/[^a-z0-9ñ]+/g, " ")
    .trim();
}

export function slugificar(texto: string) {
  return normalizarTexto(texto).replace(/ñ/g, "n").replace(/\s+/g, "-");
}

/** Siglas que se conservan en mayúsculas. */
const SIGLAS = new Set(["DIF", "DRO", "DAP", "CADI", "CMCOP", "CURP", "RFC", "INE", "INM", "INAPAM", "IMSS", "SAT", "CFE", "HDIGITAL", "UMA", "UMAS", "VUMA", "VUMAV", "VSM"]);
/** Nombres propios que llevan mayúscula inicial. */
const PROPIOS = new Map(
  ["Hermosillo", "Sonora", "Ayuntamiento", "Minitas", "Galilea", "México", "Bus"].map((p) => [normalizarTexto(p), p]),
);
/**
 * Correcciones ortográficas de los nombres del portal (acentos que faltan, una errata y un acento de más),
 * según la ortografía de la RAE. La clave es la palabra sin acentos y en minúsculas. El texto oficial
 * no se modifica: sigue en el catálogo extraído y la búsqueda ignora los acentos.
 */
export const ORTOGRAFIA: Readonly<Record<string, string>> = {
  actualizacion: "actualización",
  asesoria: "asesoría",
  asignacion: "asignación",
  autorizacion: "autorización",
  capacitacion: "capacitación",
  cartografias: "cartografías",
  cartograficos: "cartográficos",
  concesion: "concesión",
  deposito: "depósito",
  dia: "día",
  dias: "días",
  dictamen: "dictamen", // el portal escribe «DICTÁMEN» en un trámite
  inscripcion: "inscripción",
  integracion: "integración",
  intervencion: "intervención",
  manifestacion: "manifestación",
  medico: "médico",
  medicos: "médicos",
  opinion: "opinión",
  psicologica: "psicológica",
  publica: "pública",
  publico: "público",
  publicos: "públicos",
  reinscripcion: "reinscripción",
  renovacion: "renovación",
  revision: "revisión",
  tarjeton: "tarjetón",
  tarslado: "traslado", // errata del portal
  tesoreria: "tesorería",
  titulacion: "titulación",
  tramite: "trámite",
  tramites: "trámites",
  via: "vía",
};

const conOrtografia = (minuscula: string) => ORTOGRAFIA[normalizarTexto(minuscula)] ?? minuscula;

/** Palabras que no llevan mayúscula dentro de un nombre propio de dependencia. */
const MENORES = new Set(["de", "del", "la", "las", "los", "el", "y", "e", "o", "u", "a", "en", "para", "por", "con"]);

/**
 * Convierte un nombre oficial en mayúsculas a uno legible en tipo oración y corrige su ortografía con
 * ORTOGRAFIA (p. ej. «ASESORIA LEGAL Y TERAPIA PSICOLOGICA» → «Asesoría legal y terapia psicológica»).
 * Ej.: «REGULARIZACIÓN DE CONSTRUCCIÓN (MENOR A 60 M2)» → «Regularización de construcción (menor a 60 m²)».
 */
export function nombreLegible(oficial: string) {
  const texto = oficial
    .trim()
    .replace(/\s+/g, " ")
    .replace(/\.$/, "")
    // Unidades: «60 M2» → «60 m²», «2.50M» → «2.50 m».
    .replace(/(\d)\s?M2\b/gi, "$1 m²")
    .replace(/(\d)M\b/gi, "$1 m");
  let primera = true;
  return texto.replace(/\p{L}+/gu, (palabra) => {
    let resultado: string;
    if (SIGLAS.has(palabra.toUpperCase())) resultado = palabra.toUpperCase();
    // «H» sola nunca es una palabra en español: «H. Ayuntamiento» (Honorable) o «H Bus» (nombre del programa).
    else if (palabra.toUpperCase() === "H") resultado = "H";
    else {
      const propio = PROPIOS.get(normalizarTexto(palabra));
      const minuscula = conOrtografia(palabra.toLocaleLowerCase("es-MX"));
      resultado = propio ?? (primera ? minuscula.charAt(0).toLocaleUpperCase("es-MX") + minuscula.slice(1) : minuscula);
    }
    primera = false;
    return resultado;
  });
}

/** Nombre legible de una dependencia que no está en la lista: mayúscula inicial en las palabras principales. */
export function nombreDependenciaLegible(oficial: string) {
  const limpio = oficial.replace(/^[A-Z]+_/, "").trim();
  return limpio
    .toLocaleLowerCase("es-MX")
    .split(/\s+/)
    .map((original, i) => {
      if (SIGLAS.has(original.toUpperCase())) return original.toUpperCase();
      const p = conOrtografia(original);
      if (i > 0 && MENORES.has(p)) return p;
      return p.charAt(0).toLocaleUpperCase("es-MX") + p.slice(1);
    })
    .join(" ");
}

export type ModalidadInferida = { modalidad: ModalidadTramite; supuesto: boolean; regla: string };

/**
 * Modalidad del trámite a partir del catálogo. Reglas en orden (documentadas en docs/CATALOGO.md):
 *  1. Tiene enlace para hacerlo en línea, o el portal dice «En línea» → EN_LINEA.
 *  2. Se presenta en la Plataforma Nacional de Transparencia (sitio web) → EN_LINEA.
 *  3. El portal dice «Con formato» → CON_FORMATO.
 *  4. «Personal y en ventanilla» o «Verbalmente» → VENTANILLA.
 *  5. Cualquier otro valor («Escrito libre», «Otro» o vacío) → VENTANILLA, marcado como supuesto.
 * El campo «formato» no se usa: todos los trámites traen un nombre de archivo, así que no distingue.
 */
export function inferirModalidad(t: Pick<TramitePortal, "modalidad" | "enlaceEnLinea">): ModalidadInferida {
  const m = normalizarTexto(t.modalidad ?? "");
  if (t.enlaceEnLinea?.trim() || m.startsWith("en linea")) return { modalidad: "EN_LINEA", supuesto: false, regla: "en línea" };
  if (m === "plataforma nacional de transparencia") return { modalidad: "EN_LINEA", supuesto: false, regla: "plataforma web" };
  if (m === "con formato") return { modalidad: "CON_FORMATO", supuesto: false, regla: "con formato" };
  if (m === "personal y en ventanilla" || m === "verbalmente") return { modalidad: "VENTANILLA", supuesto: false, regla: "presencial" };
  return { modalidad: "VENTANILLA", supuesto: true, regla: `supuesto presencial («${t.modalidad || "sin dato"}»)` };
}

/** ¿El texto de búsqueda coincide con el trámite? Todas las palabras deben aparecer (sin acentos). */
export function coincideBusqueda(consulta: string, ...campos: (string | null | undefined)[]) {
  const palabras = normalizarTexto(consulta).split(" ").filter((p) => p.length > 1);
  if (!palabras.length) return true;
  const texto = normalizarTexto(campos.filter(Boolean).join(" "));
  return palabras.every((p) => texto.includes(p));
}

/** Ruta de la encuesta de un trámite por su clave estable (igual en todas las bases de datos). */
export function rutaEvaluacion(clave: string) {
  return `/evaluar/clave/${encodeURIComponent(clave)}`;
}

/**
 * Texto largo del portal (requisitos, horarios, costos) en tipo oración, línea por línea, con la misma
 * ortografía y siglas que los nombres. No cambia cifras ni palabras.
 */
export function textoLegible(oficial: string) {
  return oficial
    .split(/\r?\n/)
    .map((linea) => linea.trim())
    .filter(Boolean)
    .map((linea) => (/[a-záéíóúñ]/.test(linea) ? linea : nombreLegible(linea) + (linea.endsWith(".") ? "." : "")))
    .join("\n");
}
