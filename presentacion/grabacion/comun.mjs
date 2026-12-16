// Utilidades de grabación: contextos con video, cursor visible con efecto de clic y pausas naturales.
import { mkdir, rename, rm, writeFile } from "node:fs/promises";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";
import { chromium } from "playwright";

export const raizRepo = dirname(dirname(dirname(fileURLToPath(import.meta.url))));
export const SITIO = process.env.SITIO || "https://h-teoye.amplify.app";
export const crudos = join(raizRepo, ".local", "tomas-crudas");
export const sesion = (n) => join(raizRepo, ".local", "sesiones", `${n}.json`);

// Cursor dibujado en la página (Playwright no graba el cursor del sistema) y anillo al hacer clic.
const CURSOR = `
(() => {
  const poner = () => {
    if (document.getElementById("__cursor")) return;
    const s = document.createElement("style");
    s.textContent = \`#__cursor{position:fixed;left:0;top:0;width:28px;height:28px;margin:-4px 0 0 -4px;z-index:2147483647;pointer-events:none;transition:transform .45s cubic-bezier(.2,.8,.2,1)}
#__cursor svg{width:28px;height:28px;filter:drop-shadow(0 2px 3px rgba(0,0,0,.35))}
.__anillo{position:fixed;width:44px;height:44px;margin:-22px 0 0 -22px;border-radius:50%;border:3px solid #f0a64a;z-index:2147483646;pointer-events:none;animation:__a .55s ease-out forwards}
@keyframes __a{from{opacity:1;transform:scale(.3)}to{opacity:0;transform:scale(1.4)}}
nextjs-portal{display:none!important}
img[src*="ayuntamiento"],img[src*="escudo"],img[srcset*="ayuntamiento"],img[srcset*="escudo"]{visibility:hidden!important}\`;
    document.documentElement.append(s);
    const c = document.createElement("div");
    c.id = "__cursor";
    c.innerHTML = '<svg viewBox="0 0 24 24"><path d="M4 2l15 11-7 1.4L8.5 21z" fill="#fff" stroke="#111" stroke-width="1.5" stroke-linejoin="round"/></svg>';
    document.documentElement.append(c);
    addEventListener("mousemove", (e) => { c.style.transform = \`translate(\${e.clientX}px,\${e.clientY}px)\`; }, true);
    addEventListener("mousedown", (e) => { const r = document.createElement("div"); r.className = "__anillo"; r.style.left = e.clientX + "px"; r.style.top = e.clientY + "px"; document.documentElement.append(r); setTimeout(() => r.remove(), 700); }, true);
  };
  if (document.readyState === "loading") addEventListener("DOMContentLoaded", poner); else poner();
})();`;

// Zoom de página (texto más grande y nítido en el video). El panel de Sol calcula su alto con 100dvh, que con
// zoom quedaría más alto que la ventana: se fija al alto real dividido entre el zoom.
const ZOOM = (z) => `addEventListener("DOMContentLoaded", () => {
  document.documentElement.style.zoom = "${z}";
  const s = document.createElement("style");
  s.textContent = ".asistente-panel{--alto-visible:${Math.round(1080 / z)}px!important}.asistente-panel.rounded-\\[1\\.5rem\\]{height:min(620px,calc(${Math.round(1080 / z)}px - 9rem))!important}";
  document.documentElement.append(s);
});`;
export async function grabar(nombre, { movil = false, estado, args = [], zoom } = {}, guion) {
  await mkdir(crudos, { recursive: true });
  const tam = movil ? { width: 390, height: 844 } : { width: 1920, height: 1080 };
  const navegador = await chromium.launch({ args });
  const ctx = await navegador.newContext({
    viewport: tam,
    deviceScaleFactor: movil ? 2 : 1,
    isMobile: movil,
    hasTouch: movil,
    locale: "es-MX",
    timezoneId: "America/Hermosillo",
    storageState: estado,
    recordVideo: { dir: crudos, size: movil ? { width: 780, height: 1688 } : tam },
  });
  await ctx.addInitScript(CURSOR);
  if (zoom) await ctx.addInitScript(ZOOM(zoom));
  const p = await ctx.newPage();
  const inicio = Date.now();
  const marcas = [];
  const marca = (m) => marcas.push([((Date.now() - inicio) / 1000).toFixed(2), m]);
  try {
    await guion(p, { marca, ctx });
  } finally {
    const video = p.video();
    await ctx.close();
    await navegador.close();
    const destino = join(crudos, `${nombre}.webm`);
    await rm(destino, { force: true });
    if (video) await rename(await video.path(), destino);
    await writeFile(join(crudos, `${nombre}.marcas.json`), JSON.stringify(Object.fromEntries(marcas.map(([t, m]) => [m, +t])), null, 1));
    console.log(`✓ ${nombre} · ${((Date.now() - inicio) / 1000).toFixed(1)} s`);
    for (const [t, m] of marcas) console.log(`   ${t}s ${m}`);
  }
}

export const pausa = (p, ms) => p.waitForTimeout(ms);

/** Mueve el cursor de forma visible hasta el elemento y hace clic. */
export async function clic(p, loc, { espera = 450 } = {}) {
  await loc.scrollIntoViewIfNeeded();
  // Radios y casillas visualmente ocultos (sr-only): se apunta y se hace clic en su etiqueta.
  const caja = await loc.boundingBox();
  if (caja && caja.width < 4) {
    const etiqueta = loc.locator("xpath=ancestor::label[1]");
    if (await etiqueta.count()) loc = etiqueta;
  }
  const b = await loc.boundingBox();
  if (!b) throw new Error("elemento sin caja");
  await p.mouse.move(b.x + b.width / 2, b.y + b.height / 2, { steps: 18 });
  await pausa(p, espera);
  await loc.click();
}

/** Escribe con ritmo humano. */
export const escribir = (loc, texto, retraso = 55) => loc.pressSequentially(texto, { delay: retraso });

/** Lleva la conversación al inicio de la última pregunta y la recorre despacio hasta el final, para leer la respuesta. */
export async function leerRespuesta(p, marca, { pxPorSegundo = 70, pausaInicial = 1800 } = {}) {
  const log = p.getByRole("log", { name: "Conversación con Sol" });
  const mover = (destino, ms) => log.evaluate((l, [d, ms]) => new Promise((res) => {
    const y0 = l.scrollTop, y1 = d === "fin" ? l.scrollHeight - l.clientHeight : d, t0 = performance.now();
    const paso = (t) => { const u = Math.min(1, (t - t0) / ms); l.scrollTop = y0 + (y1 - y0) * (u < 0.5 ? 2 * u * u : 1 - (-2 * u + 2) ** 2 / 2); if (u < 1) requestAnimationFrame(paso); else res(); };
    requestAnimationFrame(paso);
  }), [destino, ms]);
  // Inicio de la última burbuja de la persona (la pregunta)
  const inicio = await log.evaluate((l) => {
    const ultima = [...l.querySelectorAll(".justify-end")].at(-1);
    if (!ultima) return 0;
    const antes = l.scrollTop;
    ultima.scrollIntoView({ block: "start" });
    const y = Math.max(0, l.scrollTop - 16);
    l.scrollTop = antes;
    return y;
  });
  await mover(inicio, 900);
  marca("lectura-inicio");
  await pausa(p, pausaInicial);
  const resto = await log.evaluate((l) => l.scrollHeight - l.clientHeight - l.scrollTop);
  if (resto > 4) await mover("fin", Math.max(1200, (resto / pxPorSegundo) * 1000));
  marca("lectura-fin");
  await pausa(p, 1600);
}
