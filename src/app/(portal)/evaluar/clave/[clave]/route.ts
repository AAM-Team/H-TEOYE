import { resolverTramitePorClave } from "@/lib/catalogo/resolver";
import { rutaEvaluacion } from "@/lib/catalogo/reglas";

/**
 * Enlace estable a la encuesta de un trámite por su clave del catálogo (p. ej. /evaluar/clave/HMO-00061).
 * Lo usan los códigos QR, el asistente y las fichas, que no conocen los identificadores internos.
 *
 * - Clave HMO vigente → 307 a /evaluar/<id> (el id interno puede cambiar entre bases de datos).
 * - Clave anterior (p. ej. «agua-tarifa-social», en QR ya impresos) → 308 a /evaluar/clave/<HMO>.
 * - Clave desconocida → 307 a una página que lo explica y ofrece buscar el trámite.
 *
 * Es un manejador de ruta y no una página para responder con códigos HTTP reales: en una página,
 * redirect() dentro del streaming sólo inserta una etiqueta <meta> y responde 200.
 */
export const dynamic = "force-dynamic";

export async function GET(req: Request, ctx: RouteContext<"/evaluar/clave/[clave]">) {
  const { clave } = await ctx.params;
  const t = await resolverTramitePorClave(clave);
  // «?pago=si» (enlace del asistente tras un cobro indebido) se conserva para dejar marcada esa pregunta. Cualquier
  // otro parámetro se descarta.
  const pago = new URL(req.url).searchParams.get("pago") === "si" ? "?pago=si" : "";
  const destino = !t
    ? `/evaluar/no-encontrado?clave=${encodeURIComponent(clave.slice(0, 80))}`
    : t.esAlias
      ? `${rutaEvaluacion(t.clave)}${pago}`
      : `/evaluar/${encodeURIComponent(t.id)}${pago}`;
  return new Response(null, {
    status: t?.esAlias ? 308 : 307,
    // Ruta relativa: detrás de un proxy, req.url puede ser la dirección interna (http) del servidor.
    headers: { location: destino, "cache-control": "no-store" },
  });
}
