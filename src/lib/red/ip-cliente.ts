/**
 * IP del cliente para los límites de uso. ÚNICO lugar del proyecto que la lee.
 *
 * Detrás de un proxy, la IP real sólo es confiable si la escribe el propio proxy. Cuál cabecera usar
 * depende de la plataforma, así que se configura con IP_CABECERA_CONFIABLE:
 *
 *   x-real-ip            Una plataforma que la sobrescribe con la IP real. Valor por defecto en producción.
 *   x-forwarded-for:N    Toma el N-ésimo valor contando desde la DERECHA, es decir, el que agregó el proxy
 *                        número N de los tuyos (p. ej. `x-forwarded-for:1` con un solo proxy de confianza,
 *                        como CloudFront en AWS Amplify). Los valores de la izquierda los puede inventar el
 *                        cliente, por eso nunca se toma el primero.
 *   <otra-cabecera>      Una cabecera que el proxy sobrescribe siempre. En AWS Amplify: `cloudfront-viewer-address`
 *                        (CloudFront la escribe con «IP:puerto»; Amplify no envía x-real-ip). Verificado en preview.
 *   ninguna              No hay proxy de confianza: todas las peticiones comparten un mismo cupo.
 *
 * En desarrollo, sin configuración, se usa `x-forwarded-for:1` y si no hay cabecera, «conexion-local».
 * Nunca se guarda la IP: sólo se usa para calcular un hash salado (src/lib/limite-compartido.ts).
 */

export const SIN_IP = "sin-ip";

type Origen = { tipo: "cabecera"; nombre: string } | { tipo: "xff"; saltos: number } | { tipo: "ninguna" };

export function interpretarConfiguracion(valor: string | undefined, produccion: boolean): Origen {
  const v = (valor ?? "").trim().toLowerCase();
  if (!v) return produccion ? { tipo: "cabecera", nombre: "x-real-ip" } : { tipo: "xff", saltos: 1 };
  if (v === "ninguna") return { tipo: "ninguna" };
  const xff = v.match(/^x-forwarded-for(?::(\d+))?$/);
  if (xff) return { tipo: "xff", saltos: Math.max(1, Number(xff[1] ?? 1)) };
  if (/^[a-z0-9-]{1,64}$/.test(v)) return { tipo: "cabecera", nombre: v };
  return { tipo: "ninguna" };
}

/** Quita el puerto (IPv4 «1.2.3.4:5678», IPv6 «[::1]:5678») y valida que parezca una IP. */
function limpiarIp(valor: string | null | undefined) {
  let v = (valor ?? "").trim();
  if (!v) return null;
  const v6 = v.match(/^\[([0-9a-f:.]+)\](?::\d+)?$/i);
  if (v6) v = v6[1];
  else if (/^\d{1,3}(?:\.\d{1,3}){3}:\d+$/.test(v)) v = v.replace(/:\d+$/, "");
  return /^[0-9a-f:.]{2,45}$/i.test(v) ? v.toLowerCase() : null;
}

/**
 * Con IP_DIAGNOSTICO=1 escribe UNA vez por proceso, en el registro del servidor, qué cabeceras de red llegan y
 * cuántos valores trae X-Forwarded-For (nunca los valores ni las IP). Sirve para elegir IP_CABECERA_CONFIABLE
 * en una plataforma nueva; después se apaga.
 */
let diagnosticado = false;
function diagnosticar(h: Headers) {
  if (diagnosticado || process.env.IP_DIAGNOSTICO !== "1") return;
  diagnosticado = true;
  const nombres = [...h.keys()].filter((k) => /forwarded|real-ip|client-ip|viewer|cloudfront|x-amz|true-client/.test(k));
  const saltos = (h.get("x-forwarded-for") ?? "").split(",").filter((x) => x.trim()).length;
  console.info(`[red] cabeceras de red: ${nombres.join(", ") || "ninguna"} · valores en x-forwarded-for: ${saltos}`);
}

export function ipCliente(
  h: Headers,
  entorno: { configuracion?: string; produccion?: boolean } = {
    configuracion: process.env.IP_CABECERA_CONFIABLE,
    produccion: process.env.NODE_ENV === "production",
  },
): string {
  diagnosticar(h);
  const ip = resolver(h, entorno);
  if (process.env.IP_DIAGNOSTICO === "1" && !resolucionDiagnosticada) {
    resolucionDiagnosticada = true;
    console.info(`[red] IP resuelta con la configuración actual: ${ip === SIN_IP || ip === "conexion-local" ? "NO (todas las personas compartirían un solo cupo)" : "sí"}`);
  }
  return ip;
}
let resolucionDiagnosticada = false;

function resolver(h: Headers, entorno: { configuracion?: string; produccion?: boolean }): string {
  const produccion = entorno.produccion ?? false;
  const origen = interpretarConfiguracion(entorno.configuracion, produccion);
  const respaldo = produccion ? SIN_IP : "conexion-local";
  if (origen.tipo === "ninguna") return SIN_IP;
  if (origen.tipo === "cabecera") {
    let valor = h.get(origen.nombre);
    // CloudFront escribe «IP:puerto»; en IPv6 el puerto va al final sin corchetes y debe quitarse o cada conexión tendría su cupo.
    if (origen.nombre === "cloudfront-viewer-address") valor = valor?.replace(/:\d{1,5}$/, "") ?? null;
    return limpiarIp(valor) ?? respaldo;
  }
  const lista = (h.get("x-forwarded-for") ?? "").split(",").map((x) => x.trim()).filter(Boolean);
  // Con N proxies de confianza, el que agregó el más externo está en la posición N desde la derecha.
  return limpiarIp(lista.at(-origen.saltos)) ?? respaldo;
}
