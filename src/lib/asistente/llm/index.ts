import "server-only";
import { proveedorGemini } from "./gemini";
import type { LlmProvider } from "./tipos";

export type { LlmProvider, MensajeChat, OpcionesGeneracion } from "./tipos";

const PROVEEDORES: Record<string, LlmProvider> = { gemini: proveedorGemini };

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
