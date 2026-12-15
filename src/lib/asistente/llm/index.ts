import "server-only";
import { proveedorBedrock } from "./bedrock";
import { proveedorGemini } from "./gemini";
import { proveedorSimulado } from "./mock";
import type { LlmProvider } from "./tipos";

export type { LlmProvider, MensajeChat, OpcionesGeneracion } from "./tipos";

/**
 * «simulado» es determinista y no usa red (pruebas, laboratorio y examen sin clave). «bedrock» está preparado pero
 * no se usa salvo que se elija (ASISTENTE_PROVEEDOR=bedrock o --proveedor bedrock en el examen).
 */
export const PROVEEDORES: Record<string, LlmProvider> = { gemini: proveedorGemini, bedrock: proveedorBedrock, simulado: proveedorSimulado };
/** Proveedores reales (con red) que se pueden elegir para el modo «ia» del examen y del laboratorio. */
export const PROVEEDORES_REALES = ["gemini", "bedrock"] as const;
export type ProveedorReal = (typeof PROVEEDORES_REALES)[number];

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
