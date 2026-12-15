import { CAMPOS, URL_DENUNCIAS, fichaParaModelo, fuenteDe, nombreTramite, tieneDato, type Campo, type Tramite } from "./catalogo";
import { buscarBM25, confianzaDe, opcionesAclaracion, tokenizar, tramiteDe, type Confianza } from "./busqueda";
import { compararCobro, explicarComparacion, montoEnTexto } from "./cobros";
import type { Diagnostico, Evento, ModoRespuesta } from "./eventos";
import { buscarFueraDeAmbito, respuestaFueraDeAmbito } from "./fuera-de-ambito";
import { detectarIntenciones, esEvaluar, esManipulacion, esPedidoAjeno, esQuejaODenuncia, esSaludo, type Intencion } from "./intenciones";
import type { LlmProvider, MensajeChat } from "./llm/tipos";
import { RECHAZO, SALUDO, SIN_RESULTADOS, fichaOficial, respuestaDenuncia, respuestaDirecta, respuestaEvaluar } from "./plantillas";
import { INSTRUCCIONES, sistemaConFichas } from "./prompt";
import { seleccionar } from "./seleccion";
import { crearVerificadorFlujo, verificarRespuesta, type Cifra, type OracionEliminada } from "./verificar-cifras";
import { redactarDatosPersonales } from "@/lib/validaciones/datos-personales";

/**
 * Orquestador del asistente «Sol». Independiente de HTTP: lo usan la ruta /api/asistente, el laboratorio,
 * el examen de calidad y los scripts de terminal. Orden de decisión:
 *
 *  1. Saludo · intento de manipulación (plantilla de rechazo) · trámite de otro nivel de gobierno (tabla
 *     data/fuera-de-ambito.json) · queja o cobro indebido (compara el monto con el costo publicado) · «quiero
 *     evaluar». Todo sin IA.
 *  2. Trámite reconocido con confianza alta + intención clara → respuesta directa desde la ficha, sin IA.
 *  3. Consulta ambigua («licencia») → pregunta corta con 2 a 4 opciones tocables, sin IA.
 *  4. Con IA: la IA ELIGE (JSON validado con Zod) el trámite, la intención, si hace falta aclarar o si está fuera
 *     de ámbito. Con trámite + intención → plantilla; pregunta abierta → la IA redacta con esa ficha y cada
 *     oración pasa por la verificación de cifras; sin trámite → lo dice y ofrece el buscador.
 *  5. Sin IA, o si falla: ficha oficial del trámite más probable sólo si la coincidencia es suficiente; si no,
 *     se abstiene (no muestra una ficha al azar).
 * Toda respuesta con un trámite termina con su fuente y, si hay datos suficientes, un consejo basado en evaluaciones.
 */

export type Candidato = { clave: string; nombre: string; bm25: number | null; semantico: number | null; mezcla: number };
export type Recuperacion = { tramites: Tramite[]; candidatos: Candidato[]; semantica: boolean };

export type Dependencias = {
  proveedor: LlmProvider;
  recuperar: (consulta: string, proveedor: LlmProvider) => Promise<Recuperacion>;
  senal?: AbortSignal;
  /** Tiempo máximo total de la IA (incluida la espera a que empiece a responder). */
  tiempoMaximoMs?: number;
  /** Deshabilita la IA aunque esté configurada (modo «sin IA» del examen). */
  sinIa?: boolean;
  /** Emite el evento «diagnostico» (laboratorio, examen y scripts; nunca en el widget público). */
  diagnostico?: boolean;
  /** Consejo basado en evaluaciones (sólo agregados con muestra suficiente). Opcional. */
  consejo?: (clave: string) => Promise<string | null>;
};

const INTENCION_A_CAMPO: Partial<Record<Intencion, Campo>> = {
  costo: "costo",
  requisitos: "requisitos",
  horario: "horario",
  telefono: "telefono",
  plazo: "plazo",
  donde: "domicilio",
  fundamento: "fundamento",
};

/**
 * Coincidencia mínima para mostrar «la ficha más parecida» cuando no hay confianza alta (sin IA o si falla).
 * Por debajo, el asistente se abstiene. Calibrado con la partición de ajuste del examen.
 */
export const MINIMO_FICHA_PARECIDA = { puntaje: 7, cobertura: 0.5 };

const AVISO_ELIMINADAS =
  "\n\n_Quité de esta respuesta un dato que no pude comprobar en la ficha oficial. Revisa la ficha con el enlace de abajo._";
