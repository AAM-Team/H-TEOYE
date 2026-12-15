import { z } from "zod";
import { crearDependencias } from "@/lib/asistente/configuracion";
import type { Evento } from "@/lib/asistente/eventos";
import { responder } from "@/lib/asistente/responder";
import { configuracionSchema, rechazo, registrar } from "../comun";

/**
 * Laboratorio: ejecuta una consulta con una o dos configuraciones (comparación lado a lado) y devuelve todos
 * los eventos, incluido el diagnóstico. Sólo fuera de producción y con ASISTENTE_LAB=1.
 */
export const runtime = "nodejs";
export const dynamic = "force-dynamic";

const cuerpoSchema = z
  .object({
    mensajes: z.array(z.object({ rol: z.enum(["usuario", "asistente"]), texto: z.string().trim().min(1).max(4000) }).strict()).min(1).max(20),
    configuraciones: z.array(configuracionSchema).min(1).max(2),
  })
  .strict();

export async function POST(req: Request) {
  const r = rechazo(req);
  if (r) return r;
  const datos = cuerpoSchema.safeParse(await req.json().catch(() => null));
  if (!datos.success) return Response.json({ error: "Solicitud no válida.", detalle: datos.error.issues.map((i) => i.message) }, { status: 400 });

  const resultados = await Promise.all(
    datos.data.configuraciones.map(async (configuracion) => {
      const eventos: Evento[] = [];
      try {
        for await (const e of responder({ mensajes: datos.data.mensajes }, crearDependencias(configuracion, req.signal))) eventos.push(e);
        return { configuracion, eventos };
      } catch (e) {
        return { configuracion, eventos, error: (e as Error).message };
      }
    }),
  );
  for (const x of resultados) {
    const diagnostico = x.eventos.find((e) => e.t === "diagnostico");
    if (diagnostico) await registrar("consultas.jsonl", JSON.stringify({ fecha: new Date().toISOString(), configuracion: x.configuracion, ...diagnostico }) + "\n");
  }
  return Response.json({ resultados }, { headers: { "cache-control": "no-store" } });
}
