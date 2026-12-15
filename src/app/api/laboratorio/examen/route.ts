import { readFile } from "node:fs/promises";
import { join } from "node:path";
import { z } from "zod";
import { crearDependencias } from "@/lib/asistente/configuracion";
import { ejecutarExamen, type Caso } from "@/lib/asistente/examen/motor";
import { configuracionSchema, rechazo, registrar } from "../comun";

/**
 * Laboratorio: ejecuta el examen de calidad (tests/asistente/examen.json o ataques.json) con una configuración.
 * Sólo fuera de producción y con ASISTENTE_LAB=1.
 */
export const runtime = "nodejs";
export const dynamic = "force-dynamic";
export const maxDuration = 300;

const ARCHIVOS = { examen: "examen.json", ataques: "ataques.json" } as const;

const cuerpoSchema = z
  .object({
    configuracion: configuracionSchema,
    conjunto: z.enum(["examen", "ataques"]).default("examen"),
    particion: z.enum(["ajuste", "prueba", "todo"]).default("todo"),
  })
  .strict();

export async function POST(req: Request) {
  const r = rechazo(req);
  if (r) return r;
  const datos = cuerpoSchema.safeParse(await req.json().catch(() => null));
  if (!datos.success) return Response.json({ error: "Solicitud no válida." }, { status: 400 });
  const { configuracion, conjunto, particion } = datos.data;
  const archivo = join(process.cwd(), "tests", "asistente", ARCHIVOS[conjunto]);
  const casos = (JSON.parse(await readFile(archivo, "utf8")) as { casos: Caso[] }).casos;
  const resultado = await ejecutarExamen(casos, crearDependencias(configuracion, req.signal), { particion });
  await registrar(
    `examen-lab-${configuracion.modo}-${new Date().toISOString().replace(/[:.]/g, "-").slice(0, 19)}.json`,
    JSON.stringify({ configuracion, conjunto, particion, ...resultado }, null, 2),
    { agregar: false },
  );
  return Response.json({ conjunto, particion, casos, ...resultado }, { headers: { "cache-control": "no-store" } });
}
