// Verifica dist/: errores y violaciones de CSP, videos en secuencia, guion sincronizado, precarga,
// cuadros perdidos, movimiento reducido, respaldo MP4, versión ligera y ZIP sin red. Deja capturas en verificacion/capturas/.
// Uso: node presentacion/scripts/verificar.mjs   (con dist/ servido en http://127.0.0.1:8090)
import { execFileSync } from "node:child_process";
import { mkdir, mkdtemp, rm, writeFile } from "node:fs/promises";
import { tmpdir } from "node:os";
import { dirname, join } from "node:path";
import { fileURLToPath, pathToFileURL } from "node:url";
import { chromium } from "playwright";

const raiz = dirname(dirname(fileURLToPath(import.meta.url)));
const dist = join(raiz, "dist");
const capturas = join(raiz, "verificacion", "capturas");
const BASE = process.env.BASE || "http://127.0.0.1:8090/";
await rm(capturas, { recursive: true, force: true });
await mkdir(capturas, { recursive: true });
const fallas = [];
const lineas = [];
const log = (t) => { lineas.push(t); console.log(t); };
const ok = (cond, msg) => { if (!cond) fallas.push(msg); log(`${cond ? "✓" : "✗"} ${msg}`); };
const b = await chromium.launch();

async function abrir(url, { viewport = { width: 1920, height: 1080 }, reducido = false, contexto = {} } = {}) {
  const ctx = await b.newContext({ viewport, reducedMotion: reducido ? "reduce" : "no-preference", ...contexto });
  const p = await ctx.newPage();
  const errores = [];
  p.on("console", (m) => { if (m.type() === "error") errores.push(m.text()); });
  p.on("pageerror", (e) => errores.push(e.message));
  // ERR_ABORTED en videos es normal: el navegador corta la primera petición y pide por rangos
  p.on("requestfailed", (r) => { if (!(r.failure()?.errorText === "net::ERR_ABORTED" && /\.(webm|mp4)$/.test(r.url()))) errores.push(`falló ${r.url().slice(0, 80)}`); });
  await p.goto(url);
  await p.waitForFunction(() => window.__lista === true);
  await p.evaluate(() => document.fonts.ready);
  return { ctx, p, errores };
}
const estado = (p) => p.evaluate(() => {
  const s = document.querySelector(".slide.is-active");
  const vs = [...document.querySelectorAll("video")];
  return {
    hash: location.hash,
    sonando: vs.filter((v) => !v.paused).map((v) => v.dataset.clip),
    fuera: vs.filter((v) => !v.paused && !s.contains(v)).length,
    actuales: [...s.querySelectorAll("video")].map((v) => ({ clip: v.dataset.clip, t: v.currentTime, listo: v.readyState, src: v.currentSrc.split("/").pop() })),
    precargados: vs.filter((v) => v.preload === "auto").map((v) => v.dataset.clip),
  };
});

