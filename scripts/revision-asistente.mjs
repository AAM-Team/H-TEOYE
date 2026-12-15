/**
 * Prueba de punta a punta del asistente en un navegador real (Playwright + axe).
 *
 *   npm run revision:asistente -- --sitio http://localhost:3005
 *
 * Escritorio: abrir el panel, preguntar, expandir a pantalla completa (modal), Esc vuelve al panel con la misma
 * conversación, Esc cierra y el foco vuelve al botón, foco atrapado con Tab.
 * Móvil (390×844): abre directo a pantalla completa, el teclado virtual (alto visible reducido) no tapa el campo,
 * objetivos táctiles ≥ 44 px, sin scroll horizontal.
 * /asistente: la página comparte la conversación y no muestra el botón flotante.
 * axe (WCAG 2.1 AA) en el panel y en pantalla completa. Sale con 1 si algo falla.
 * Usa preguntas con respuesta directa, así que no gasta cuota de IA.
 */
import { mkdirSync } from "node:fs";
import { join } from "node:path";
import { chromium } from "playwright";
import { AxeBuilder } from "@axe-core/playwright";

const i = process.argv.indexOf("--sitio");
const SITIO = (i > -1 ? process.argv[i + 1] : "http://localhost:3000").replace(/\/+$/, "");
const SALIDA = join(process.cwd(), ".local", "capturas", "asistente");
mkdirSync(SALIDA, { recursive: true });

const fallas = [];
const ok = (condicion, descripcion) => {
  console.log(`  ${condicion ? "✔" : "✘"} ${descripcion}`);
  if (!condicion) fallas.push(descripcion);
};
const axe = async (p, etiqueta) => {
  const r = await new AxeBuilder({ page: p }).include("[role=dialog], main").withTags(["wcag2a", "wcag2aa", "wcag21a", "wcag21aa"]).analyze();
  ok(r.violations.length === 0, `axe sin problemas en ${etiqueta}${r.violations.length ? `: ${r.violations.map((v) => `${v.id} ${v.nodes[0].target}`).join(", ")}` : ""}`);
};
const enDialogo = (p) => p.evaluate(() => Boolean(document.activeElement?.closest("[role=dialog]")));

