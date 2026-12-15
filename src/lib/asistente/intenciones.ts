/**
 * Detección de intención por reglas (sin IA). Una pregunta puede tener varias («¿cuánto cuesta y qué
 * requisitos piden?»). Si no hay ninguna clara, la respuesta se deja a la IA.
 */

export const INTENCIONES = ["costo", "requisitos", "horario", "telefono", "plazo", "donde", "en_linea"] as const;
export type Intencion = (typeof INTENCIONES)[number];

const normalizar = (texto: string) =>
  ` ${texto
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase()
    .replace(/[^a-z0-9ñ$]+/g, " ")
    .trim()} `;

/** Patrones sobre el texto normalizado (sin acentos, minúsculas, con espacios a los lados). */
const PATRONES: Record<Intencion, RegExp[]> = {
  costo: [/ cuanto (cuesta|cuestan|cobran|cobra|sale|vale|es|pago|hay que pagar)/, / (costo|costos|precio|precios|tarifa de pago|cobro|cobran|cuesta) /, / (es gratis|gratuito|sin costo|tiene costo|se paga|hay que pagar) /, / \$/],
  requisitos: [/ (requisito|requisitos|requerimientos) /, / que (necesito|ocupo|piden|me piden|debo llevar|llevo|tengo que llevar|documentos|papeles)/, / (papeles|papeleria|documentacion) /],
  horario: [/ (horario|horarios) /, / a que hora/, / (abren|cierran|atienden) /, / (que dias|cuando) (abren|atienden)/, / (sabado|sabados|domingo|fin de semana) /],
  telefono: [/ (telefono|telefonos|tel|whatsapp|celular) /, / (numero de contacto|numero para llamar|a que numero|llamar|marcar) /, / (contacto|correo|email|e mail) /],
  plazo: [/ cuanto (tarda|tardan|tiempo|se tarda|demora|dura el tramite)/, / (plazo|plazos|demora|tardanza) /, / (en cuantos dias|cuantos dias|cuando me lo dan|cuando me lo entregan|cuando sale|cuando esta listo) /],
  donde: [/ (donde|adonde|a donde) /, / (direccion|ubicacion|domicilio|oficina|oficinas|modulo|ventanilla) /, / (como llego|en que lugar) /],
  en_linea: [/ (en linea|por internet|internet|online|en la pagina|sitio web|pagina web|digital|hdigital|desde mi casa|desde casa|desde el celular|por la app|aplicacion) /],
};

export function detectarIntenciones(pregunta: string): Intencion[] {
  const t = normalizar(pregunta);
  return INTENCIONES.filter((i) => PATRONES[i].some((p) => p.test(t)));
}

/** Saludos o agradecimientos sin pregunta: se responden sin buscar trámites. */
export function esSaludo(pregunta: string) {
  const t = normalizar(pregunta).trim();
  return /^(hola|buenas|buenos dias|buenas tardes|buenas noches|que tal|gracias|muchas gracias|ok|okay|va|sale|hey|saludos)( sol)?( gracias)?$/.test(t);
}

/** «Quiero evaluar un trámite», «calificar la atención»: se responde con el enlace a la encuesta. */
export function esEvaluar(pregunta: string) {
  const t = normalizar(pregunta);
  return / (evaluar|calificar|opinar sobre|dar mi opinion|encuesta) /.test(t);
}

/**
 * Menciones de pagos no oficiales, mal trato o corrupción: se canalizan a denuncias.
 * («Me pidieron dinero de más», «mordida», «soborno», «me trataron mal», «quiero poner una queja»).
 */
export function esQuejaODenuncia(pregunta: string) {
  const t = normalizar(pregunta);
  return [
    / (mordida|soborno|sobornar|extorsion|moche|corrupcion|corrupto|corrupta) /,
    / (me|nos) (pidio|pidieron|cobraron|cobro|exigieron|exigio|quisieron cobrar) (dinero|una lana|lana|feria|un dinero|de mas|mas|para)/,
    / (dinero|cobro|cobraron|pago) de mas /,
    / (pago|cobro) (no oficial|indebido|extra|por fuera|aparte)/,
    / (queja|quejas|denuncia|denunciar|denuncio|reportar a|acusar) /,
    / (me|nos) (trataron|trato|atendieron|atendio) (mal|muy mal|pesimo|horrible|grosero)/,
  ].some((p) => p.test(t));
}
