// Sirve la presentación desde una URL de función de Lambda.
// Sólo entrega los archivos que vienen en el paquete (se leen al arrancar, sin rutas del usuario en el disco),
// responde por partes (Range) para que Safari e iPhone reproduzcan los videos, y añade encabezados de seguridad.
import { readdirSync, readFileSync } from "node:fs";
import { join } from "node:path";

const raiz = join(import.meta.dirname, "sitio");
const TIPOS = { ".html": "text/html; charset=utf-8", ".webm": "video/webm", ".mp4": "video/mp4", ".webp": "image/webp" };
const tipoDe = (n) => TIPOS[n.slice(n.lastIndexOf("."))] || "application/octet-stream";

// Mapa fijo ruta → contenido; cualquier otra ruta es 404
const archivos = new Map();
const cargar = (dir, prefijo) => {
  for (const d of readdirSync(dir, { withFileTypes: true })) {
    const ruta = `${prefijo}/${d.name}`;
    if (d.isDirectory()) cargar(join(dir, d.name), ruta);
    else archivos.set(ruta, readFileSync(join(dir, d.name)));
  }
};
cargar(raiz, "");
const csp = JSON.parse(archivos.get("/csp.json").toString("utf8"));
archivos.delete("/csp.json");

const comunes = {
  "x-content-type-options": "nosniff",
  "referrer-policy": "no-referrer",
  "strict-transport-security": "max-age=31536000",
  "cross-origin-opener-policy": "same-origin",
  "permissions-policy": "camera=(), microphone=(), geolocation=()",
};
const html = (politica) => ({ "content-security-policy": `${politica}; frame-ancestors 'none'`, "cache-control": "no-cache" });
const texto = (statusCode, cuerpo, extra = {}) => ({ statusCode, headers: { ...comunes, "content-type": "text/plain; charset=utf-8", ...extra }, body: cuerpo });

export const handler = async (evento) => {
  const metodo = evento.requestContext?.http?.method || "GET";
  if (metodo !== "GET" && metodo !== "HEAD") return texto(405, "Método no permitido", { allow: "GET, HEAD" });

  let ruta = evento.rawPath || "/";
  if (ruta === "/") ruta = "/index.html";
  const datos = archivos.get(ruta);
  if (!datos) return texto(404, "No encontrado");

  const headers = { ...comunes, "content-type": tipoDe(ruta), "accept-ranges": "bytes" };
  if (ruta === "/index.html") Object.assign(headers, html(csp.completa));
  else if (ruta.endsWith(".html")) Object.assign(headers, html(csp.ligera), { "content-disposition": 'inline; filename="H-TEOYE-presentacion-ligera.html"' });
  else headers["cache-control"] = "public, max-age=3600";

  // Petición por partes: bytes=a-b, bytes=a- o bytes=-n (sólo un rango)
  const total = datos.length;
  let cuerpo = datos;
  let statusCode = 200;
  const rango = evento.headers?.range;
  if (rango) {
    const m = /^bytes=(\d*)-(\d*)$/.exec(rango.trim());
    let ini, fin;
    if (m && m[1] !== "") { ini = Number(m[1]); fin = m[2] !== "" ? Math.min(Number(m[2]), total - 1) : total - 1; }
    else if (m && m[2] !== "") { ini = Math.max(0, total - Number(m[2])); fin = total - 1; }
    if (ini === undefined || ini > fin || ini >= total) return texto(416, "Rango no válido", { "content-range": `bytes */${total}` });
    cuerpo = datos.subarray(ini, fin + 1);
    statusCode = 206;
    headers["content-range"] = `bytes ${ini}-${fin}/${total}`;
  }
  if (metodo === "HEAD") return { statusCode, headers, body: "" };
  return { statusCode, headers, body: cuerpo.toString("base64"), isBase64Encoded: true };
};
