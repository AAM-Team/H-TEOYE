/**
 * Prueba en navegador real de «Mis trámites» y de la app instalable (Playwright + axe).
 *
 *   npm run revision:mis-tramites -- --sitio http://localhost:3005      (contra `npm start`: el service worker
 *                                                                        sólo se registra en producción)
 *
 * Manifiesto enlazado y válido; agregar desde ?agregar=; marcar un requisito y que sobreviva a recargar; abrir la
 * lista sin conexión (service worker); que nada de la lista salga del dispositivo; enlace de WhatsApp; vista de
 * impresión sin encabezado ni asistente; móvil sin scroll horizontal; axe (WCAG 2.1 AA). Sale con 1 si algo falla.
 */
import { mkdirSync } from "node:fs";
import { join } from "node:path";
import { chromium } from "playwright";
import { AxeBuilder } from "@axe-core/playwright";

const i = process.argv.indexOf("--sitio");
const SITIO = (i > -1 ? process.argv[i + 1] : "http://localhost:3000").replace(/\/+$/, "");
const SALIDA = join(process.cwd(), ".local", "capturas", "mis-tramites");
mkdirSync(SALIDA, { recursive: true });
const fallas = [];
const ok = (condicion, descripcion) => {
  console.log(`  ${condicion ? "✔" : "✘"} ${descripcion}`);
  if (!condicion) fallas.push(descripcion);
};

const navegador = await chromium.launch();
try {
  const ctx = await navegador.newContext({ viewport: { width: 390, height: 844 }, isMobile: true, hasTouch: true, reducedMotion: "reduce" });
  const p = await ctx.newPage();
  const salientes = [];
  p.on("request", (r) => {
    if (r.method() !== "GET") salientes.push(`${r.method()} ${r.url()} ${r.postData() ?? ""}`);
  });

  console.log("\nApp instalable");
  await p.goto(SITIO + "/", { waitUntil: "networkidle" });
  const href = await p.locator('link[rel="manifest"]').getAttribute("href");
  ok(Boolean(href), "la página enlaza el manifiesto");
  const m = await (await p.request.get(new URL(href, SITIO).toString())).json();
  ok(m.display === "standalone" && m.start_url === "/" && m.icons.some((x) => x.sizes === "512x512"), "manifiesto con standalone, inicio e ícono de 512");
  for (const icono of m.icons) ok((await p.request.get(SITIO + icono.src)).ok(), `ícono ${icono.src} disponible`);

  console.log("\nMis trámites (móvil 390×844)");
  await p.goto(SITIO + "/mis-tramites?agregar=HMO-00455", { waitUntil: "networkidle" });
  await p.getByRole("heading", { level: 2, name: "Permiso para maniobra de carga y descarga" }).waitFor({ timeout: 15_000 });
  ok(new URL(p.url()).search === "", "la dirección queda limpia después de agregar");
  const casillas = p.getByRole("checkbox");
  ok((await casillas.count()) > 0, "muestra los requisitos como casillas");
  await casillas.first().check();
  await p.reload({ waitUntil: "networkidle" });
  ok(await p.getByRole("checkbox").first().isChecked(), "lo marcado se conserva al recargar (localStorage)");
  const guardado = await p.evaluate(() => localStorage.getItem("hteoye:mis-tramites") ?? "");
  ok(guardado.includes("HMO-00455"), "la lista está en localStorage");
  ok(!salientes.some((s) => s.includes("HMO-00455") || s.includes("hecho")), "la lista no se envía al servidor");
  const wa = await p.getByRole("link", { name: /Compartir por WhatsApp/ }).getAttribute("href");
  ok(wa?.startsWith("https://wa.me/?text=") && decodeURIComponent(wa).includes("✅"), "enlace de WhatsApp con la lista y lo marcado");
  ok(await p.evaluate(() => document.documentElement.scrollWidth <= window.innerWidth + 1), "sin scroll horizontal");
  const axe = await new AxeBuilder({ page: p }).include("main").withTags(["wcag2a", "wcag2aa", "wcag21a", "wcag21aa"]).analyze();
  ok(axe.violations.length === 0, `axe sin problemas${axe.violations.length ? `: ${axe.violations.map((v) => `${v.id} ${v.nodes[0].target}`).join(", ")}` : ""}`);
  await p.screenshot({ path: join(SALIDA, "movil.png"), fullPage: true });

  console.log("\nImpresión");
  await p.emulateMedia({ media: "print" });
  ok(!(await p.getByRole("button", { name: /Abrir asistente/ }).isVisible().catch(() => false)), "al imprimir no aparece el asistente");
  ok(!(await p.getByRole("button", { name: "Imprimir" }).isVisible()), "al imprimir no aparecen los botones");
  ok(await p.getByRole("checkbox").first().isVisible(), "al imprimir sí aparece la checklist");
  await p.emulateMedia({ media: "screen" });

  console.log("\nSin conexión (service worker)");
  const listo = await p.evaluate(async () => {
    if (!("serviceWorker" in navigator)) return false;
    const r = await Promise.race([navigator.serviceWorker.ready.then(() => true), new Promise((ok) => setTimeout(() => ok(false), 8000))]);
    return r;
  });
  ok(listo, "el service worker quedó activo");
  if (listo) {
    await p.reload({ waitUntil: "networkidle" });
    await ctx.setOffline(true);
    await p.goto(SITIO + "/mis-tramites", { waitUntil: "domcontentloaded" }).catch(() => {});
    await p.getByRole("heading", { level: 2, name: "Permiso para maniobra de carga y descarga" }).waitFor({ timeout: 10_000 }).catch(() => {});
    ok(await p.getByRole("heading", { level: 2, name: "Permiso para maniobra de carga y descarga" }).isVisible().catch(() => false), "Mis trámites abre sin conexión con la lista");
    await p.goto(SITIO + "/resultados", { waitUntil: "domcontentloaded" }).catch(() => {});
    ok(await p.getByRole("heading", { name: "Sin conexión" }).isVisible().catch(() => false), "otra página sin conexión muestra «Sin conexión» (no datos viejos)");
    await ctx.setOffline(false);
  }
  await ctx.close();
} finally {
  await navegador.close();
}
console.log(fallas.length ? `\n✘ ${fallas.length} comprobaciones fallaron.` : "\n✔ Todo en orden.");
console.log(`Capturas: ${SALIDA.replace(process.cwd() + "/", "")}/`);
process.exit(fallas.length ? 1 : 0);