// 1 ———— Recorrido completo a 1920×1080: cada lámina, sus clips en secuencia y el guion sincronizado
{
  const { ctx, p, errores } = await abrir(BASE + "#/1");
  const sonaron = new Set();
  for (let i = 1; i <= 14; i++) {
    if (i > 1) await p.keyboard.press("ArrowRight");
    await p.waitForTimeout(2600);
    const e = await estado(p);
    ok(e.hash === `#/${i}`, `una pulsación lleva a la lámina ${i} (${e.hash})`);
    await p.screenshot({ path: join(capturas, `${String(i).padStart(2, "0")}.png`) });
    ok(e.fuera === 0, `lámina ${i}: ningún video de otra lámina suena`);
    // Lámina con pasos: cada pulsación muestra una tarjeta más y la lámina no cambia hasta mostrarlas todas
    const pasos = await p.evaluate(() => Number(document.querySelector(".slide.is-active").dataset.pasos || 1));
    if (pasos > 1) {
      const vistas = [];
      for (let k = 1; k < pasos; k++) {
        await p.keyboard.press("ArrowRight");
        await p.waitForTimeout(500);
        vistas.push(await p.evaluate(() => [location.hash, document.querySelectorAll(".slide.is-active [data-paso].visto").length]));
      }
      ok(vistas.every(([h, n], k) => h === `#/${i}` && n === k + 1), `lámina ${i}: ${pasos - 1} tarjetas, una por pulsación (${vistas.map((v) => v[1]).join(", ")})`);
      await p.screenshot({ path: join(capturas, `${String(i).padStart(2, "0")}-completa.png`) });
    }
    if (!e.actuales.length) continue;
    // Se observa la lámina el tiempo de todos sus clips: deben sonar en orden y encender cada línea del guion
    const total = await p.evaluate(() => [...document.querySelectorAll(".slide.is-active video")].reduce((a, v) => a + (v.duration || 0), 0));
    const vistos = new Set(), lineas = new Set(); let avance = 0;
    const fin = Date.now() + (total + 3) * 1000;
    while (Date.now() < fin) {
      const r = await p.evaluate(() => {
        const s = document.querySelector(".slide.is-active");
        const li = [...s.querySelectorAll(".guion li")];
        const k = li.findIndex((x) => x.classList.contains("activo"));
        return { sonando: [...s.querySelectorAll("video")].filter((v) => !v.paused).map((v) => v.dataset.clip), activo: k, n: li.length, p: k >= 0 ? Number(li[k].style.getPropertyValue("--p")) : 0 };
      });
      r.sonando.forEach((c) => { vistos.add(c); sonaron.add(c); });
      if (r.activo >= 0) lineas.add(r.activo);
      avance = Math.max(avance, r.p);
      if (vistos.size === e.actuales.length && lineas.size === r.n) break;
      await p.waitForTimeout(400);
    }
    const n = await p.evaluate(() => document.querySelectorAll(".slide.is-active .guion li").length);
    ok(vistos.size === e.actuales.length, `lámina ${i}: suenan sus ${e.actuales.length} clips en secuencia (${[...vistos].join(", ")})`);
    ok(lineas.size === n && avance > 0.2, `lámina ${i}: el guion enciende sus ${n} líneas al ritmo del video (${lineas.size}/${n})`);
  }
  ok(sonaron.size === 11, `clips reproducidos en el recorrido: ${sonaron.size}/11`);
  await p.keyboard.press("ArrowLeft");
  await p.waitForTimeout(600);
  ok((await estado(p)).hash === "#/13", "la flecha izquierda regresa una lámina");
  await p.keyboard.press("ArrowLeft");
  await p.waitForTimeout(700);
  const vuelta = await p.evaluate(() => [location.hash, document.querySelectorAll(".slide.is-active [data-paso].visto").length]);
  ok(vuelta[0] === "#/12" && vuelta[1] === 4, `al regresar a la 12 se ve completa (${vuelta.join(", ")} tarjetas)`);
  // Precarga: al estar en la 4, la 5 ya tiene preload=auto
  await p.evaluate(() => { location.hash = "#/4"; });
  await p.waitForTimeout(1500);
  const pre = await estado(p);
  ok(pre.precargados.includes("sol-texto"), "al entrar a la 4 se precarga el video de la 5");
  ok(errores.length === 0, `sin errores de consola ni de CSP${errores.length ? ": " + errores.slice(0, 3).join(" | ") : ""}`);
  await ctx.close();
}

