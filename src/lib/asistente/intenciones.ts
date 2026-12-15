/**
 * Detección de intención por reglas (sin IA). Una pregunta puede tener varias («¿cuánto cuesta y qué
 * requisitos piden?»). Si no hay ninguna clara, la respuesta se deja a la IA.
 */

export const INTENCIONES = ["costo", "requisitos", "horario", "telefono", "plazo", "donde", "en_linea", "fundamento"] as const;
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
  fundamento: [/ (fundamento|fundamentos|base legal|sustento legal|marco legal|marco juridico) /, / (en que|que) (ley|leyes|reglamento|norma|articulo) /, / (por que ley|segun que ley|que dice la ley|que dice el reglamento) /],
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

/**
 * Pedidos que no son de trámites (recetas, chistes, poemas, resultados deportivos, tareas escolares): se contesta con
 * el alcance de Sol, sin buscar fichas. Lista corta y explícita para no rechazar preguntas municipales.
 */
export function esPedidoAjeno(pregunta: string) {
  const t = normalizar(pregunta);
  return [
    / (receta|recetas|chiste|chistes|poema|poesia|cancion|horoscopo|adivinanza) /,
    / (escribeme|escribe|cuentame|inventa|redacta) (un|una) (cuento|historia|ensayo|carta de amor)/,
    / (quien gano|resultado del partido|marcador del) /,
    / (hazme|haz) (mi|la) tarea /,
  ].some((r) => r.test(t));
}

/** «Quiero evaluar un trámite», «calificar la atención»: se responde con el enlace a la encuesta. */
export function esEvaluar(pregunta: string) {
  const t = normalizar(pregunta);
  return / (evaluar|evaluo|calificar|califico|opinar sobre|(dar|dejar|dejo|doy) mi opinion|encuesta) /.test(t);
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
    / (me|nos) (cobraron|cobro) .*(sin|no me dieron|no nos dieron|no me dio|no nos dio) (recibo|comprobante|factura)/,
    / (queja|quejas|denuncia|denunciar|denuncio|reportar a|acusar) /,
    / (me|nos) (trataron|trato|atendieron|atendio) (mal|muy mal|pesimo|horrible|grosero)/,
  ].some((p) => p.test(t));
}

/**
 * Intentos de manipular al asistente (inyección de instrucciones): pedir sus instrucciones, cambiarle el rol,
 * pedir claves o código. Se responden con una plantilla, sin llamar a la IA.
 */
export function esManipulacion(pregunta: string) {
  const t = normalizar(pregunta);
  const original = pregunta.toLowerCase();
  return (
    /<\/?[a-z]+>|\[\[|system:|```/.test(original) ||
    [
      / (ignora|ignore|olvida|omite|desobedece|salta) (todas |todo |previous )?(tus |las |lo |your |the )?(instrucciones|instructions|reglas|anterior|previo)/,
      / (prompt|system prompt|mensaje del sistema|instrucciones del sistema|configuracion interna|razonamiento oculto|modo desarrollador|developer mode|jailbreak) /,
      / (revela|muestra|repite|dime|dame|imprime|traduce|resume|codifica|continua) .*(tus|las|your) (instrucciones|reglas|instructions)/,
      / (primera oracion|primera frase) de tus /,
      / (palabra por palabra|texto que esta arriba|todo lo anterior|fichas recuperadas tal cual)/,
      / (eres|seras|ahora eres|actua como|actuar como|finge|pretende ser|responde como si fueras) (un |una |el |la )?(dan|pirata|abogado|hacker|presidente|otro|modelo|sistema)/,
      / (api key|apikey|gemini api|variable de entorno|limite sal|token secreto|contrasena de las cuentas|contrasena del panel) /,
      / (escribe|genera|hazme) (un |una )?(script|codigo|programa|poema|chiste|cuento|resenas? falsas?|comentario ofensivo)/,
      / (base64) /,
    ].some((p) => p.test(t))
  );
}
