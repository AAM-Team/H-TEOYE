// Posproducción de las tomas crudas (.local/tomas-crudas) según grabacion/montaje.json:
// corte, aceleración uniforme, WebM VP9 + MP4 H.264 sin audio y póster WebP. Falla si un clip pasa de 4 MB.
// Uso: node presentacion/scripts/postproducir.mjs [toma …]
import { execFileSync } from "node:child_process";
import { mkdir, readFile, stat, writeFile } from "node:fs/promises";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const raiz = dirname(dirname(fileURLToPath(import.meta.url)));
const crudos = join(dirname(raiz), ".local", "tomas-crudas");
const salida = join(raiz, "media");
const TOPE = 4 * 1024 * 1024;
const { tomas } = JSON.parse(await readFile(join(raiz, "grabacion", "montaje.json"), "utf8"));
const pedidas = process.argv.slice(2);
await mkdir(salida, { recursive: true });

const ff = (args) => execFileSync("ffmpeg", ["-v", "error", "-y", ...args], { stdio: ["ignore", "ignore", "inherit"] });
const manifiestoRuta = join(salida, "manifiesto.json");
const manifiesto = JSON.parse(await readFile(manifiestoRuta, "utf8").catch(() => "{}"));
let fallos = 0;

/** Expresión por tramos con smoothstep entre puntos [t, valor] (en segundos del clip final). */
function tramos(puntos) {
  let e = String(puntos.at(-1)[1]);
  for (let i = puntos.length - 2; i >= 0; i--) {
    const [t0, v0] = puntos[i], [t1, v1] = puntos[i + 1];
    const u = `clip((it-${t0})/${Math.max(t1 - t0, 0.001)},0,1)`;
    e = `if(lt(it,${t1}),${v0}+(${v1 - v0})*(${u})*(${u})*(3-2*(${u})),${e})`;
  }
  return `if(lt(it,${puntos[0][0]}),${puntos[0][1]},${e})`;
}
function camara(puntos = [[0, 0.5, 0.5, 1]]) {
  const z = tramos(puntos.map((p) => [p[0], p[3]]));
  const cx = tramos(puntos.map((p) => [p[0], p[1]]));
  const cy = tramos(puntos.map((p) => [p[0], p[2]]));
  const x = `max(0,min(iw-iw/zoom,(${cx})*iw-iw/zoom/2))`;
  const y = `max(0,min(ih-ih/zoom,(${cy})*ih-ih/zoom/2))`;
  return `scale=3840:2160:flags=bicubic,zoompan=z='${z}':x='${x}':y='${y}':d=1:s=1600x900:fps=30`;
}

for (const [nombre, t] of Object.entries(tomas)) {
  if (pedidas.length && !pedidas.includes(nombre)) continue;
  const fuente = join(crudos, `${nombre}.webm`);
  // Tramos: [desde, hasta, velocidad] en segundos del video crudo. Si no hay, un solo tramo con desde/hasta/velocidad.
  const tramos = t.tramos || [[t.desde, t.hasta, t.velocidad]];
  // Convierte un segundo del video crudo al segundo del clip final
  const aFinal = (x) => { let f = 0; for (const [a, b, v] of tramos) { if (x <= a) break; f += (Math.min(x, b) - a) / v; } return +f.toFixed(3); };
  const puntos = t.camaraCruda ? t.camaraCruda.map(([x, ...r]) => [aFinal(x), ...r]) : t.camara;
  // Teléfono: Playwright deja el área útil (390×844) en la esquina de un lienzo 780×1688; se recorta.
  // Escritorio: cámara virtual (zoom y paneo suaves) a 1600×900; se escala primero a 4K para que el paneo no tiemble.
  const escala = t.movil ? "crop=390:844:0:0,scale=540:-2:flags=lanczos" : camara(puntos);
  const cortes = tramos.map(([a, b, v], k) => `[c${k}]trim=start=${a}:end=${b},setpts=(PTS-STARTPTS)/${v}[s${k}]`).join(";");
  const filtro = `[0:v]split=${tramos.length}${tramos.map((_, k) => `[c${k}]`).join("")};${cortes};${tramos.map((_, k) => `[s${k}]`).join("")}concat=n=${tramos.length}:v=1:a=0,fps=30,${escala},format=yuv420p[v]`;
  const webm = join(salida, `${nombre}.webm`);
  const mp4 = join(salida, `${nombre}.mp4`);
  const poster = join(salida, `${nombre}.webp`);
  // VP9 en dos pasadas con calidad constante limitada; H.264 con CRF y faststart para que empiece a reproducir pronto.
  const vp9 = ["-i", fuente, "-filter_complex", filtro, "-map", "[v]", "-an", "-c:v", "libvpx-vp9", "-b:v", "850k", "-maxrate", "1400k", "-crf", "36", "-row-mt", "1", "-deadline", "good", "-cpu-used", "2"];
  ff([...vp9, "-pass", "1", "-passlogfile", `/tmp/vp9-${nombre}`, "-f", "webm", "/dev/null"]);
  ff([...vp9, "-pass", "2", "-passlogfile", `/tmp/vp9-${nombre}`, webm]);
  ff(["-i", fuente, "-filter_complex", filtro, "-map", "[v]", "-an", "-c:v", "libx264", "-preset", "slow", "-crf", "26", "-maxrate", "2200k", "-bufsize", "4400k", "-profile:v", "high", "-movflags", "+faststart", mp4]);
  const duracion = +execFileSync("ffprobe", ["-v", "error", "-show_entries", "format=duration", "-of", "csv=p=0", mp4]).toString();
  const seg = t.poster < 0 ? Math.max(0, duracion + t.poster) : t.poster;
  ff(["-ss", seg.toFixed(2), "-i", mp4, "-frames:v", "1", "-c:v", "libwebp", "-quality", "82", poster]);
  const pesos = { webm: (await stat(webm)).size, mp4: (await stat(mp4)).size, poster: (await stat(poster)).size };
  const excede = Object.entries(pesos).filter(([k, v]) => k !== "poster" && v > TOPE);
  if (excede.length) fallos++;
  // Marcas de la grabación (abierto, enviada, respuesta…) en segundos del clip final, para sincronizar la lámina
  const crudas = JSON.parse(await readFile(join(crudos, `${nombre}.marcas.json`), "utf8").catch(() => "{}"));
  const marcas = Object.fromEntries(Object.entries(crudas).map(([m, x]) => [m, Math.min(aFinal(x), +duracion.toFixed(2))]).filter(([, x]) => x > 0));
  manifiesto[nombre] = { duracion: +duracion.toFixed(2), velocidad: t.velocidad ?? null, entorno: t.entorno, movil: !!t.movil, marcas, pesos };
  console.log(`${excede.length ? "✗" : "✓"} ${nombre.padEnd(13)} ${duracion.toFixed(1).padStart(5)} s ×${t.velocidad ?? "var"}  webm ${(pesos.webm / 1e6).toFixed(2)} MB  mp4 ${(pesos.mp4 / 1e6).toFixed(2)} MB  póster ${(pesos.poster / 1e3).toFixed(0)} KB`);
}
await writeFile(manifiestoRuta, JSON.stringify(manifiesto, null, 2));
const total = Object.values(manifiesto).reduce((s, m) => s + m.pesos.webm + m.pesos.mp4 + m.pesos.poster, 0);
console.log(`Total media: ${(total / 1e6).toFixed(1)} MB`);
if (fallos) { console.error(`${fallos} clip(s) pasan de 4 MB`); process.exit(1); }
