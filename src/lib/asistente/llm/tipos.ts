/**
 * Interfaz de los proveedores de IA del asistente. El resto del código sólo conoce esta interfaz, así que
 * cambiar de Gemini a otro proveedor (por ejemplo Amazon Bedrock) es agregar un archivo en esta carpeta y
 * elegirlo con ASISTENTE_PROVEEDOR, sin tocar la recuperación, la verificación ni la ruta.
 */

export type MensajeChat = { rol: "usuario" | "asistente"; texto: string };

export type OpcionesGeneracion = {
  /** Instrucciones del sistema (reglas, fichas recuperadas). */
  sistema: string;
  mensajes: MensajeChat[];
  senal?: AbortSignal;
  /** Pide una respuesta en JSON (para salidas estructuradas). */
  json?: boolean;
  temperatura?: number;
};

/** Respuesta en streaming y modelo concreto que la produjo (p. ej. «gemini-3.5-flash»). */
export type Generacion = { flujo: ReadableStream<string>; modelo: string };

export interface LlmProvider {
  readonly nombre: string;
  /** ¿Tiene clave o credenciales para funcionar? Sin ellas el asistente responde sin IA. */
  configurado(): boolean;
  /**
   * Genera la respuesta en streaming (fragmentos de texto). Debe lanzar un error si no consigue empezar a
   * responder: el asistente lo atrapa y muestra la ficha oficial como respaldo.
   */
  generarTexto(opciones: OpcionesGeneracion): Promise<Generacion>;
  /** Embeddings para la búsqueda semántica (opcional: sin ellos se usa sólo BM25). */
  readonly embeddings?: {
    modelo: string;
    dimensiones: number;
    calcular(textos: string[], tarea: "documento" | "consulta"): Promise<number[][]>;
  };
}
