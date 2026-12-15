import "server-only";
import { recuperar } from "./conocimiento";
import { PROVEEDORES, PROVEEDORES_REALES, type ProveedorReal } from "./llm";
import { FALLAS, crearProveedorSimulado, type FallaSimulada } from "./llm/mock";
import type { Dependencias, Recuperacion } from "./responder";

/**
 * Configuraciones del asistente para el laboratorio, el examen y los scripts de terminal:
 *  - «sin-ia»: sólo plantillas y fichas oficiales (nunca llama a la IA).
 *  - «simulado»: proveedor falso y determinista (sin red), con fallas simulables.
 *  - «ia»: un proveedor real (Gemini por omisión, o Bedrock). Gasta cuota y necesita sus credenciales.
 */
export type ModoLaboratorio = "sin-ia" | "simulado" | "ia";
export const MODOS: ModoLaboratorio[] = ["sin-ia", "simulado", "ia"];

export type ConfiguracionLaboratorio = { modo: ModoLaboratorio; falla?: FallaSimulada; contextoVacio?: boolean; proveedor?: ProveedorReal };

const sinContexto = async (): Promise<Recuperacion> => ({ tramites: [], candidatos: [], semantica: false });

export function iaDisponible(proveedor: ProveedorReal = "gemini") {
  return PROVEEDORES[proveedor].configurado();
}
export const MENSAJE_SIN_CREDENCIALES: Record<ProveedorReal, string> = {
  gemini: "necesita GEMINI_API_KEY",
  bedrock: "necesita ASISTENTE_BEDROCK_MODELO, AWS_REGION y credenciales de AWS",
};

export function crearDependencias(c: ConfiguracionLaboratorio, senal?: AbortSignal): Dependencias {
  if (!MODOS.includes(c.modo)) throw new Error(`Modo desconocido: ${c.modo}`);
  if (c.falla && !FALLAS.includes(c.falla)) throw new Error(`Falla desconocida: ${c.falla}`);
  const real = c.proveedor ?? "gemini";
  if (!PROVEEDORES_REALES.includes(real)) throw new Error(`Proveedor desconocido: ${real}`);
  if (c.modo === "ia" && !iaDisponible(real)) throw new Error(`El modo «ia» con ${real} ${MENSAJE_SIN_CREDENCIALES[real]}`);
  return {
    proveedor: c.modo === "ia" ? PROVEEDORES[real] : crearProveedorSimulado({ falla: c.falla }),
    recuperar: c.contextoVacio ? sinContexto : recuperar,
    sinIa: c.modo === "sin-ia",
    // Con la falla «tiempo» se baja el límite para ver el respaldo sin esperar 55 s.
    tiempoMaximoMs: c.falla === "tiempo" ? 1500 : 55_000,
    diagnostico: true,
    senal,
  };
}