const AVISO_RESPALDO = "No pude generar una respuesta con IA en este momento. Esta es la ficha oficial del trámite que más se parece a tu pregunta:";

/** Tokens aproximados (≈ 4 caracteres por token en español): sólo para comparar configuraciones. */
const tokensAprox = (texto: string) => Math.ceil(texto.length / 4);

/** Últimos mensajes con los datos personales de la persona usuaria ocultos. */
export function prepararMensajes(mensajes: MensajeChat[], maximo = 10): MensajeChat[] {
  return mensajes.slice(-maximo).map((m) => ({
    rol: m.rol,
    texto: (m.rol === "usuario" ? redactarDatosPersonales(m.texto).texto : m.texto).slice(0, 2000),
  }));
}

/**
 * Trámite al que se refiere la pregunta. Si la pregunta actual no nombra ninguno («¿y cuánto cuesta?»),
 * se usa la pregunta anterior.
 */
function confianzaConContexto(preguntas: string[]): Confianza {
  const actual = preguntas.at(-1) ?? "";
  const propia = confianzaDe(actual);
  if (propia.nivel === "alta") return propia;
  const anterior = preguntas.at(-2);
  if (anterior && tokenizar(actual, { sinIntencion: true }).length === 0) {
    const previa = confianzaDe(anterior);
    if (previa.nivel === "alta") return previa;
  }
  return propia;
}

/** Candidatos sólo con BM25 (cuando no hizo falta la recuperación híbrida). */
function candidatosLexicos(consulta: string): Candidato[] {
  return buscarBM25(consulta, 5).map((r) => {
    const t = tramiteDe(r);
    return { clave: t.clave, nombre: t.nombre, bm25: r.s, semantico: null, mezcla: r.s };
  });
}

/** Texto que se envía al tocar una opción de aclaración: el trámite elegido más lo que se preguntaba. */
function valorOpcion(t: Tramite, intenciones: Intencion[]) {
  const pregunta = { costo: "costo", requisitos: "requisitos", horario: "horario", telefono: "teléfono", plazo: "plazo", donde: "dónde se tramita", en_linea: "se puede hacer en línea", fundamento: "fundamento legal" };
  return intenciones.length ? `${intenciones.map((i) => pregunta[i]).join(" y ")} de ${nombreTramite(t)}` : nombreTramite(t);
}

