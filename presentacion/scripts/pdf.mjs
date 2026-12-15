// Exporta la versión ligera a PDF: una lámina por página, en su último paso y con fotogramas en lugar de videos.
//   node presentacion/scripts/pdf.mjs
import { readFile } from "node:fs/promises";
import { dirname, join } from "node:path";
import { fileURLToPath, pathToFileURL } from "node:url";
import { chromium } from "playwright";
const dist = join(dirname(dirname(fileURLToPath(import.meta.url))), "dist");
const salida = join(dist, "H-TEOYE-presentacion.pdf");
const b = await chromium.launch();
const p = await b.newPage({ viewport: { width: 1920, height: 1080 } });
await p.goto(pathToFileURL(join(dist, "H-TEOYE-presentacion-ligera.html")).href + "?estatico=1#/1");
await p.waitForFunction(() => window.__lista === true);
await p.evaluate(() => document.fonts.ready);
await p.emulateMedia({ media: "print" });
await p.pdf({ path: salida, width: "1920px", height: "1080px", printBackground: true, preferCSSPageSize: true });
await b.close();
const pdf = await readFile(salida);
console.log(`✓ ${salida} · ${(pdf.toString("latin1").match(/\/Type\s*\/Page(?!s)/g) || []).length} páginas · ${Math.round(pdf.length / 1024)} KB`);