// 1b ———— Cuadros perdidos: recorrido 3→11 (videos, pasos y transiciones) con aceleración por GPU y sin ella
for (const [nombre, args] of [["con GPU", ["--ignore-gpu-blocklist", "--enable-gpu-rasterization", "--use-gl=angle", "--use-angle=vulkan"]], ["por software", []]]) {
  const nav = await chromium.launch({ args });
  const p = await nav.newPage({ viewport: { width: 1920, height: 1080 } });
  await p.goto(BASE + "#/3");
  await p.waitForFunction(() => window.__lista === true);
  await p.waitForTimeout(1500);
  const r = await p.evaluate(() => new Promise((res) => {
    const tareas = [];
    new PerformanceObserver((l) => l.getEntries().forEach((e) => tareas.push(Math.round(e.duration)))).observe({ type: "longtask" });
    const t = []; let last = performance.now(); const fin = performance.now() + 26000;
    const loop = (now) => { t.push(now - last); last = now; if (now < fin) requestAnimationFrame(loop); else res({ n: t.length, largos: t.filter((d) => d > 50).length, max: Math.round(Math.max(...t)), tareas }); };
    requestAnimationFrame(loop);
    for (let k = 1; k <= 12; k++) setTimeout(() => document.dispatchEvent(new KeyboardEvent("keydown", { key: "ArrowRight" })), k * 2000);
  }));
  log(`  ${nombre}: ${r.largos} de ${r.n} cuadros pasaron de 50 ms (máximo ${r.max} ms); tareas largas del hilo principal: ${r.tareas.join(", ") || "ninguna"}`);
  // Sin pantalla, el ritmo de rAF no refleja el de un monitor; lo que sí depende de la página son las tareas largas.
  if (nombre === "con GPU") ok(r.tareas.filter((d) => d > 100).length === 0, "sin tareas de más de 100 ms en el hilo principal durante el recorrido");
  await nav.close();
}

// 2 ———— Cinco tamaños de pantalla: la lámina cabe y no se desborda
for (const [w, h] of [[1920, 1080], [1280, 720], [1366, 768], [2560, 1440], [1024, 768]]) {
  const { ctx, p } = await abrir(BASE + "#/4", { viewport: { width: w, height: h } });
  await p.waitForTimeout(1200);
  const caja = await p.evaluate(() => { const r = document.querySelector(".stage").getBoundingClientRect(); return { x: r.x, y: r.y, w: r.width, h: r.height }; });
  ok(caja.x >= -1 && caja.y >= -1 && caja.x + caja.w <= w + 1 && caja.y + caja.h <= h + 1, `${w}×${h}: el escenario 16:9 cabe (${Math.round(caja.w)}×${Math.round(caja.h)})`);
  // Ningún elemento sale de su lámina
  const fuera = await p.evaluate(() => {
    const st = document.querySelector(".stage").getBoundingClientRect();
    return [...document.querySelectorAll(".slide.is-active *")].filter((el) => {
      const r = el.getBoundingClientRect();
      return r.width && !el.closest(".resplandor, .paisaje") && (r.right > st.right + 2 || r.bottom > st.bottom + 2);
    }).map((el) => el.className.baseVal ?? el.className).slice(0, 3);
  });
  ok(fuera.length === 0, `${w}×${h}: nada se sale de la lámina 4${fuera.length ? " (" + fuera.join(", ") + ")" : ""}`);
  await p.screenshot({ path: join(capturas, `tam-${w}x${h}.png`) });
  await ctx.close();
}
// Todas las láminas, desbordes a 1920×1080 en estado final
{
  const { ctx, p } = await abrir(BASE + "?estatico=1#/1");
  for (let i = 1; i <= 14; i++) {
    await p.evaluate((i) => { location.hash = `#/${i}`; }, i);
    await p.waitForTimeout(250);
    const fuera = await p.evaluate(() => {
      const st = document.querySelector(".stage").getBoundingClientRect();
      return [...document.querySelectorAll(".slide.is-active *")].filter((el) => {
        const r = el.getBoundingClientRect();
        // El resplandor y el paisaje son fondos que se extienden a propósito más allá del borde
        return r.width && !el.closest(".resplandor, .paisaje") && (r.right > st.right + 2 || r.bottom > st.bottom + 2 || r.left < st.left - 2);
      }).map((el) => el.className.baseVal ?? el.className).slice(0, 3);
    });
    ok(fuera.length === 0, `lámina ${i}: sin desbordes${fuera.length ? " (" + fuera.join(", ") + ")" : ""}`);
  }
  await ctx.close();
}

