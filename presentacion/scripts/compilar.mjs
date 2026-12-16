// Compila la presentación (sin red en tiempo de ejecución):
//   dist/index.html + dist/media/   versión completa con las grabaciones (WebM VP9 y MP4 H.264, póster WebP)
//   dist/H-TEOYE-presentacion.zip   la versión completa empaquetada para abrirla sin internet
//   dist/H-TEOYE-presentacion-ligera.html   un solo archivo, con fotogramas en lugar de videos
//   dist/csp.json                   política de seguridad de cada versión (para las cabeceras del despliegue)
// Uso: node presentacion/scripts/compilar.mjs   (antes: node presentacion/scripts/postproducir.mjs)
import { execFileSync } from "node:child_process";
import { createHash } from "node:crypto";
import { copyFile, mkdir, readFile, readdir, rm, stat, writeFile } from "node:fs/promises";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";
import QRCode from "qrcode";
import { defs, renderLaminas } from "../src/laminas.mjs";

const raiz = dirname(dirname(fileURLToPath(import.meta.url)));
const repo = dirname(raiz);
const leer = (p) => readFile(join(raiz, p), "utf8");
const config = JSON.parse(await leer("config.json"));
const contenidoCrudo = await leer("contenido.json");
const contenido = JSON.parse(contenidoCrudo);
const manifiesto = JSON.parse(await leer("media/manifiesto.json"));
const fallas = [];

// Nunca «3.er», «3er» ni «3º»: se escribe «Tercer lugar».
const ORDINAL = /3\s*\.?\s*er\b|3\s*[º°ª]/i;
for (const [nombre, texto] of [["contenido.json", contenidoCrudo], ["config.json", JSON.stringify(config)]]) {
  const m = texto.match(ORDINAL);
  if (m) fallas.push(`${nombre} contiene «${m[0]}» (escribe «Tercer lugar»)`);
}

// Tipografías de la plataforma (licencia SIL OFL 1.1), subconjunto latino
const fuente = async (ruta) => (await readFile(join(repo, "node_modules", ruta))).toString("base64");
const fuentes = [
  ["Bricolage", "@fontsource-variable/bricolage-grotesque/files/bricolage-grotesque-latin-wght-normal.woff2", "200 800", "normal"],
  ["Public Sans", "@fontsource-variable/public-sans/files/public-sans-latin-wght-normal.woff2", "100 900", "normal"],
  ["Barlow Condensed", "@fontsource/barlow-condensed/files/barlow-condensed-latin-900-italic.woff2", "900", "italic"],
];
let cssFuentes = "/* Bricolage Grotesque, Public Sans y Barlow Condensed: SIL Open Font License 1.1 (vía Fontsource). */\n";
for (const [familia, ruta, peso, estilo] of fuentes) {
  cssFuentes += `@font-face{font-family:"${familia}";src:url(data:font/woff2;base64,${await fuente(ruta)}) format("woff2");font-weight:${peso};font-style:${estilo};font-display:block}\n`;
}
let cssRetrasos = "";
for (let n = 0; n <= 70; n++) cssRetrasos += `.slide.is-active .d${n}{animation-delay:${n / 10}s}`;
const css = cssFuentes + (await leer("src/estilos.css")) + "\n" + cssRetrasos + "\n";
const js = await leer("src/app.js");

const url = config.url.replace(/\/$/, "");
const qrSitio = (await QRCode.toString(url, { type: "svg", margin: 4, errorCorrectionLevel: "M", color: { dark: "#061a1fff", light: "#ffffffff" } }))
  .trim()
  .replace("<svg ", `<svg role="img" aria-label="Código QR hacia ${url}" `);

const descripciones = {
  "cartel-qr": "Grabación: en el panel, el responsable abre el cartel con el código QR de un trámite",
  ciudadania: "Grabación en un teléfono: la encuesta con folio, modalidad y cinco calificaciones, hasta el agradecimiento",
  "sol-texto": "Grabación: Sol responde el costo del permiso de carga y descarga con la ficha oficial",
  "sol-ia": "Grabación: Sol responde con IA qué trámite se necesita para vender elotes en la calle",
  "sol-archivo": "Grabación: se adjunta la foto de un aviso y Sol reconoce el trámite",
  "sol-completa": "Grabación: Sol ofrece opciones para la licencia de funcionamiento y lee la respuesta en voz alta",
  "sol-cobro": "Grabación: Sol orienta sobre un cobro indebido y abre la encuesta con el pago no oficial marcado",
  datos: "Grabación: el tablero público, el filtro de Agua de Hermosillo y la descarga en CSV y JSON",
  coordinacion: "Grabación: el panel de coordinación general, con prioridades, bitácora y vista del asistente",
  responsable: "Grabación: el responsable aprueba un comentario y registra una acción de mejora",
  validar: "Grabación: otra persona valida y publica la acción, que aparece en Mejoras",
};
const clips = contenido.laminas.flatMap((l) => l.textos.clips || []);
for (const c of clips) if (!manifiesto[c]) fallas.push(`falta el clip ${c}: corre scripts/postproducir.mjs`);
if (fallas.length) { console.error("✗ " + fallas.join("\n✗ ")); process.exit(1); }

