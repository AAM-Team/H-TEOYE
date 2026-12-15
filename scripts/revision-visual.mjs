/**
 * Revisión visual y de accesibilidad con un navegador real (Playwright + axe-core).
 *
 * Uso (con el sitio en marcha, p. ej. `npm run build && npm start`):
 *   npm run revision:visual                                   # http://localhost:3000
 *   npm run revision:visual -- --sitio http://localhost:3005
 *   npm run revision:visual -- --estricto                     # sale con 1 si hay problemas graves
 *
 * Para cada página, en móvil (390×844) y escritorio (1280×800):
 *  - captura de pantalla completa en .local/capturas/<ancho>/<página>.png
 *  - reglas de axe para WCAG 2.0/2.1 A y AA
 *  - desplazamiento horizontal (contenido más ancho que la pantalla)
 *  - errores de consola y respuestas 4xx/5xx
 * También revisa el panel si hay cuenta de demostración (SEED_PASSWORD en .env).
 * No envía datos a ningún servicio externo.
 */
import "dotenv/config";
import { mkdirSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import { chromium } from "playwright";
import { AxeBuilder } from "@axe-core/playwright";

const arg = (nombre) => {
  const i = process.argv.indexOf(nombre);
  return i > -1 ? process.argv[i + 1] : undefined;
};
const SITIO = (arg("--sitio") ?? "http://localhost:3000").replace(/\/+$/, "");
const ESTRICTO = process.argv.includes("--estricto");
const SALIDA = join(process.cwd(), ".local", "capturas");

const PUBLICAS = [
  ["inicio", "/"],
  ["dependencias", "/dependencias"],
  ["busqueda", "/dependencias?q=predial"],
  ["busqueda-vacia", "/dependencias?q=zzzz"],
  ["dependencia-larga", "/dependencias/ordenamiento-y-desarrollo-urbano"],
  ["dependencia-filtrada", "/dependencias/ordenamiento-y-desarrollo-urbano?q=licencia"],
  ["encuesta-nueva", "/evaluar/clave/HMO-00496"],
  ["encuesta-original", "/evaluar/clave/agua-tarifa-social"],
  ["no-encontrado", "/evaluar/clave/HMO-99999"],
  ["resultados", "/resultados"],
  ["resultados-dependencia", "/resultados/dif-hermosillo"],
  ["resultados-sin-datos", "/resultados/atencion-a-la-mujer"],
  ["acciones", "/acciones"],
  ["metodologia", "/metodologia"],
  ["privacidad", "/privacidad"],
  ["como-responde-sol", "/como-responde-sol"],
  ["panel-login", "/panel/login"],
];
const PANEL = [
  ["panel-inicio", "/panel"],
  ["panel-evaluaciones", "/panel/evaluaciones"],
  ["panel-evaluaciones-clave", "/panel/evaluaciones?tramite=agua-tarifa-social"],
  ["panel-qr", "/panel/qr"],
  ["panel-comentarios", "/panel/comentarios"],
  ["panel-acciones", "/panel/acciones"],
  ["panel-bitacora", "/panel/bitacora"],
];
const PANTALLAS = [
  { nombre: "movil", width: 390, height: 844, isMobile: true, hasTouch: true },
  { nombre: "escritorio", width: 1280, height: 800 },
];

async function revisar(pagina, nombre, ruta, pantalla) {
  const errores = [];
  const consola = (m) => m.type() === "error" && errores.push(`consola: ${m.text().slice(0, 160)}`);
  const respuesta = (r) => r.status() >= 400 && r.url().startsWith(SITIO) && errores.push(`${r.status()} ${r.url().replace(SITIO, "")}`);
  pagina.on("console", consola);
  pagina.on("response", respuesta);
  const inicio = Date.now();
  await pagina.goto(SITIO + ruta, { waitUntil: "networkidle" });
  // Las animaciones de entrada tardan: se espera a que terminen antes de capturar y medir contraste.
  await pagina.waitForTimeout(900);
  const ms = Date.now() - inicio;
  mkdirSync(join(SALIDA, pantalla.nombre), { recursive: true });
  await pagina.screenshot({ path: join(SALIDA, pantalla.nombre, `${nombre}.png`), fullPage: true });
  const desborde = await pagina.evaluate(() => {
    const ancho = document.documentElement.clientWidth;
    const culpables = [...document.querySelectorAll("body *")]
      .filter((e) => e.getBoundingClientRect().right > ancho + 1 && getComputedStyle(e).position !== "fixed")
      .filter((e) => !e.closest("[class*='overflow-x-auto'], [class*='overflow-hidden']"))
      .slice(0, 3)
      .map((e) => `${e.tagName.toLowerCase()}.${String(e.className).split(" ").slice(0, 3).join(".")}`);
    return { scroll: document.documentElement.scrollWidth > ancho + 1, culpables };
  });
  const axe = await new AxeBuilder({ page: pagina }).withTags(["wcag2a", "wcag2aa", "wcag21a", "wcag21aa"]).analyze();
  pagina.off("console", consola);
  pagina.off("response", respuesta);
  return {
    pagina: nombre,
    ruta,
    pantalla: pantalla.nombre,
    final: pagina.url().replace(SITIO, ""),
    titulo: await pagina.title(),
    ms,
    desborde,
    errores,
    axe: axe.violations.map((v) => ({
      regla: v.id,
      impacto: v.impact,
      ayuda: v.help,
      nodos: v.nodes.length,
      ejemplos: v.nodes.slice(0, 3).map((n) => `${n.target.join(" ")} — ${n.failureSummary?.split("\n")[1]?.trim() ?? ""}`),
    })),
  };
}

async function iniciarSesion(pagina) {
  const password = process.env.SEED_PASSWORD;
  if (!password) return false;
  await pagina.goto(`${SITIO}/panel/login`, { waitUntil: "networkidle" });
  await pagina.getByLabel(/correo/i).fill("coordinacion@hteoye.example");
  await pagina.getByLabel(/contraseña/i).fill(password);
  await Promise.all([pagina.waitForURL(/\/panel(\?|$)/, { timeout: 15_000 }), pagina.getByRole("button", { name: /entrar|iniciar/i }).click()]);
  return true;
}

const navegador = await chromium.launch();
const resultados = [];
try {
  for (const pantalla of PANTALLAS) {
    const vista = pantalla;
    const contexto = await navegador.newContext({ viewport: { width: vista.width, height: vista.height }, isMobile: vista.isMobile, hasTouch: vista.hasTouch, locale: "es-MX", reducedMotion: "reduce" });
    const pagina = await contexto.newPage();
    for (const [n, r] of PUBLICAS) resultados.push(await revisar(pagina, n, r, pantalla));
    if (await iniciarSesion(pagina).catch((e) => (console.warn(`No se pudo iniciar sesión en el panel: ${e.message}`), false))) {
      for (const [n, r] of PANEL) resultados.push(await revisar(pagina, n, r, pantalla));
    }
    await contexto.close();
  }
} finally {
  await navegador.close();
}

mkdirSync(SALIDA, { recursive: true });
writeFileSync(join(SALIDA, "reporte.json"), JSON.stringify(resultados, null, 2));

let graves = 0;
console.log(`\nRevisión visual de ${SITIO} (${resultados.length} vistas). Capturas en .local/capturas/\n`);
for (const r of resultados) {
  const problemas = r.axe.filter((v) => v.impacto === "serious" || v.impacto === "critical");
  graves += problemas.length + (r.desborde.scroll ? 1 : 0) + r.errores.length;
  const marca = problemas.length || r.desborde.scroll || r.errores.length ? "✘" : r.axe.length ? "·" : "✔";
  console.log(`${marca} ${r.pantalla.padEnd(10)} ${r.pagina.padEnd(26)} ${String(r.ms).padStart(5)} ms  axe: ${r.axe.length}  ${r.final !== r.ruta ? `→ ${r.final}` : ""}`);
  for (const v of r.axe) console.log(`    [${v.impacto}] ${v.regla} (${v.nodos}): ${v.ayuda}\n      ${v.ejemplos.join("\n      ")}`);
  if (r.desborde.scroll) console.log(`    desplazamiento horizontal: ${r.desborde.culpables.join(", ")}`);
  for (const e of r.errores) console.log(`    ${e}`);
}
console.log(graves ? `\n✘ ${graves} problemas graves.` : "\n✔ Sin problemas graves.");
if (ESTRICTO && graves) process.exitCode = 1;