const navegador = await chromium.launch();
try {
  console.log("\nEscritorio (1366×768)");
  {
    const ctx = await navegador.newContext({ viewport: { width: 1366, height: 768 }, reducedMotion: "reduce" });
    const p = await ctx.newPage();
    await p.goto(SITIO + "/", { waitUntil: "networkidle" });
    await p.evaluate(() => sessionStorage.clear());
    const burbuja = p.getByRole("button", { name: /Abrir asistente/ });
    await burbuja.click();
    const dialogo = p.getByRole("dialog");
    ok((await dialogo.getAttribute("data-estado")) === "panel", "la burbuja abre el panel");
    ok((await dialogo.getAttribute("aria-modal")) === "false", "el panel no es modal");
    ok(await p.getByLabel("Escribe tu pregunta").evaluate((e) => e === document.activeElement), "el foco va al campo de entrada");
    await p.getByLabel("Escribe tu pregunta").fill("horario de la vacuna antirrábica");
    await p.keyboard.press("Enter");
    await p.getByText("Fuente: Aplicación de vacuna antirrábica").waitFor({ timeout: 20_000 });
    await axe(p, "el panel");
    await p.screenshot({ path: join(SALIDA, "escritorio-panel.png") });

    await p.getByRole("button", { name: "Pantalla completa" }).click();
    ok((await dialogo.getAttribute("data-estado")) === "completo", "expande a pantalla completa");
    ok((await dialogo.getAttribute("aria-modal")) === "true", "la pantalla completa es modal");
    ok(await p.getByText("horario de la vacuna antirrábica").isVisible(), "conserva la conversación al expandir");
    const caja = await dialogo.boundingBox();
    ok(caja && caja.width >= 1360 && caja.height >= 760, "ocupa toda la pantalla");
    const anchoBurbuja = await p.locator("[role=dialog] [role=log] .rounded-2xl").first().evaluate((e) => e.getBoundingClientRect().width);
    ok(anchoBurbuja < 800, `los mensajes tienen ancho de línea legible (${Math.round(anchoBurbuja)} px)`);
    await axe(p, "pantalla completa");
    await p.screenshot({ path: join(SALIDA, "escritorio-completo.png") });

    for (let k = 0; k < 15; k++) await p.keyboard.press("Tab");
    ok(await enDialogo(p), "el foco queda atrapado en el diálogo con Tab");
    for (let k = 0; k < 15; k++) await p.keyboard.press("Shift+Tab");
    ok(await enDialogo(p), "el foco queda atrapado con Shift+Tab");

    await p.keyboard.press("Escape");
    ok((await dialogo.getAttribute("data-estado")) === "panel", "Esc en pantalla completa vuelve al panel");
    ok(await p.getByText("Fuente: Aplicación de vacuna antirrábica").isVisible(), "conserva la conversación al reducir");
    await p.keyboard.press("Escape");
    ok(!(await dialogo.isVisible()), "Esc en el panel cierra el asistente");
    ok(await burbuja.evaluate((e) => e === document.activeElement), "el foco vuelve al botón del asistente");

    await p.goto(SITIO + "/asistente", { waitUntil: "networkidle" });
    ok(await p.getByText("horario de la vacuna antirrábica").isVisible(), "/asistente muestra la misma conversación");
    ok((await p.getByRole("button", { name: /Abrir asistente/ }).count()) === 0, "/asistente no muestra el botón flotante");
    await axe(p, "/asistente");
    await p.screenshot({ path: join(SALIDA, "pagina-asistente.png") });
    await ctx.close();
  }

  console.log("\nMóvil (390×844)");
  {
    const ctx = await navegador.newContext({ viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true, reducedMotion: "reduce" });
    const p = await ctx.newPage();
    await p.goto(SITIO + "/", { waitUntil: "networkidle" });
    await p.evaluate(() => sessionStorage.clear());
    await p.getByRole("button", { name: /Abrir asistente/ }).tap();
    const dialogo = p.getByRole("dialog");
    ok((await dialogo.getAttribute("data-estado")) === "completo", "abre directo a pantalla completa");
    ok((await p.getByRole("button", { name: "Pantalla completa" }).count()) === 0, "no muestra el botón de expandir");
    await p.screenshot({ path: join(SALIDA, "movil-vacio.png") });

    // Objetivos táctiles dentro del diálogo.
    const chicos = await dialogo.evaluate((d) =>
      [...d.querySelectorAll("button, a, textarea")]
        .map((e) => ({ t: (e.getAttribute("aria-label") ?? e.textContent ?? "").trim().slice(0, 30), r: e.getBoundingClientRect() }))
        .filter((x) => x.r.width && (x.r.height < 44 || x.r.width < 44) && !/Cómo responde Sol/.test(x.t))
        .map((x) => `${x.t} (${Math.round(x.r.width)}×${Math.round(x.r.height)})`),
    );
    ok(chicos.length === 0, `objetivos táctiles ≥ 44 px${chicos.length ? `: ${chicos.join(", ")}` : ""}`);

    await p.getByRole("button", { name: "Requisitos para el tarjetón de discapacidad" }).tap();
    await p.getByText("Fuente: Trámite de tarjetón de discapacidad").waitFor({ timeout: 20_000 });
    ok(!(await p.evaluate(() => document.documentElement.scrollWidth > document.documentElement.clientWidth + 1)), "sin scroll horizontal");

    // Teclado virtual: el alto visible baja a 480 px; el campo debe seguir a la vista.
    await p.setViewportSize({ width: 390, height: 480 });
    await p.getByLabel("Escribe tu pregunta").focus();
    await p.waitForTimeout(400);
    const campo = await p.getByLabel("Escribe tu pregunta").boundingBox();
    ok(campo && campo.y + campo.height <= 480, `con el teclado abierto el campo sigue visible (termina en ${Math.round((campo?.y ?? 0) + (campo?.height ?? 0))} px de 480)`);
    await p.screenshot({ path: join(SALIDA, "movil-teclado.png") });
    await p.setViewportSize({ width: 390, height: 844 });
    await axe(p, "pantalla completa en móvil");
    await p.screenshot({ path: join(SALIDA, "movil-respuesta.png") });
    await ctx.close();
  }
} finally {
  await navegador.close();
}

console.log(fallas.length ? `\n✘ ${fallas.length} comprobaciones fallaron.` : "\n✔ Todo en orden.");
console.log(`Capturas: .local/capturas/asistente/`);
if (fallas.length) process.exitCode = 1;