// El Cerro de la Campana: la ilustración del sitio (src/components/inicio/cerro.tsx), tomada de la página publicada.
// Cada copia lleva sus propios id; los halos de las balizas parpadean.
const cerroSvg = await leer("src/arte/cerro.svg");
const cerro = (sufijo) => cerroSvg
  .replace(/\sclass="[^"]*"/, ' class="cerro"')
  .replace(/cc-/g, `cc${sufijo}-`)
  .replace(/<circle([^>]*) r="7"([^>]*)>/g, '<circle class="baliza"$1 r="7"$2>');

// Imágenes de marca que dio el equipo (Kiro y AWS Amplify), incrustadas para que funcionen sin internet
const imagen = async (nombre) => `data:image/png;base64,${(await readFile(join(raiz, "src", "arte", nombre))).toString("base64")}`;
const arte = { kiro: await imagen("kiro.png"), amplify: await imagen("ampliflylogo.png") };
// Fotos del equipo (src/arte/equipo/, recortadas a 240 × 240): una por persona, por el nombre sin acentos
const slug = (n) => n.normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase().replace(/\s+/g, "-");
arte.fotos = {};
for (const n of contenido.laminas.find((l) => l.id === "reto").textos.equipo)
  arte.fotos[n] = `data:image/jpeg;base64,${(await readFile(join(raiz, "src", "arte", "equipo", `${slug(n)}.jpg`))).toString("base64")}`;
const posterDatos = {};
for (const c of clips) posterDatos[c] = `data:image/webp;base64,${(await readFile(join(raiz, "media", `${c}.webp`))).toString("base64")}`;

