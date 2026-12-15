import "server-only";
import { recuperar } from "./conocimiento";
import { proveedorGemini } from "./llm/gemini";
import { FALLAS, crearProveedorSimulado, type FallaSimulada } from "./llm/mock";
import type { Dependencias, Recuperacion } from "./responder";

/**
 * Configuraciones del asistente para el laboratorio, el examen y los scripts de terminal:
 *  - «sin-ia»: sólo plantillas y fichas oficiales (nunca llama a la IA).
 *  - «simulado»: proveedor falso y determinista (sin red), con fallas simulables.
 *  - «ia»: el proveedor real (Gemini). Gasta cuota y necesita GEMINI_API_KEY.
 */
export type ModoLaboratorio = "sin-ia" | "simulado" | "ia";
export const MODOS: ModoLaboratorio[] = ["sin-ia", "simulado", "ia"];

export type ConfiguracionLaboratorio = { modo: ModoLaboratorio; falla?: FallaSimulada; contextoVacio?: boolean };

const sinContexto = async (): Promise<Recuperacion> => ({ tramites: [], candidatos: [], semantica: false });

export function iaDisponible() {
  return proveedorGemini.configurado();
}

export function crearDependencias(c: ConfiguracionLaboratorio, senal?: AbortSignal): Dependencias {
  if (!MODOS.includes(c.modo)) throw new Error(`Modo desconocido: ${c.modo}`);
  if (c.falla && !FALLAS.includes(c.falla)) throw new Error(`Falla desconocida: ${c.falla}`);
  if (c.modo === "ia" && !iaDisponible()) throw new Error("El modo «ia» necesita GEMINI_API_KEY");
  return {
    proveedor: c.modo === "ia" ? proveedorGemini : crearProveedorSimulado({ falla: c.falla }),
    recuperar: c.contextoVacio ? sinContexto : recuperar,
    sinIa: c.modo === "sin-ia",
    // Con la falla «tiempo» se baja el límite para ver el respaldo sin esperar 55 s.
    tiempoMaximoMs: c.falla === "tiempo" ? 1500 : 55_000,
    diagnostico: true,
    senal,
  };
}
