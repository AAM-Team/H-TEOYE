/**
 * Dependencias del Portal de Trámites y Servicios del Ayuntamiento de Hermosillo.
 *
 * `portal` es el nombre tal como aparece en el catálogo extraído (tramites-hermosillo.json) y sirve
 * para emparejar. `slug` es el identificador público y estable de H-TEOYE: aparece en las URL
 * (/dependencias/<slug>, /resultados/<slug>), así que no se debe cambiar. Si hace falta, se agrega
 * el anterior a `alias` para que los enlaces viejos sigan funcionando.
 *
 * Las cinco primeras son las participantes originales del prototipo y conservan su slug, nombre y
 * descripción. Las demás usan una descripción genérica: el portal no publica una por dependencia.
 *
 * Si el portal agrega una dependencia nueva que no está aquí, el importador la crea con un slug y un
 * nombre derivados automáticamente y lo avisa en su reporte; conviene agregarla a esta lista.
 */
export type DefinicionDependencia = {
  portal: string;
  slug: string;
  nombre: string;
  nombreCorto: string;
  descripcion?: string;
  alias?: string[];
};

export const DESCRIPCION_GENERICA = "Trámites y servicios publicados en el Portal de Trámites y Servicios del Ayuntamiento.";

export const DEPENDENCIAS: readonly DefinicionDependencia[] = [
  {
    portal: "TESORERIA MUNICIPAL",
    slug: "tesoreria-municipal",
    nombre: "Tesorería Municipal",
    nombreCorto: "Tesorería",
    descripcion: "Trámites de pagos, contribuciones y servicios de recaudación municipal.",
  },
  {
    portal: "AGUA DE HERMOSILLO",
    slug: "agua-de-hermosillo",
    nombre: "Agua de Hermosillo",
    nombreCorto: "Agua de Hermosillo",
    descripcion: "Trámites relacionados con el servicio de agua potable y drenaje.",
  },
  {
    portal: "DIRECCIÓN GENERAL DE ORDENAMIENTO Y DESARROLLO URBANO",
    slug: "ordenamiento-y-desarrollo-urbano",
    nombre: "Dirección General de Ordenamiento y Desarrollo Urbano",
    nombreCorto: "Desarrollo Urbano",
    descripcion: "Trámites de uso de suelo, construcción y ordenamiento territorial.",
    alias: ["ordenamiento-desarrollo-urbano"],
  },
  {
    portal: "SEGURIDAD PÚBLICA",
    slug: "seguridad-publica-transito",
    nombre: "Seguridad Pública — Tránsito",
    nombreCorto: "Tránsito",
    descripcion: "Trámites y servicios de tránsito municipal.",
  },
  {
    portal: "DIF HERMOSILLO",
    slug: "dif-hermosillo",
    nombre: "DIF Hermosillo",
    nombreCorto: "DIF",
    descripcion: "Trámites y servicios de asistencia social y apoyo a las familias.",
  },
  {
    portal: "AGENCIA MUNICIPAL DE ENERGÍA Y CAMBIO CLIMÁTICO DE HERMOSILLO",
    slug: "energia-y-cambio-climatico",
    nombre: "Agencia Municipal de Energía y Cambio Climático de Hermosillo",
    nombreCorto: "Energía y Cambio Climático",
  },
  {
    portal: "PROMOTORA INMOBILIARIA DEL MUNICIPIO DE HERMOSILLO",
    slug: "promotora-inmobiliaria",
    nombre: "Promotora Inmobiliaria del Municipio de Hermosillo",
    nombreCorto: "Promotora Inmobiliaria",
  },
  {
    portal: "INSTITUTO DEL DEPORTE DE HERMOSILLO",
    slug: "instituto-del-deporte",
    nombre: "Instituto del Deporte de Hermosillo",
    nombreCorto: "Instituto del Deporte",
  },
  {
    portal: "DIRECCIÓN GENERAL DE INSPECCIÓN Y VIGILANCIA",
    slug: "inspeccion-y-vigilancia",
    nombre: "Dirección General de Inspección y Vigilancia",
    nombreCorto: "Inspección y Vigilancia",
  },
  {
    portal: "DIRECCIÓN GENERAL DE SERVICIOS PÚBLICOS MUNICIPALES",
    slug: "servicios-publicos-municipales",
    nombre: "Dirección General de Servicios Públicos Municipales",
    nombreCorto: "Servicios Públicos",
  },
  {
    portal: "INSTITUTO MUNICIPAL DE PLANEACIÓN URBANA, MOVILIDAD Y DEL ESPACIO PÚBLICO DE HERMOSILLO",
    slug: "planeacion-urbana-y-movilidad",
    nombre: "Instituto Municipal de Planeación Urbana, Movilidad y del Espacio Público de Hermosillo",
    nombreCorto: "Planeación Urbana y Movilidad",
  },
  {
    portal: "SINDICATURA MUNICIPAL",
    slug: "sindicatura-municipal",
    nombre: "Sindicatura Municipal",
    nombreCorto: "Sindicatura",
  },
  {
    portal: "SECRETARÍA DEL AYUNTAMIENTO",
    slug: "secretaria-del-ayuntamiento",
    nombre: "Secretaría del Ayuntamiento",
    nombreCorto: "Secretaría del Ayuntamiento",
  },
  {
    portal: "DIRECCIÓN GENERAL DE ATENCIÓN A LA MUJER",
    slug: "atencion-a-la-mujer",
    nombre: "Dirección General de Atención a la Mujer",
    nombreCorto: "Atención a la Mujer",
  },
  {
    portal: "CONTRALORÍA MUNICIPAL",
    slug: "contraloria-municipal",
    nombre: "Contraloría Municipal",
    nombreCorto: "Contraloría",
  },
  {
    portal: "DIRECCIÓN GENERAL DE TRANSPARENCIA",
    slug: "transparencia",
    nombre: "Dirección General de Transparencia",
    nombreCorto: "Transparencia",
  },
  {
    portal: "DIRECCIÓN GENERAL DE PARTICIPACIÓN CIUDADANA",
    slug: "participacion-ciudadana",
    nombre: "Dirección General de Participación Ciudadana",
    nombreCorto: "Participación Ciudadana",
  },
  {
    portal: "OFICIALÍA MAYOR",
    slug: "oficialia-mayor",
    nombre: "Oficialía Mayor",
    nombreCorto: "Oficialía Mayor",
  },
  {
    portal: "INSTITUTO MUNICIPAL DE CULTURA Y ARTE",
    slug: "cultura-y-arte",
    nombre: "Instituto Municipal de Cultura y Arte",
    nombreCorto: "Cultura y Arte",
  },
  {
    portal: "ATENCIÓN CIUDADANA",
    slug: "atencion-ciudadana",
    nombre: "Atención Ciudadana",
    nombreCorto: "Atención Ciudadana",
  },
  {
    portal: "CMCOP_CONSEJO MUNICIPAL DE CONCERTACIÓN PARA LA OBRA PÚBLICA",
    slug: "concertacion-obra-publica",
    nombre: "Consejo Municipal de Concertación para la Obra Pública (CMCOP)",
    nombreCorto: "CMCOP",
  },
];

/** Slugs de las dependencias participantes originales (las únicas con datos demostrativos). */
export const SLUGS_ORIGINALES = DEPENDENCIAS.slice(0, 5).map((d) => d.slug);
