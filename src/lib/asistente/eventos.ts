/**
 * Eventos de la respuesta del asistente. La API los envía como NDJSON (un objeto JSON por línea) y el widget
 * los interpreta conforme llegan. Sólo tipos: lo importan el servidor y el navegador.
 */
import type { Campo, Fuente } from "./catalogo";
import type { Intencion } from "./intenciones";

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
  | { t: "error"; mensaje: string };

export const TIPO_NDJSON = "application/x-ndjson; charset=utf-8";
