import "server-only";
import { appendFile, mkdir, writeFile } from "node:fs/promises";
import { join } from "node:path";
import { z } from "zod";
import { MODOS } from "@/lib/asistente/configuracion";
import { laboratorioActivo } from "@/lib/asistente/laboratorio";
import { FALLAS, type FallaSimulada } from "@/lib/asistente/llm/mock";
import { mismoOrigen } from "@/lib/red/origen";

/** Guardia común de /api/laboratorio/*: 404 si el laboratorio está apagado; 403 si la petición no es del sitio. */
export function rechazo(req: Request): Response | null {
  if (!laboratorioActivo()) return new Response("No encontrado", { status: 404 });
  if (!mismoOrigen(req) || req.headers.get("x-hteoye-asistente") !== "1") return Response.json({ error: "Solicitud no válida." }, { status: 403 });
  return null;
}

export const configuracionSchema = z
  .object({
    modo: z.enum(MODOS as ["sin-ia", "simulado", "ia"]),
    falla: z.enum(FALLAS as [FallaSimulada, ...FallaSimulada[]]).optional(),
    contextoVacio: z.boolean().optional(),
  })
  .strict();

/** Registros locales en .lab/ (ignorada por Git). Las preguntas ya van tachadas de datos personales. */
const CARPETA = join(process.cwd(), ".lab");

export async function registrar(nombre: string, contenido: string, { agregar = true } = {}) {
  try {
    await mkdir(CARPETA, { recursive: true });
    await (agregar ? appendFile : writeFile)(join(CARPETA, nombre), contenido);
  } catch (e) {
    console.warn("[laboratorio] no se pudo escribir el registro:", (e as Error).message);
  }
}
