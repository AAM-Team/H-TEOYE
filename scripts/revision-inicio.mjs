/**
 * Prueba visual automática de la página de inicio con Playwright (sin capturas de referencia guardadas:
 * se generan en cada ejecución).
 *
 *   npm run revision:inicio -- --sitio http://localhost:3005 --etiqueta antes
 *
 * Revisa, en 320, 360, 390, 768, 1024, 1366, 1440 y 1920 px de ancho (900 px de alto), más 360×640 y 1366×768:
 *  - desplazamiento horizontal y elementos que salen de la pantalla;
 *  - contenido recortado (texto cortado por overflow-hidden o line-clamp involuntario);
 *  - que el título y el botón principal «Evaluar un trámite» se vean sin hacer scroll en 360×640 y 1366×768;
 *  - CLS (Cumulative Layout Shift) y LCP (Largest Contentful Paint);
 *  - el botón flotante del asistente tapando botones o enlaces.
 * Y además: móvil 360×640 con red lenta simulada (Fast 3G y CPU 4× más lenta) y escritorio sin JavaScript.
 *
 * Criterios (sale con 1 si no se cumplen): sin scroll horizontal, cero recortes, título y CTA visibles,
 * CLS < 0.1, LCP < 2.5 s en móvil con red lenta, contenido principal visible sin JavaScript.
 * Capturas y reporte en .local/capturas/inicio/<etiqueta>/.
 */
import { mkdirSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import { chromium } from "playwright";

const arg = (n, d) => {
  const i = process.argv.indexOf(`--${n}`);
  return i > -1 ? process.argv[i + 1] : d;
};
const SITIO = arg("sitio", "http://localhost:3000").replace(/\/+$/, "");
const ETIQUETA = arg("etiqueta", "actual");
const RUTA = arg("ruta", "/");
const SALIDA = join(process.cwd(), ".local", "capturas", "inicio", ETIQUETA);
mkdirSync(SALIDA, { recursive: true });

const TAMANOS = [
  ...[320, 360, 390, 768, 1024, 1366, 1440, 1920].map((w) => ({ nombre: `${w}`, width: w, height: 900 })),
  { nombre: "360x640", width: 360, height: 640, sinScroll: true },
  { nombre: "1366x768", width: 1366, height: 768, sinScroll: true },
];

/** Se inyecta antes de cargar la página: acumula CLS y LCP. */
const OBSERVADORES = () => {
  window.__cls = 0;
  window.__lcp = 0;
  window.__cambios = [];
  // Además del total, se guarda qué se movió en cada cambio de diseño, para explicar un CLS alto.
  const describir = (x) => {
    const n = x.node;
    const el = n?.nodeType === 1 ? n : n?.parentElement;
    if (!el) return "(nodo ya no existe)";
    const clase = String(el.className?.baseVal ?? el.className ?? "").split(" ").slice(0, 3).join(".");
    const texto = (el.textContent || "").trim().replace(/\s+/g, " ").slice(0, 30);
    return `${el.tagName.toLowerCase()}${el.id ? `#${el.id}` : ""}${clase ? `.${clase}` : ""} «${texto}» y ${Math.round(x.previousRect.top)}→${Math.round(x.currentRect.top)}, alto ${Math.round(x.previousRect.height)}→${Math.round(x.currentRect.height)}`;
  };
  new PerformanceObserver((l) => {
    for (const e of l.getEntries()) {
      if (e.hadRecentInput) continue;
      window.__cls += e.value;
      if (e.value >= 0.01) window.__cambios.push({ valor: Number(e.value.toFixed(3)), ms: Math.round(e.startTime), fuentes: e.sources.slice(0, 3).map(describir) });
    }
  }).observe({ type: "layout-shift", buffered: true });
  new PerformanceObserver((l) => {
    const ultima = l.getEntries().at(-1);
    if (ultima) window.__lcp = ultima.startTime;
  }).observe({ type: "largest-contentful-paint", buffered: true });
};

async function medir(pagina) {
  return pagina.evaluate(() => {
    const ancho = document.documentElement.clientWidth;
    const alto = window.innerHeight;
    const visible = (el) => {
      if (!el) return false;
      const r = el.getBoundingClientRect();
      return r.width > 0 && r.height > 0 && r.top >= 0 && r.bottom <= alto && r.left >= 0 && r.right <= ancho;
    };
    const fuera = [...document.querySelectorAll("main *, header *")]
      .filter((e) => {
        const r = e.getBoundingClientRect();
        if (!r.width || getComputedStyle(e).position === "fixed") return false;
        return r.right > ancho + 1 && !e.closest("[class*='overflow-x-auto'], [class*='overflow-hidden'], [aria-hidden='true']");
      })
      .slice(0, 5)
      .map((e) => `${e.tagName.toLowerCase()}.${String(e.className).split(" ").slice(0, 2).join(".")}`);
    // Texto recortado: un elemento con texto propio más alto o más ancho que su caja visible.
    const recortados = [...document.querySelectorAll("main h1, main h2, main h3, main p, main a, main button, main li, main span")]
      .filter((e) => {
        if (!e.textContent?.trim() || e.closest("[aria-hidden='true'], .sr-only")) return false;
        const s = getComputedStyle(e);
        const corta = (s.overflow + s.overflowX + s.overflowY).includes("hidden") || s.textOverflow === "ellipsis" || s.webkitLineClamp !== "none";
        return corta && (e.scrollHeight > e.clientHeight + 2 || e.scrollWidth > e.clientWidth + 2);
      })
      .slice(0, 5)
      .map((e) => `«${e.textContent.trim().slice(0, 40)}»`);
    const h1 = document.querySelector("main h1");
    const cta = [...document.querySelectorAll("main a")].find((a) => /Evaluar un trámite/i.test(a.textContent ?? ""));
    // ¿El botón flotante tapa algún enlace o botón del contenido?
    const flotante = document.querySelector(".asistente-boton");
    let tapa = [];
    if (flotante) {
      const f = flotante.getBoundingClientRect();
      tapa = [...document.querySelectorAll("main a, main button")]
        .filter((e) => {
          const r = e.getBoundingClientRect();
          return r.width && r.bottom > f.top && r.top < f.bottom && r.right > f.left && r.left < f.right;
        })
        .slice(0, 3)
        .map((e) => `«${e.textContent?.trim().slice(0, 30)}»`);
    }
    return {
      scrollHorizontal: document.documentElement.scrollWidth > ancho + 1,
      fuera,
      recortados,
      tituloVisible: visible(h1),
      ctaVisible: visible(cta),
      ctaBottom: cta ? Math.round(cta.getBoundingClientRect().bottom) : null,
      alto,
      tapa,
      cls: Number(window.__cls.toFixed(3)),
      cambios: window.__cambios,
      lcp: Math.round(window.__lcp),
      tituloPx: h1 ? parseFloat(getComputedStyle(h1).fontSize) : null,
      altoTotal: document.documentElement.scrollHeight,
    };
  });
}

const navegador = await chromium.launch();
const reporte = [];
try {
  for (const t of TAMANOS) {
    const ctx = await navegador.newContext({ viewport: { width: t.width, height: t.height }, deviceScaleFactor: 1, isMobile: t.width < 768, hasTouch: t.width < 768 });
    const p = await ctx.newPage();
    await p.addInitScript(OBSERVADORES);
    await p.goto(SITIO + RUTA, { waitUntil: "networkidle" });
    await p.waitForTimeout(1200);
    const m = await medir(p);
    await p.screenshot({ path: join(SALIDA, `${t.nombre}-pantalla.png`) });
    await p.screenshot({ path: join(SALIDA, `${t.nombre}-completa.png`), fullPage: true });
    reporte.push({ vista: t.nombre, sinScroll: Boolean(t.sinScroll), ...m });
    await ctx.close();
  }

  // Móvil con red lenta (Fast 3G de Chrome DevTools) y CPU 4× más lenta.
  {
    const ctx = await navegador.newContext({ viewport: { width: 360, height: 640 }, isMobile: true, hasTouch: true });
    const p = await ctx.newPage();
    const cdp = await ctx.newCDPSession(p);
    await cdp.send("Network.enable");
    await cdp.send("Network.emulateNetworkConditions", { offline: false, latency: 562.5, downloadThroughput: (1.6 * 1024 * 1024) / 8, uploadThroughput: (750 * 1024) / 8 });
    await cdp.send("Emulation.setCPUThrottlingRate", { rate: 4 });
    await p.addInitScript(OBSERVADORES);
    const inicio = Date.now();
    await p.goto(SITIO + RUTA, { waitUntil: "load", timeout: 120_000 });
    const cargaMs = Date.now() - inicio;
    await p.waitForTimeout(2500);
    const m = await medir(p);
    await p.screenshot({ path: join(SALIDA, "360x640-red-lenta.png") });
    reporte.push({ vista: "360x640-red-lenta", sinScroll: true, cargaMs, ...m });
    await ctx.close();
  }

  // Sin JavaScript: el contenido principal debe verse igual.
  {
    const ctx = await navegador.newContext({ viewport: { width: 1366, height: 768 }, javaScriptEnabled: false });
    const p = await ctx.newPage();
    await p.goto(SITIO + RUTA, { waitUntil: "load" });
    // Las animaciones de entrada son sólo CSS: se espera a que terminen para medir lo que ve la persona.
    await p.waitForTimeout(1500);
    const sinJs = await p.evaluate(() => {
      const ocultos = [...document.querySelectorAll("main h1, main h2, main a")].filter((e) => {
        const s = getComputedStyle(e);
        return s.opacity === "0" || s.visibility === "hidden";
      });
      return { titulo: document.querySelector("main h1")?.textContent?.trim() ?? null, ocultos: ocultos.length, ejemplos: ocultos.slice(0, 3).map((e) => e.textContent?.trim().slice(0, 30)) };
    });
    await p.screenshot({ path: join(SALIDA, "1366x768-sin-js.png"), fullPage: true });
    reporte.push({ vista: "1366x768-sin-js", ...sinJs });
    await ctx.close();
  }
} finally {
  await navegador.close();
}

writeFileSync(join(SALIDA, "reporte.json"), JSON.stringify(reporte, null, 2));

const problemas = [];
for (const r of reporte) {
  if (r.vista === "1366x768-sin-js") {
    if (!r.titulo) problemas.push(`${r.vista}: no hay título sin JavaScript`);
    if (r.ocultos) problemas.push(`${r.vista}: ${r.ocultos} títulos o enlaces invisibles sin JavaScript (${r.ejemplos.join(", ")})`);
    continue;
  }
  if (r.scrollHorizontal) problemas.push(`${r.vista}: scroll horizontal (${r.fuera.join(", ")})`);
  if (r.recortados.length) problemas.push(`${r.vista}: texto recortado ${r.recortados.join(", ")}`);
  if (r.sinScroll && !r.tituloVisible) problemas.push(`${r.vista}: el título no se ve sin hacer scroll`);
  if (r.sinScroll && !r.ctaVisible) problemas.push(`${r.vista}: «Evaluar un trámite» no se ve sin scroll (termina en ${r.ctaBottom} px, pantalla de ${r.alto} px)`);
  if (r.cls >= 0.1) {
    const detalle = (r.cambios ?? []).map((c) => `\n     ${c.valor} a los ${c.ms} ms: ${c.fuentes.join(" | ")}`).join("");
    problemas.push(`${r.vista}: CLS ${r.cls}${detalle}`);
  }
  if (r.vista === "360x640-red-lenta" && r.lcp >= 2500) problemas.push(`${r.vista}: LCP ${r.lcp} ms`);
  if (r.tapa.length) problemas.push(`${r.vista}: el botón del asistente tapa ${r.tapa.join(", ")}`);
}

console.log(`\nPágina ${RUTA} en ${SITIO} · etiqueta «${ETIQUETA}»\n`);
console.log("| Vista              | Scroll H | Título | CTA | CLS   | LCP ms | Título px | Alto total |");
console.log("|--------------------|----------|--------|-----|-------|--------|-----------|------------|");
for (const r of reporte.filter((x) => x.vista !== "1366x768-sin-js")) {
  console.log(
    `| ${r.vista.padEnd(18)} | ${(r.scrollHorizontal ? "sí" : "no").padEnd(8)} | ${(r.tituloVisible ? "sí" : "no").padEnd(6)} | ${(r.ctaVisible ? "sí" : "no").padEnd(3)} | ${String(r.cls).padEnd(5)} | ${String(r.lcp).padStart(6)} | ${String(r.tituloPx).padStart(9)} | ${String(r.altoTotal).padStart(10)} |`,
  );
}
console.log(problemas.length ? `\n✘ ${problemas.length} problemas:\n - ${problemas.join("\n - ")}` : "\n✔ Cumple todos los criterios.");
console.log(`\nCapturas: .local/capturas/inicio/${ETIQUETA}/`);
if (problemas.length) process.exitCode = 1;
