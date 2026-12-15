import { CAMPOS, fichaParaModelo, fuenteDe, nombreTramite, tieneDato, type Campo, type Tramite } from "./catalogo";
import { buscarBM25, confianzaDe, tokenizar, tramiteDe, type Confianza } from "./busqueda";
import type { Diagnostico, Evento, ModoRespuesta } from "./eventos";
import { detectarIntenciones, esEvaluar, esQuejaODenuncia, esSaludo, type Intencion } from "./intenciones";
import type { LlmProvider, MensajeChat } from "./llm/tipos";
import { SALUDO, SIN_RESULTADOS, fichaOficial, respuestaDenuncia, respuestaDirecta, respuestaEvaluar } from "./plantillas";
import { INSTRUCCIONES, sistemaConFichas } from "./prompt";
import { crearVerificadorFlujo, verificarRespuesta, type Cifra, type OracionEliminada } from "./verificar-cifras";
import { redactarDatosPersonales } from "@/lib/validaciones/datos-personales";

/**
 * Orquestador del asistente «Sol». Independiente de HTTP: lo usan la ruta /api/asistente, el laboratorio,
 * el examen de calidad y los scripts de terminal.
 *
 *  1. Saludos, quejas o denuncias y «quiero evaluar»: plantilla, sin IA.
 *  2. Trámite reconocido con confianza alta + intención clara (costo, requisitos, horario, teléfono, plazo,
 *     dónde, en línea): respuesta directa desde la ficha, sin IA.
 *  3. Lo demás: IA con las fichas recuperadas; cada oración pasa por la verificación de cifras.
 *  4. Si la IA no está disponible, falla o tarda demasiado: la ficha oficial del trámite más probable.
 * Toda respuesta con un trámite termina con su fuente (nombre, enlace oficial y fecha de consulta).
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
};

const INTENCION_A_CAMPO: Partial<Record<Intencion, Campo>> = {
  costo: "costo",
  requisitos: "requisitos",
  horario: "horario",
  telefono: "telefono",
  plazo: "plazo",
  donde: "domicilio",
};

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

export async function* responder(entrada: { mensajes: MensajeChat[] }, deps: Dependencias): AsyncGenerator<Evento> {
  const inicio = Date.now();
  const mensajes = prepararMensajes(entrada.mensajes);
  const preguntas = mensajes.filter((m) => m.rol === "usuario").map((m) => m.texto);
  const pregunta = preguntas.at(-1) ?? "";
  const intenciones = detectarIntenciones(pregunta);
  let eliminadas = 0;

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
    yield { t: "meta", modo, intenciones, confianza: nivel, eliminadas, ms };
  }
  const faltantes = (t: Tramite, campos: Campo[]): Evento[] =>
    [...new Set(campos)].map((campo) => ({ t: "faltante", clave: t.clave, campo, etiqueta: CAMPOS[campo] }));

  // 1. Saludos.
  if (esSaludo(pregunta)) {
    yield { t: "texto", v: SALUDO };
    yield* cierre("saludo", "ninguna");
    return;
  }

  const conf = confianzaConContexto(preguntas);
  const tramite = conf.nivel === "alta" ? conf.tramite : null;
  diag.confianza = { nivel: conf.nivel, clave: conf.tramite?.clave ?? null, puntaje: conf.puntaje, margen: Number.isFinite(conf.margen) ? conf.margen : null, cobertura: conf.cobertura };
  if (deps.diagnostico) diag.candidatos = candidatosLexicos(pregunta);

  // 1b. Quejas, cobros indebidos y denuncias: canalización con plantilla.
  if (esQuejaODenuncia(pregunta)) {
    yield { t: "texto", v: respuestaDenuncia(tramite) };
    if (tramite) yield { t: "fuente", fuente: fuenteDe(tramite) };
    yield* cierre("denuncia", conf.nivel);
    return;
  }

  // 1c. «Quiero evaluar»: enlace a la encuesta (del trámite, si se reconoce).
  if (esEvaluar(pregunta) && !intenciones.length) {
    yield { t: "texto", v: respuestaEvaluar(tramite) };
    if (tramite) yield { t: "fuente", fuente: fuenteDe(tramite) };
    yield* cierre("evaluar", conf.nivel);
    return;
  }

  // 2. Respuesta directa desde la ficha.
  if (tramite && intenciones.length) {
    const r = respuestaDirecta(tramite, intenciones);
    const v = verificarRespuesta(r.texto, [fichaParaModelo(tramite), tramite.costo, tramite.horario, tramite.telefono, tramite.plazo]);
    eliminadas = v.eliminadas.length;
    diag.cifras = { verificadas: v.verificadas, eliminadas: v.eliminadas };
    yield { t: "texto", v: v.texto + (eliminadas ? AVISO_ELIMINADAS : "") };
    yield* faltantes(tramite, r.faltantes);
    yield { t: "fuente", fuente: fuenteDe(tramite) };
    yield* cierre("directa", conf.nivel);
    return;
  }

  // 3. IA con las fichas recuperadas.
  const consulta = preguntas.slice(-2).join("\n").slice(0, 1500);
  const inicioBusqueda = Date.now();
  const recuperacion = await deps.recuperar(consulta, deps.proveedor).catch((): Recuperacion => ({ tramites: [], candidatos: [], semantica: false }));
  const fichas = recuperacion.tramites;
  diag.etapas.busquedaMs = Date.now() - inicioBusqueda;
  diag.candidatos = recuperacion.candidatos;
  diag.semantica = recuperacion.semantica;
  // Sin ninguna coincidencia léxica no se muestra una ficha «parecida»: sería un trámite al azar.
  const probable = conf.nivel === "ninguna" ? null : (tramite ?? conf.tramite);

  const respaldo = function* (aviso?: string): Generator<Evento> {
    if (!probable) {
      yield { t: "texto", v: aviso ? `${aviso.replace(/ Esta es.*$/, "")}\n\n${SIN_RESULTADOS}` : SIN_RESULTADOS };
      yield* cierre("sin_resultados", conf.nivel);
      return;
    }
    const f = fichaOficial(probable, { aviso });
    yield { t: "texto", v: f.texto };
    yield* faltantes(probable, f.faltantes);
    yield { t: "fuente", fuente: fuenteDe(probable) };
    yield* cierre("respaldo", conf.nivel);
  };

  if (deps.sinIa || !deps.proveedor.configurado()) {
    diag.falla = deps.sinIa ? "modo sin IA" : "proveedor sin clave";
    yield* respaldo(conf.nivel === "alta" ? undefined : "Esta es la ficha oficial del trámite que más se parece a tu pregunta:");
    return;
  }

  const textosFichas = fichas.map(fichaParaModelo);
  const sistema = sistemaConFichas(textosFichas);
  diag.tokens.entrada = tokensAprox(sistema + mensajes.map((m) => m.texto).join("\n"));
  const verificador = crearVerificadorFlujo([INSTRUCCIONES, ...textosFichas]);
  const limite = AbortSignal.timeout(deps.tiempoMaximoMs ?? 55_000);
  const senal = deps.senal ? AbortSignal.any([deps.senal, limite]) : limite;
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
    // La IA no dijo nada comprobable: se muestra la ficha oficial en su lugar.
    yield* respaldo(eliminadas ? "No pude comprobar los datos de la respuesta. Esta es la ficha oficial del trámite más probable:" : AVISO_RESPALDO);
    return;
  }
  if (eliminadas) yield { t: "texto", v: AVISO_ELIMINADAS };

  // Fuentes: los trámites que la respuesta menciona (por nombre o clave), hasta 3. Si no menciona ninguno, sólo
  // se cita el trámite reconocido con confianza alta: una respuesta «esto no es municipal» no lleva fuente ajena.
  const minusculas = emitido.toLowerCase();
  const mencionados = fichas.filter((t) => emitido.includes(t.clave) || minusculas.includes(nombreTramite(t).toLowerCase())).slice(0, 3);
  if (!mencionados.length && tramite) mencionados.push(tramite);
  for (const t of mencionados) {
    yield* faltantes(
      t,
      intenciones.map((i) => INTENCION_A_CAMPO[i]).filter((c): c is Campo => Boolean(c) && !tieneDato(t, c!)),
    );
    yield { t: "fuente", fuente: fuenteDe(t) };
  }
  yield* cierre("ia", conf.nivel);
}
