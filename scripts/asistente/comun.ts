/**
 * Utilidades compartidas por los scripts de terminal del asistente (chat, examen, ataques, carga).
 * Se ejecutan con `tsx --conditions=react-server` para poder usar los módulos del servidor.
 */
import { config } from "dotenv";
import { appendFileSync, mkdirSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import { MENSAJE_SIN_CREDENCIALES, crearDependencias, iaDisponible, type ModoLaboratorio } from "@/lib/asistente/configuracion";
import { PROVEEDORES_REALES, type ProveedorReal } from "@/lib/asistente/llm";
import type { FallaSimulada } from "@/lib/asistente/llm/mock";
import type { Dependencias } from "@/lib/asistente/responder";

config({ path: ".env.local", quiet: true });
config({ path: ".env", quiet: true });

export type Modo = ModoLaboratorio;

export function argumento(nombre: string, porDefecto?: string) {
  const i = process.argv.indexOf(`--${nombre}`);
  if (i === -1) return porDefecto;
  const v = process.argv[i + 1];
  return v && !v.startsWith("--") ? v : "1";
}

export function leerModo(): Modo {
  const m = argumento("modo", "sin-ia")!;
  if (!["sin-ia", "simulado", "ia"].includes(m)) throw new Error(`--modo debe ser sin-ia, simulado o ia (no «${m}»)`);
  const p = leerProveedor();
  if (m === "ia" && !iaDisponible(p)) throw new Error(`--modo ia con --proveedor ${p} ${MENSAJE_SIN_CREDENCIALES[p]} (en .env.local o el entorno)`);
  return m as Modo;
}

/** --proveedor gemini|bedrock (sólo para --modo ia; por omisión gemini). */
export function leerProveedor(): ProveedorReal {
  const p = argumento("proveedor", "gemini")!;
  if (!(PROVEEDORES_REALES as readonly string[]).includes(p)) throw new Error(`--proveedor debe ser ${PROVEEDORES_REALES.join(" o ")} (no «${p}»)`);
  return p as ProveedorReal;
}

export function dependencias(modo: Modo, opciones: { falla?: FallaSimulada; contextoVacio?: boolean } = {}): Dependencias {
  return crearDependencias({ modo, proveedor: leerProveedor(), ...opciones });
}

/** Carpeta local de registros del laboratorio (ignorada por Git). Nunca guarda claves. */
export const CARPETA_LAB = join(process.cwd(), ".lab");

export function guardarLab(nombre: string, contenido: string, { agregar = false } = {}) {
  mkdirSync(CARPETA_LAB, { recursive: true });
  const ruta = join(CARPETA_LAB, nombre);
  if (agregar) appendFileSync(ruta, contenido);
  else writeFileSync(ruta, contenido);
  return ruta;
}

export const pct = (v: number | null) => (v == null ? "—" : `${(v * 100).toFixed(1)} %`);
export const fechaArchivo = () => new Date().toISOString().replace(/[:.]/g, "-").slice(0, 19);