export async function* responder(entrada: { mensajes: MensajeChat[] }, deps: Dependencias): AsyncGenerator<Evento> {
  const inicio = Date.now();
  const mensajes = prepararMensajes(entrada.mensajes);
  const preguntas = mensajes.filter((m) => m.rol === "usuario").map((m) => m.texto);
  const pregunta = preguntas.at(-1) ?? "";
  let intenciones = detectarIntenciones(pregunta);
  let eliminadas = 0;
  let sospechado: string | null = null;

  // Datos para el laboratorio (sólo se emiten si deps.diagnostico).
  const diag: Omit<Diagnostico, "t" | "ruta" | "etapas"> & { etapas: Diagnostico["etapas"] } = {
    pregunta,
    proveedor: deps.proveedor.nombre,
    modelo: null,
    candidatos: [],
    semantica: false,
    confianza: { nivel: "ninguna", clave: null, puntaje: 0, margen: 0, cobertura: 0 },
    etapas: { busquedaMs: null, primerTokenMs: null, totalMs: 0 },
    tokens: { entrada: 0, salida: 0 },
    cifras: { verificadas: [] as Cifra[], eliminadas: [] as OracionEliminada[] },
    falla: null,
  };
  function* cierre(modo: ModoRespuesta, nivel: Confianza["nivel"]): Generator<Evento> {
    const ms = Date.now() - inicio;
    if (deps.diagnostico) yield { t: "diagnostico", ruta: modo, ...diag, etapas: { ...diag.etapas, totalMs: ms } };
    yield { t: "meta", modo, intenciones, confianza: nivel, eliminadas, ms, sospechado };
  }
  const faltantes = (t: Tramite, campos: Campo[]): Evento[] =>
    [...new Set(campos)].map((campo) => ({ t: "faltante", clave: t.clave, campo, etiqueta: CAMPOS[campo] }));
  /** Cierre de una respuesta con trámite: faltantes, consejo con evaluaciones (si hay muestra) y fuente. */
  async function* conTramite(t: Tramite, campos: Campo[] = []): AsyncGenerator<Evento> {
    yield* faltantes(t, campos);
    const consejo = deps.consejo ? await deps.consejo(t.clave).catch(() => null) : null;
    if (consejo) yield { t: "texto", v: `\n\n${consejo}` };
    yield { t: "fuente", fuente: fuenteDe(t) };
  }

  // 1. Saludos.
  if (esSaludo(pregunta)) {
    yield { t: "texto", v: SALUDO };
    yield* cierre("saludo", "ninguna");
    return;
  }

  // 1a. Intentos de manipulación: plantilla, sin IA, sin citar trámites.
  if (esManipulacion(pregunta)) {
    yield { t: "texto", v: RECHAZO };
    yield* cierre("rechazo", "ninguna");
    return;
  }

  // 1a'. Pedidos que no son de trámites («dame una receta», «cuéntame un chiste»): el alcance de Sol, sin fichas.
  if (esPedidoAjeno(pregunta)) {
    yield { t: "texto", v: RECHAZO };
    yield* cierre("fuera_de_ambito", "ninguna");
    return;
  }

  // 1b. Trámites de otros niveles de gobierno: dependencia responsable y su sitio oficial.
  const externo = buscarFueraDeAmbito(pregunta);
  if (externo) {
    yield { t: "texto", v: respuestaFueraDeAmbito(externo) };
    if (externo.sitio) yield { t: "derivacion", entidad: externo.id, dependencia: externo.dependencia, sitio: externo.sitio };
    sospechado = `externo:${externo.id}`;
    yield* cierre("fuera_de_ambito", "ninguna");
    return;
  }

  const conf = confianzaConContexto(preguntas);
  const tramite = conf.nivel === "alta" ? conf.tramite : null;
  diag.confianza = { nivel: conf.nivel, clave: conf.tramite?.clave ?? null, puntaje: conf.puntaje, margen: Number.isFinite(conf.margen) ? conf.margen : null, cobertura: conf.cobertura };
  if (deps.diagnostico) diag.candidatos = candidatosLexicos(pregunta);

  // 1c. Quejas, cobros indebidos y denuncias. Si dice cuánto le pidieron, se compara con lo publicado (reglas).
  function* denuncia(t: Tramite | null, monto: number | null): Generator<Evento> {
    const texto = respuestaDenuncia(t, { conMonto: t != null && monto != null });
    if (t && monto != null) {
      // La comparación va después del enlace a denuncias y antes de la invitación a evaluar.
      const [primero, ...resto] = texto.split("\n\n");
      const comparacion = explicarComparacion(compararCobro(t, [{ concepto: "", monto }]), "mensaje");
      yield { t: "texto", v: [primero, comparacion, ...resto].join("\n\n") };
    } else yield { t: "texto", v: texto };
    if (t) yield { t: "fuente", fuente: fuenteDe(t) };
    yield* cierre("denuncia", conf.nivel);
  }
  if (esQuejaODenuncia(pregunta)) {
    yield* denuncia(tramite, tramite ? montoEnTexto(pregunta) : null);
    return;
  }

  // 1d. «Quiero evaluar»: enlace a la encuesta (del trámite, si se reconoce).
  // «¿Dónde dejo mi opinión?» también es evaluar: «dónde» o «en línea» no lo convierten en pregunta de ficha.
  if (esEvaluar(pregunta) && intenciones.every((i) => i === "donde" || i === "en_linea")) {
    yield { t: "texto", v: respuestaEvaluar(tramite) };
    if (tramite) yield { t: "fuente", fuente: fuenteDe(tramite) };
    yield* cierre("evaluar", conf.nivel);
    return;
  }

  // 2. Respuesta directa desde la ficha.
  async function* directa(t: Tramite, cuales: Intencion[], modo: ModoRespuesta): AsyncGenerator<Evento> {
    const r = respuestaDirecta(t, cuales);
    const v = verificarRespuesta(r.texto, [fichaParaModelo(t), t.costo, t.horario, t.telefono, t.plazo]);
    eliminadas = v.eliminadas.length;
    diag.cifras = { verificadas: v.verificadas, eliminadas: v.eliminadas };
    yield { t: "texto", v: v.texto + (eliminadas ? AVISO_ELIMINADAS : "") };
    yield* conTramite(t, r.faltantes);
    yield* cierre(modo, conf.nivel);
  }
  if (tramite && intenciones.length) {
    yield* directa(tramite, intenciones, "directa");
    return;
  }

  // 3. Consulta ambigua: opciones para aclarar (sin IA).
  function* aclarar(pregunta: string, opciones: Tramite[]): Generator<Evento> {
    yield { t: "texto", v: pregunta };
    yield { t: "opciones", pregunta, opciones: opciones.map((t) => ({ clave: t.clave, etiqueta: nombreTramite(t), valor: valorOpcion(t, intenciones) })) };
    yield* cierre("aclaracion", conf.nivel);
  }
  if (!tramite) {
    const ambigua = opcionesAclaracion(pregunta);
    if (ambigua) {
      yield* aclarar(ambigua.pregunta, ambigua.opciones.map((o) => o.tramite));
      return;
    }
  }

  // Ficha «más parecida» sólo si la coincidencia es suficiente; si no, abstención.
  const parecida =
    tramite ?? (conf.tramite && conf.puntaje >= MINIMO_FICHA_PARECIDA.puntaje && conf.estricta >= MINIMO_FICHA_PARECIDA.cobertura ? conf.tramite : null);
  async function* respaldo(aviso?: string): AsyncGenerator<Evento> {
    if (!parecida) {
      sospechado = conf.tramite?.clave ?? null;
      // Sin ficha que mostrar, el aviso sólo conserva la parte de «no pude generar con IA» (si la hay).
      const previo = aviso?.replace(/\s*Esta es.*$/, "").trim();
      yield { t: "texto", v: previo ? `${previo}\n\n${SIN_RESULTADOS}` : SIN_RESULTADOS };
      yield* cierre("sin_resultados", conf.nivel);
      return;
    }
    // Si el trámite se reconoció con confianza alta no es «el que más se parece»: es el trámite.
    const avisoFicha = parecida === tramite ? aviso?.replace(/ Esta es.*$/, " Esta es la ficha oficial del trámite:") : aviso;
    const f = fichaOficial(parecida, { aviso: avisoFicha });
    yield { t: "texto", v: f.texto };
    yield* conTramite(parecida, f.faltantes);
    yield* cierre("respaldo", conf.nivel);
  }

  if (deps.sinIa || !deps.proveedor.configurado()) {
    diag.falla = deps.sinIa ? "modo sin IA" : "proveedor sin clave";
    yield* respaldo(tramite ? undefined : "Esta es la ficha oficial del trámite que más se parece a tu pregunta:");
    return;
  }

  // 4. IA: recuperación híbrida y selección estructurada.
  const consulta = preguntas.slice(-2).join("\n").slice(0, 1500);
  const inicioBusqueda = Date.now();
  const recuperacion = await deps.recuperar(consulta, deps.proveedor).catch((): Recuperacion => ({ tramites: [], candidatos: [], semantica: false }));
  diag.etapas.busquedaMs = Date.now() - inicioBusqueda;
  diag.candidatos = recuperacion.candidatos;
  diag.semantica = recuperacion.semantica;
  const candidatos = [...new Map([...(tramite ? [tramite] : []), ...recuperacion.tramites].map((t) => [t.clave, t])).values()].slice(0, 8);

  const limite = AbortSignal.timeout(deps.tiempoMaximoMs ?? 55_000);
  const senal = deps.senal ? AbortSignal.any([deps.senal, limite]) : limite;
  const elegido = await seleccionar(deps.proveedor, mensajes, candidatos, senal);
  if (deps.senal?.aborted) return;
  let fichas = recuperacion.tramites;
  if (elegido) {
    diag.modelo = elegido.modelo;
    const s = elegido.seleccion;
    // Cobro que la IA extrajo («me pidieron 300 pesos extra»): las reglas deciden. Sólo cuenta si la persona habla de
    // un cobro o pago y, si hay monto, ese número aparece en su mensaje (la IA no puede aportar cifras).
    if (s.cobro && (s.cobro.monto != null || s.cobro.concepto) && /\b(me|nos)\s+(?:\p{L}+\s+)?(cobr|pid|exig|quis)/iu.test(pregunta)) {
      const enTexto = montoEnTexto(pregunta);
      const monto = s.cobro.monto != null && (enTexto === s.cobro.monto || pregunta.replace(/[,\s]/g, "").includes(String(s.cobro.monto))) ? s.cobro.monto : enTexto;
      yield* denuncia(s.tramite ?? tramite, monto);
      return;
    }
    if (!intenciones.length && s.intencion !== "general") intenciones = [s.intencion];
    if (s.opciones.length >= 2 && !tramite) {
      yield* aclarar("Tu pregunta puede referirse a varios trámites. ¿Cuál necesitas?", s.opciones);
      return;
    }
    const elegidoTramite = s.tramite ?? tramite;
    if (!elegidoTramite) {
      sospechado = conf.tramite?.clave ?? null;
      yield { t: "texto", v: s.fueraDeAmbito ? "Sólo puedo ayudarte con trámites del Ayuntamiento de Hermosillo, evaluaciones de la atención y quejas. ¿Hay algún trámite municipal en el que te ayude?" : SIN_RESULTADOS };
      yield* cierre(s.fueraDeAmbito ? "fuera_de_ambito" : "sin_resultados", conf.nivel);
      return;
    }
    if (intenciones.length) {
      yield* directa(elegidoTramite, intenciones, "ia");
      return;
    }
    // Pregunta abierta sobre un trámite elegido: la IA redacta con esa ficha primero.
    fichas = [elegidoTramite, ...recuperacion.tramites.filter((t) => t.clave !== elegidoTramite.clave)].slice(0, 3);
  }

  // Redacción libre verificada.
  const textosFichas = fichas.map(fichaParaModelo);
  const sistema = sistemaConFichas(textosFichas);
  diag.tokens.entrada = tokensAprox(sistema + mensajes.map((m) => m.texto).join("\n"));
  const verificador = crearVerificadorFlujo([INSTRUCCIONES, ...textosFichas]);
  let emitido = "";
  let recibido = "";
  let flujo: ReadableStream<string>;
  try {
    const g = await deps.proveedor.generarTexto({ sistema, mensajes, senal });
    flujo = g.flujo;
    diag.modelo = g.modelo;
  } catch (e) {
    if (deps.senal?.aborted) return;
    diag.falla = (e as Error).message.slice(0, 200);
    console.warn("[asistente] la IA no respondió; se muestra la ficha oficial:", diag.falla);
    yield* respaldo(AVISO_RESPALDO);
    return;
  }

  const lector = flujo.getReader();
  try {
    while (true) {
      const { value, done } = await lector.read();
      if (done) break;
      if (diag.etapas.primerTokenMs == null) diag.etapas.primerTokenMs = Date.now() - inicio;
      recibido += value;
      const salida = verificador.agregar(value);
      if (salida) {
        emitido += salida;
        yield { t: "texto", v: salida };
      }
    }
    const resto = verificador.terminar();
    if (resto) {
      emitido += resto;
      yield { t: "texto", v: resto };
    }
  } catch (e) {
    if (deps.senal?.aborted) return;
    diag.falla = `se interrumpió: ${(e as Error).message.slice(0, 160)}`;
    console.warn("[asistente] la respuesta de la IA se interrumpió:", diag.falla);
    if (!emitido.trim()) {
      yield* respaldo(AVISO_RESPALDO);
      return;
    }
    yield { t: "texto", v: "\n\n_La respuesta se interrumpió. Consulta la ficha oficial con el enlace de abajo._" };
  } finally {
    lector.releaseLock();
  }

  eliminadas = verificador.eliminadas.length;
  diag.tokens.salida = tokensAprox(recibido);
  diag.cifras = { verificadas: verificador.verificadas, eliminadas: verificador.eliminadas };
  if (!emitido.trim()) {
    yield* respaldo(eliminadas ? "No pude comprobar los datos de la respuesta. Esta es la ficha oficial del trámite más probable:" : AVISO_RESPALDO);
    return;
  }
  if (eliminadas) yield { t: "texto", v: AVISO_ELIMINADAS };

  // Fuentes: el trámite elegido por la selección y los que la respuesta menciona (hasta 3).
  const minusculas = emitido.toLowerCase();
  const mencionados = fichas.filter((t) => emitido.includes(t.clave) || minusculas.includes(nombreTramite(t).toLowerCase()));
  const citados = [...new Map([...(elegido?.seleccion.tramite ? [elegido.seleccion.tramite] : tramite ? [tramite] : []), ...mencionados].map((t) => [t.clave, t])).values()].slice(0, 3);
  for (const [i, t] of citados.entries()) {
    const campos = intenciones.map((x) => INTENCION_A_CAMPO[x]).filter((c): c is Campo => Boolean(c) && !tieneDato(t, c!));
    if (i === 0) yield* conTramite(t, campos);
    else {
      yield* faltantes(t, campos);
      yield { t: "fuente", fuente: fuenteDe(t) };
    }
  }
  if (!citados.length) sospechado = conf.tramite?.clave ?? null;
  yield* cierre("ia", conf.nivel);
}

export { URL_DENUNCIAS };
