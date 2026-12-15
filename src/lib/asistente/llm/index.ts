import "server-only";
import { proveedorGemini } from "./gemini";
import { proveedorSimulado } from "./mock";
import type { LlmProvider } from "./tipos";

export type { LlmProvider, MensajeChat, OpcionesGeneracion } from "./tipos";

/** «simulado» es determinista y no usa red (pruebas, laboratorio y examen sin clave). */
export const PROVEEDORES: Record<string, LlmProvider> = { gemini: proveedorGemini, simulado: proveedorSimulado };

/** Proveedor activo según ASISTENTE_PROVEEDOR (por defecto, gemini). */
export function proveedorActivo(): LlmProvider {
  const nombre = (process.env.ASISTENTE_PROVEEDOR ?? "gemini").trim().toLowerCase();
  const p = PROVEEDORES[nombre];
  if (!p) {
    console.error(`[asistente] Proveedor desconocido «${nombre}»; se usa gemini.`);
    return proveedorGemini;
  }
  return p;
}
