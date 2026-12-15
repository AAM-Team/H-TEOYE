/**
 * Validación de origen de las peticiones del navegador a las API propias. ÚNICO lugar que la hace.
 *
 * Se aceptan sólo peticiones del mismo sitio: el navegador siempre envía `Origin` en un POST con fetch,
 * y `Sec-Fetch-Site` cuando lo soporta. El origen debe ser el del propio host de la petición, el de
 * SITIO_URL o alguno de ASISTENTE_ORIGENES_PERMITIDOS (separados por comas). No depende de la plataforma:
 * el host de la petición ya es el dominio de producción o el de cada vista previa.
 */

export function origenesPermitidos(
  req: Request,
  entorno: { sitio?: string; extra?: string; produccion?: boolean } = {
    sitio: process.env.SITIO_URL,
    extra: process.env.ASISTENTE_ORIGENES_PERMITIDOS,
    produccion: process.env.NODE_ENV === "production",
  },
) {
  const propios = new Set<string>([new URL(req.url).origin]);
  const host = req.headers.get("x-forwarded-host")?.split(",")[0]?.trim() ?? req.headers.get("host");
  if (host && /^[a-z0-9.-]+(?::\d+)?$/i.test(host)) {
    propios.add(`https://${host}`);
    if (!entorno.produccion) propios.add(`http://${host}`);
  }
  for (const o of [entorno.sitio, ...(entorno.extra ?? "").split(",")]) {
    const valor = o?.trim().replace(/\/+$/, "");
    if (valor) propios.add(valor);
  }
  return propios;
}

export function mismoOrigen(req: Request, entorno?: Parameters<typeof origenesPermitidos>[1]) {
  const sitio = req.headers.get("sec-fetch-site");
  if (sitio && sitio !== "same-origin") return false;
  const origen = req.headers.get("origin");
  if (!origen) return false;
  return origenesPermitidos(req, entorno).has(origen);
}
