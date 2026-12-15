import { fuenteDe, tieneDato, tramitePorClave } from "@/lib/asistente/catalogo";
import { requisitosLegibles } from "@/lib/asistente/plantillas";
import type { TramiteGuardado } from "@/lib/mis-tramites/almacen";

/**
 * Datos públicos de un trámite para guardarlo en «Mis trámites» (en el dispositivo). Sólo lee el catálogo: no recibe
 * ni guarda nada de la persona. Se puede cachear un rato porque el catálogo cambia, como mucho, una vez al día.
 */

export async function GET(_req: Request, ctx: RouteContext<"/api/mis-tramites/[clave]">) {
  const { clave } = await ctx.params;
  const t = /^HMO-\d{5}$/.test(clave) ? tramitePorClave(clave) : undefined;
  if (!t) return Response.json({ error: "Trámite no encontrado." }, { status: 404 });
  const f = fuenteDe(t);
  const conRequisitos = tieneDato(t, "requisitos");
  const cuerpo: Omit<TramiteGuardado, "agregado"> = {
    clave: t.clave,
    nombre: f.nombre,
    dependencia: f.dependencia,
    enlaceOficial: f.enlaceOficial,
    evaluar: f.evaluar,
    consultado: f.consultado,
    requisitos: conRequisitos ? requisitosLegibles(t).map((texto) => ({ texto, hecho: false })) : [],
    ...(conRequisitos ? {} : { sinRequisitos: true }),
  };
  return Response.json(cuerpo, { headers: { "cache-control": "public, max-age=3600" } });
}
