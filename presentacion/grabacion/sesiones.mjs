// Inicia sesión una vez con cada cuenta demo y guarda la sesión (storageState) en .local/sesiones/ (Git lo ignora).
// La contraseña se lee de SEED_CUENTAS_PASSWORD (.env.local); nunca se imprime ni aparece en un video.
//   node presentacion/grabacion/sesiones.mjs
import { mkdir, readFile } from "node:fs/promises";
import { join } from "node:path";
import { chromium } from "playwright";
import { SITIO, raizRepo } from "./comun.mjs";

const env = await readFile(join(raizRepo, ".env.local"), "utf8");
const clave = /^SEED_CUENTAS_PASSWORD=(.*)$/m.exec(env)?.[1]?.trim().replace(/^["']|["']$/g, "");
if (!clave) throw new Error("Falta SEED_CUENTAS_PASSWORD en .env.local");

const cuentas = {
  coordinacion: "coordinacion@hteoye.example",
  responsable: "responsable.agua@hteoye.example",
  validador: "responsable.transito@hteoye.example",
};
const dir = join(raizRepo, ".local", "sesiones");
await mkdir(dir, { recursive: true, mode: 0o700 });

const navegador = await chromium.launch();
for (const [nombre, correo] of Object.entries(cuentas)) {
  const ctx = await navegador.newContext();
  const p = await ctx.newPage();
  await p.goto(`${SITIO}/panel/login`);
  await p.getByLabel(/correo/i).fill(correo);
  await p.getByLabel(/contraseña/i).fill(clave);
  await Promise.all([p.waitForURL((u) => !u.pathname.endsWith("/login"), { timeout: 20000 }).catch(() => {}), p.getByRole("button", { name: /entrar|iniciar/i }).click()]);
  const ok = !new URL(p.url()).pathname.endsWith("/login");
  if (ok) await ctx.storageState({ path: join(dir, `${nombre}.json`) });
  console.log(`${ok ? "✓" : "✗"} ${nombre} → ${new URL(p.url()).pathname}`);
  await ctx.close();
}
await navegador.close();