const hash = (s) => `'sha256-${createHash("sha256").update(s, "utf8").digest("base64")}'`;
const esc = (s) => String(s).replace(/&/g, "&amp;").replace(/"/g, "&quot;").replace(/</g, "&lt;");
const plantilla = await leer("src/plantilla.html");

function construir(ligera) {
  const laminasHtml = renderLaminas(contenido, {
    qrSitio, url, manifiesto, descripciones, ligera, cerro, arte,
    poster: (c) => (ligera ? posterDatos[c] : `media/${c}.webp`),
  });
  const hashes = { script: hash(js), style: hash(css) };
  const csp = ligera
    ? `default-src 'none'; script-src ${hashes.script}; style-src ${hashes.style}; img-src data:; font-src data:; base-uri 'none'; form-action 'none'`
    : `default-src 'none'; script-src ${hashes.script}; style-src ${hashes.style}; img-src data: 'self'; media-src 'self'; font-src data:; base-uri 'none'; form-action 'none'`;
  const meta = { DESCRIPCION: `${contenido.marca.nombre}: ${contenido.marca.lema}. Presentación para ${config.evento}.`, TITULO: config.titulo };
  const reemplazos = { IDIOMA: config.idioma, CSP: esc(csp), DESCRIPCION: esc(meta.DESCRIPCION), TITULO: esc(meta.TITULO), DEFS: defs, LAMINAS: laminasHtml, CSS: css, JS: js };
  const html = plantilla.replace(/\{\{([A-Z_]+)\}\}/g, (m, k) => {
    if (!(k in reemplazos)) throw new Error(`Marcador sin valor: ${m}`);
    return reemplazos[k];
  });

  const v = ligera ? "ligera" : "completa";
  const sinDatos = (t) => t.replace(/data:[a-z/+-]+;base64,[A-Za-z0-9+/=]+/g, "");
  for (const [nombre, texto] of [["láminas", sinDatos(laminasHtml)], ["metadatos", Object.values(meta).join(" ")]]) {
    const m = texto.replace(/<[^>]+>/g, " ").match(ORDINAL) || texto.match(ORDINAL);
    if (m) fallas.push(`${v}: ${nombre} contiene «${m[0]}»`);
  }
  if (/\{\{[A-Z_]+\}\}/.test(html)) fallas.push(`${v}: quedaron marcadores sin reemplazar`);
  if (/undefined|>null</.test(sinDatos(laminasHtml))) fallas.push(`${v}: un texto de contenido.json falta (aparece «undefined»)`);
  { const k = html.search(/\sstyle="/i); if (k >= 0) fallas.push(`${v}: hay atributos style="" (la CSP los bloquea): …${html.slice(k - 120, k + 40)}…`); }
  const externos = html.match(/(?:src|href|poster)\s*=\s*"(?:https?:)?\/\/[^"]*"|url\(\s*["']?(?:https?:)?\/\/[^)]*\)|@import/gi);
  if (externos) fallas.push(`${v}: recursos externos: ${externos.slice(0, 3).join(", ")}`);
  if (ligera && /<video|"media\//.test(laminasHtml)) fallas.push("ligera: quedó un video o una ruta a media/");
  const scripts = [...html.matchAll(/<script[^>]*>([\s\S]*?)<\/script>/g)];
  if (scripts.length !== 1 || scripts[0][1] !== js) fallas.push(`${v}: el script en línea no coincide con su hash`);
  return { html, csp, hashes };
}

// Las animaciones sólo pueden mover transform y opacity
for (const [, nombre, cuerpo] of css.matchAll(/@keyframes\s+([\w-]+)\s*\{((?:[^{}]*\{[^{}]*\})*[^{}]*)\}/g)) {
  for (const [, prop] of cuerpo.matchAll(/([a-z-]+)\s*:/g)) if (!["transform", "opacity"].includes(prop)) fallas.push(`@keyframes ${nombre} anima ${prop}`);
}

const completa = construir(false);
const ligera = construir(true);
const laminasN = (completa.html.match(/<section class="slide[ "]/g) || []).length;
if (laminasN !== 14) fallas.push(`se esperaban 14 láminas y hay ${laminasN}`);
if (fallas.length) { console.error("✗ " + fallas.join("\n✗ ")); process.exit(1); }

const dist = join(raiz, "dist");
// Se vacía el contenido (no la carpeta), para no romper un servidor local que la esté sirviendo
await mkdir(dist, { recursive: true });
for (const x of await readdir(dist)) await rm(join(dist, x), { recursive: true, force: true });
await mkdir(join(dist, "media"), { recursive: true });
await writeFile(join(dist, "index.html"), completa.html);
await writeFile(join(dist, "H-TEOYE-presentacion-ligera.html"), ligera.html);
for (const c of clips) for (const ext of ["webm", "mp4", "webp"]) await copyFile(join(raiz, "media", `${c}.${ext}`), join(dist, "media", `${c}.${ext}`));
await writeFile(join(dist, "csp.json"), JSON.stringify({ completa: completa.csp, ligera: ligera.csp, ...completa.hashes }, null, 2) + "\n");
// -X: sin metadatos del sistema; -D: sin entradas de directorio
execFileSync("zip", ["-q", "-X", "-r", "H-TEOYE-presentacion.zip", "index.html", "media"], { cwd: dist });

// Pesos
const mb = (n) => `${(n / 1024 / 1024).toFixed(1)} MB`;
const kb = (n) => `${Math.round(n / 1024)} KB`;
let total = 0;
const recorrer = async (d) => { for (const x of await readdir(d, { withFileTypes: true })) { const p = join(d, x.name); if (x.isDirectory()) await recorrer(p); else total += (await stat(p)).size; } };
await recorrer(dist);
const zip = (await stat(join(dist, "H-TEOYE-presentacion.zip"))).size;
console.log(`✓ ${laminasN} láminas · index.html ${kb(Buffer.byteLength(completa.html))} · ${clips.length} clips · ZIP ${mb(zip)} · ligera ${kb(Buffer.byteLength(ligera.html))}`);
console.log(`  dist/ en total: ${mb(total)} (tope ${mb(config.distTopeBytes)})`);
const grandes = clips.flatMap((c) => ["webm", "mp4"].map((x) => [`${c}.${x}`, manifiesto[c].pesos[x]])).filter(([, p]) => p > 4 * 1024 * 1024);
if (grandes.length) { console.error(`✗ clips de más de 4 MB: ${grandes.map(([n]) => n).join(", ")}`); process.exit(1); }
if (total > config.distTopeBytes) { console.error("✗ dist/ supera el tope"); process.exit(1); }