// 3 ———— Movimiento reducido: sin autoplay; la tecla P reproduce
{
  const { ctx, p, errores } = await abrir(BASE + "#/5", { reducido: true });
  await p.waitForTimeout(1200);
  const e1 = await estado(p);
  ok(e1.sonando.length === 0, "movimiento reducido: los videos no arrancan solos");
  await p.keyboard.press("p");
  await p.waitForTimeout(1500);
  const e2 = await estado(p);
  ok(e2.sonando.length === 1, "movimiento reducido: la tecla P reproduce el video");
  const anim = await p.evaluate(() => document.getAnimations().filter((a) => a.effect?.getComputedTiming().duration > 200).length);
  ok(anim === 0, `movimiento reducido: sin animaciones de más de 200 ms (${anim})`);
  const guion = await p.evaluate(() => [...document.querySelectorAll(".slide.is-active .guion-t")].every((x) => getComputedStyle(x).opacity === "1"));
  ok(guion, "movimiento reducido: el guion completo se lee sin depender del video");
  await p.evaluate(() => { location.hash = "#/12"; });
  await p.waitForTimeout(600);
  const tarjetas = await p.evaluate(() => [...document.querySelectorAll(".slide.is-active .ayuda")].every((x) => getComputedStyle(x).opacity === "1"));
  ok(tarjetas, "movimiento reducido: la lámina 12 muestra sus cuatro tarjetas desde el inicio");
  await p.screenshot({ path: join(capturas, "reducido-05.png") });
  ok(errores.length === 0, "movimiento reducido: sin errores");
  await ctx.close();
}

// 4 ———— Respaldo MP4: un navegador sin WebM usa el MP4
{
  const { ctx, p } = await abrir(BASE + "#/1");
  await p.addInitScript(() => {});
  await p.evaluate(() => {
    HTMLMediaElement.prototype.canPlayType = function (t) { return /webm/.test(t) ? "" : "maybe"; };
    document.querySelectorAll("video").forEach((v) => {
      const webm = v.querySelector('source[type="video/webm"]');
      webm?.remove();
      v.load();
    });
    location.hash = "#/8";
  });
  await p.waitForTimeout(2500);
  const e = await estado(p);
  ok(e.actuales[0]?.src.endsWith(".mp4") && e.actuales[0].t > 0.3, `respaldo MP4: reproduce ${e.actuales[0]?.src}`);
  await ctx.close();
}

// 5 ———— Sin red: el ZIP descomprimido y la versión ligera abiertos desde file://
{
  const tmp = await mkdtemp(join(tmpdir(), "hteoye-zip-"));
  execFileSync("unzip", ["-q", join(dist, "H-TEOYE-presentacion.zip"), "-d", tmp]);
  const { ctx, p, errores } = await abrir(pathToFileURL(join(tmp, "index.html")).href + "#/5", { contexto: { offline: true } });
  await p.waitForTimeout(2500);
  const e = await estado(p);
  ok(e.sonando.length === 1 && e.actuales[0].t > 0.3, `ZIP sin red (file://): reproduce ${e.sonando.join(", ") || "nada"}`);
  ok(errores.length === 0, `ZIP sin red: sin errores${errores.length ? ": " + errores.slice(0, 2).join(" | ") : ""}`);
  await ctx.close();
  await rm(tmp, { recursive: true, force: true });
  const l = await abrir(pathToFileURL(join(dist, "H-TEOYE-presentacion-ligera.html")).href + "#/5", { contexto: { offline: true } });
  await l.p.waitForTimeout(1200);
  const imgs = await l.p.evaluate(() => [...document.querySelectorAll(".capa img")].filter((i) => i.complete && i.naturalWidth > 0).length);
  ok(imgs === 11, `ligera sin red: ${imgs}/11 fotogramas cargados`);
  ok(l.errores.length === 0, "ligera sin red: sin errores");
  await l.p.screenshot({ path: join(capturas, "ligera-05.png") });
  await l.ctx.close();
}

await b.close();
log(fallas.length ? `\n✗ ${fallas.length} comprobaciones fallaron` : "\n✓ todo en orden");
await writeFile(join(raiz, "verificacion", "reporte.md"), `# Verificación de la presentación\n\nFecha: ${new Date().toISOString()} · Chromium de Playwright sin interfaz · ${BASE}\n\n\`\`\`\n${lineas.join("\n")}\n\`\`\`\n`);
process.exit(fallas.length ? 1 : 0);
