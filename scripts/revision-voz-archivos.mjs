/**
 * Prueba en navegador real de la voz y los archivos (Playwright + axe). El sitio debe correr con
 * ASISTENTE_VOZ=1 y ASISTENTE_ARCHIVOS=1 (y clave de IA para leer el archivo de verdad).
 *
 *   ASISTENTE_VOZ=1 ASISTENTE_ARCHIVOS=1 npm start
 *   npm run revision:voz-archivos -- --sitio http://localhost:3000
 *
 * Comprueba: botones visibles; aviso de privacidad del dictado la primera vez; estados del micrófono con un
 * micrófono falso de Chromium; «Escuchar» en las respuestas; adjuntar una imagen muestra el aviso de datos
 * personales, se reduce en el navegador (sin EXIF) y devuelve una respuesta; un tipo no permitido se rechaza.
 */
import { mkdirSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import sharp from "sharp";
import { chromium } from "playwright";
import { AxeBuilder } from "@axe-core/playwright";

const i = process.argv.indexOf("--sitio");
const SITIO = (i > -1 ? process.argv[i + 1] : "http://localhost:3000").replace(/\/+$/, "");
const SALIDA = join(process.cwd(), ".local", "capturas", "voz-archivos");
mkdirSync(SALIDA, { recursive: true });
const fallas = [];
const ok = (c, d) => {
  console.log(`  ${c ? "✔" : "✘"} ${d}`);
  if (!c) fallas.push(d);
};

// Archivos de prueba en una carpeta temporal del sistema (se borran solos); no son datos reales.
const temporal = join(tmpdir(), `hteoye-prueba-${process.pid}`);
mkdirSync(temporal, { recursive: true });
const ticket = join(temporal, "ticket.jpg");
const svg = `<svg xmlns="http://www.w3.org/2000/svg" width="900" height="300"><rect width="100%" height="100%" fill="#fff"/><text x="40" y="90" font-family="Arial" font-size="36">TICKET DE PAGO</text><text x="40" y="170" font-family="Arial" font-size="36">Licencia de conducir  $1,500.00</text></svg>`;
writeFileSync(ticket, await sharp(Buffer.from(svg)).jpeg().withExif({ IFD0: { Artist: "Persona de prueba" } }).toBuffer());
const gif = join(temporal, "animacion.gif");
writeFileSync(gif, Buffer.from("GIF89a" + "x".repeat(40)));

const navegador = await chromium.launch({ args: ["--use-fake-ui-for-media-stream", "--use-fake-device-for-media-stream"] });
try {
  const ctx = await navegador.newContext({ viewport: { width: 1366, height: 768 }, permissions: ["microphone"], reducedMotion: "reduce" });
  const p = await ctx.newPage();
  // Guarda una copia (en la memoria de la página) de lo que se sube, para revisar que ya no trae EXIF.
  await p.addInitScript(() => {
    const original = window.fetch;
    window.fetch = async (url, init) => {
      if (String(url).endsWith("/api/asistente/archivo") && init?.body instanceof Blob) {
        const b = new Uint8Array(await init.body.arrayBuffer());
        window.__subida = btoa(Array.from(b, (x) => String.fromCharCode(x)).join(""));
      }
      return original(url, init);
    };
  });
  await p.goto(SITIO + "/", { waitUntil: "networkidle" });
  await p.evaluate(() => (sessionStorage.clear(), localStorage.clear()));
  await p.getByRole("button", { name: /Abrir asistente/ }).click();

  const mic = p.getByRole("button", { name: "Dictar por voz" });
  const adjuntar = p.getByRole("button", { name: "Adjuntar una foto o un PDF" });
  await mic.waitFor({ timeout: 10_000 });
  ok(await mic.isVisible(), "botón de dictado visible");
  ok(await adjuntar.isVisible(), "botón de adjuntar visible");

  await mic.click();
  const aviso = p.getByRole("alertdialog", { name: "Antes de dictar" });
  ok(await aviso.isVisible(), "la primera vez se muestra el aviso de privacidad del dictado");
  await p.screenshot({ path: join(SALIDA, "aviso-voz.png") });
  await p.getByRole("button", { name: "Entendido, dictar" }).click();
  await p.waitForTimeout(1200);
  const estado = (await p.locator("[role=dialog] [role=status]").allTextContents()).join(" ");
  ok(/Escuchando|Grabando|No pude|No escuché|permiso|micrófono/.test(estado), `el dictado muestra su estado («${estado.trim().slice(0, 70)}»)`);
  const terminar = p.getByRole("button", { name: "Terminar el dictado" });
  if (await terminar.isVisible()) await terminar.click();
  ok(!(await aviso.isVisible()), "el aviso no se repite");

  // Tipo no permitido.
  await p.locator("[role=dialog] input[type=file]").setInputFiles(gif);
  ok(await p.getByText("Sólo se aceptan imágenes JPEG, PNG o WebP y archivos PDF.").isVisible(), "un GIF se rechaza en el navegador");

  // Imagen válida.
  await p.locator("[role=dialog] input[type=file]").setInputFiles(ticket);
  ok(await p.getByText("Evita subir documentos con tus datos personales; si aparecen, no se guardan.").isVisible(), "aviso de datos personales antes de enviar");
  const axe = await new AxeBuilder({ page: p }).include("[role=dialog]").withTags(["wcag2a", "wcag2aa", "wcag21aa"]).analyze();
  ok(axe.violations.length === 0, `axe sin problemas${axe.violations.length ? `: ${axe.violations.map((v) => v.id).join(", ")}` : ""}`);
  await p.screenshot({ path: join(SALIDA, "adjunto-listo.png") });
  await p.getByRole("button", { name: "Enviar" }).click();
  await p.getByText("📎 Archivo adjunto (imagen)").waitFor({ timeout: 10_000 });
  ok(!(await p.getByText("ticket.jpg").count()), "el historial no muestra el nombre del archivo");
  await p.locator("[role=dialog] [role=log] .rounded-2xl").last().waitFor();
  await p.waitForFunction(() => !document.querySelector('[aria-label="Sol está escribiendo"]'), null, { timeout: 60_000 });
  const base64 = await p.evaluate(() => window.__subida ?? null);
  const cuerpo = base64 ? Buffer.from(base64, "base64") : null;
  if (cuerpo) {
    const meta = await sharp(cuerpo).metadata();
    ok(meta.format === "jpeg" && !meta.exif, `la imagen se reduce y se le quita el EXIF en el navegador (${cuerpo.length} bytes, ${meta.width}×${meta.height})`);
  } else ok(false, "se envió la imagen");
  const respuesta = (await p.locator("[role=dialog] [role=log]").textContent()) ?? "";
  ok(/Lo que leí en tu archivo|No pude leer|no está disponible/.test(respuesta), "devuelve una respuesta sobre el archivo");
  ok((await p.getByRole("button", { name: "Escuchar" }).count()) > 0, "las respuestas tienen el botón «Escuchar»");
  await p.screenshot({ path: join(SALIDA, "respuesta-archivo.png"), fullPage: false });
  await ctx.close();
} finally {
  await navegador.close();
}
console.log(fallas.length ? `\n✘ ${fallas.length} comprobaciones fallaron.` : "\n✔ Todo en orden.");
if (fallas.length) process.exitCode = 1;
