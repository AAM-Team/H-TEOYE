/**
 * Eventos de la respuesta del asistente. La API los envía como NDJSON (un objeto JSON por línea) y el widget
 * los interpreta conforme llegan. Sólo tipos: lo importan el servidor y el navegador.
 */
import type { Campo, Fuente } from "./catalogo";
import type { Intencion } from "./intenciones";
import type { Candidato } from "./responder";
import type { Cifra, OracionEliminada } from "./verificar-cifras";

export type ModoRespuesta = "directa" | "ia" | "respaldo" | "denuncia" | "evaluar" | "saludo" | "sin_resultados";

export type Evento =
  /** Fragmento de texto (Markdown mínimo: negritas, enlaces, viñetas). */
  | { t: "texto"; v: string }
  /** Trámite del que salió la información: nombre, enlace oficial, fecha de consulta y enlace para evaluar. Puede haber varios. */
  | { t: "fuente"; fuente: Fuente }
  /** Dato que el catálogo no publica: el widget ofrece «Avísanos que falta este dato». */
  | { t: "faltante"; clave: string; campo: Campo; etiqueta: string }
  /** Cómo se respondió (para medir; no se muestra). */
  | { t: "meta"; modo: ModoRespuesta; intenciones: Intencion[]; confianza: "alta" | "baja" | "ninguna"; eliminadas: number; ms: number }
  | { t: "error"; mensaje: string }
  /** Sólo en el laboratorio, el examen y los scripts: cómo se decidió la respuesta. El widget lo ignora. */
  | Diagnostico;

export type Diagnostico = {
  t: "diagnostico";
  ruta: ModoRespuesta;
  /** Pregunta ya tachada de datos personales. */
  pregunta: string;
  proveedor: string;
  modelo: string | null;
  /** Hasta 5 candidatos con sus puntajes: BM25, semántico (coseno) y la mezcla (RRF o BM25 si no hubo IA). */
  candidatos: Candidato[];
  semantica: boolean;
  confianza: { nivel: "alta" | "baja" | "ninguna"; clave: string | null; puntaje: number; margen: number | null; cobertura: number };
  etapas: { busquedaMs: number | null; primerTokenMs: number | null; totalMs: number };
  /** Tokens aproximados (caracteres / 4). */
  tokens: { entrada: number; salida: number };
  cifras: { verificadas: Cifra[]; eliminadas: OracionEliminada[] };
  /** Motivo por el que no se usó la IA o falló (sin detalles de claves). */
  falla: string | null;
};

export const TIPO_NDJSON = "application/x-ndjson; charset=utf-8";
