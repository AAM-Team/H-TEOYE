// Tomas reales del sitio desplegado. Uso:  node presentacion/grabacion/tomas.mjs <toma> [<toma>…]  (o "todas")
// Producción para lo que sólo lee y para el panel; preview para lo que crea evaluaciones (no quedan marcadas como demo).
import { readFile, writeFile } from "node:fs/promises";
import { join } from "node:path";
import { SITIO, clic, crudos, escribir, grabar, leerRespuesta, pausa, sesion } from "./comun.mjs";

const PREVIEW = "https://preview-3i5o--h-teoye.amplify.app";
const meta = {};
const logrado = {};
const escucharMeta = (p, nombre) =>
  p.on("response", async (r) => {
    if (!r.url().endsWith("/api/asistente") || r.request().method() !== "POST") return;
    const t = await r.text().catch(() => "");
    for (const l of t.split("\n")) if (l.includes('"t":"meta"')) (meta[nombre] ||= []).push(JSON.parse(l.replace(/^data:\s*/, "")));
  });

async function abrirSol(p, { completa = false, marca } = {}) {
  await clic(p, p.getByRole("button", { name: /Abrir asistente/ }));
  await p.getByRole("dialog", { name: /Sol/ }).waitFor();
  marca?.("abierto");
  await pausa(p, 900);
  if (completa) {
    await clic(p, p.getByRole("button", { name: "Pantalla completa" }));
    await pausa(p, 900);
    marca?.("pantalla completa");
  }
}
async function preguntar(p, texto, marca) {
  const caja = p.getByRole("textbox", { name: "Escribe tu pregunta" });
  await clic(p, caja, { espera: 250 });
  await escribir(caja, texto, 45);
  await pausa(p, 400);
  const antes = await p.getByText("¿Te sirvió?").count();
  await clic(p, p.getByRole("button", { name: "Enviar" }), { espera: 250 });
  marca?.("enviada");
  await p.waitForFunction((n) => [...document.querySelectorAll("*")].filter((e) => e.childNodes.length === 1 && e.textContent === "¿Te sirvió?").length > n, antes, { timeout: 60000 });
  marca?.("respuesta");
  await pausa(p, 900);
}
// Sol en pantalla completa con la página al 150 %: pregunta, respuesta y lectura de la respuesta completa
const Z = { zoom: 1.5 };

const tomas = {
  // 1a. El responsable abre el cartel QR de un trámite (escritorio, producción)
  "cartel-qr": () => grabar("cartel-qr", { estado: sesion("responsable") }, async (p, { marca }) => {
    await p.goto(`${SITIO}/panel/qr`, { waitUntil: "networkidle" });
    await pausa(p, 1200);
    marca("lista de QR");
    await clic(p, p.getByRole("link", { name: "Cartel" }).first());
    await p.waitForLoadState("networkidle");
    await pausa(p, 3000);
    marca("cartel");
  }),

  // 1b. Ciudadanía en el teléfono: encuesta completa (preview)
  ciudadania: () => grabar("ciudadania", { movil: true }, async (p, { marca }) => {
    await p.goto(`${PREVIEW}/evaluar/clave/HMO-00455`, { waitUntil: "networkidle" });
    await pausa(p, 1500);
    marca("encuesta abierta");
    const folio = p.getByRole("textbox", { name: "Folio del trámite o servicio" });
    await clic(p, folio);
    await escribir(folio, "DEMO-PRESENTACION-01", 70);
    await pausa(p, 500);
    await clic(p, p.getByRole("radio", { name: /^Presencial/ }));
    marca("folio y modalidad");
    const notas = [5, 4, 4, 3, 5];
    const dimensiones = ["Trato del personal", "Claridad de la información", "Facilidad del trámite", "Rapidez del trámite", "Satisfacción general"];
    for (const [k, d] of dimensiones.entries()) {
      const grupo = p.locator("fieldset").filter({ has: p.locator("legend", { hasText: d }) }).first();
      await clic(p, grupo.getByRole("radio", { name: new RegExp(`^${notas[k]} de 5 estrellas`) }), { espera: 300 });
      await pausa(p, 350);
    }
    marca("cinco calificaciones");
    await clic(p, p.getByRole("checkbox", { name: "No tuve ningún problema" }));
    const pago = p.locator("fieldset").filter({ has: p.locator("legend", { hasText: /pago/ }) }).first();
    await clic(p, pago.getByRole("radio", { name: /^No/ }).first());
    await clic(p, p.getByRole("checkbox", { name: /aviso de privacidad/ }));
    await pausa(p, 600);
    await clic(p, p.getByRole("button", { name: /Enviar/ }).last());
    await p.waitForURL(/gracias/, { timeout: 30000 });
    await pausa(p, 3500);
    marca("gracias");
  }),

  // 2. Sol responde un costo con la ficha oficial (sin IA)
  "sol-texto": () => grabar("sol-texto", Z, async (p, { marca }) => {
    escucharMeta(p, "sol-texto");
    await p.goto(`${SITIO}/`, { waitUntil: "networkidle" });
    await pausa(p, 600);
    await abrirSol(p, { completa: true, marca });
    await preguntar(p, "¿Cuánto cuesta el permiso de carga y descarga?", marca);
    await leerRespuesta(p, marca);
  }),
  // 2b. Una pregunta abierta: responde la IA
  "sol-ia": () => grabar("sol-ia", Z, async (p, { marca }) => {
    escucharMeta(p, "sol-ia");
    await p.goto(`${SITIO}/`, { waitUntil: "networkidle" });
    await pausa(p, 600);
    await abrirSol(p, { completa: true, marca });
    await preguntar(p, "Quiero vender elotes en la calle, ¿qué trámite necesito?", marca);
    await leerRespuesta(p, marca, { pxPorSegundo: 90 });
  }),
  // 3. Requisitos con opciones para aclarar y «Escuchar»
  "sol-completa": () => grabar("sol-completa", Z, async (p, { marca }) => {
    escucharMeta(p, "sol-completa");
    await p.goto(`${SITIO}/`, { waitUntil: "networkidle" });
    await pausa(p, 600);
    await abrirSol(p, { completa: true, marca });
    const antes = await p.getByText("¿Te sirvió?").count();
    await clic(p, p.getByRole("button", { name: "Requisitos para la licencia de funcionamiento" }));
    marca("enviada");
    await p.waitForFunction((n) => [...document.querySelectorAll("*")].filter((e) => e.childNodes.length === 1 && e.textContent === "¿Te sirvió?").length > n, antes, { timeout: 60000 });
    marca("respuesta");
    await pausa(p, 1500);
    const esc = p.getByRole("button", { name: /Escuchar/ }).last();
    if (await esc.count()) await clic(p, esc);
    await pausa(p, 2500);
    marca("escuchar");
  }),
  // 4. Adjuntar una imagen (aviso ficticio sin datos personales)
  "sol-archivo": () => grabar("sol-archivo", Z, async (p, { marca }) => {
    p.on("response", (r) => { if (r.url().includes("/api/asistente/archivo")) marca(`archivo HTTP ${r.status()}`); });
    await p.goto(`${SITIO}/`, { waitUntil: "networkidle" });
    await pausa(p, 600);
    await abrirSol(p, { completa: true, marca });
    const [selector] = await Promise.all([p.waitForEvent("filechooser"), clic(p, p.getByRole("button", { name: "Adjuntar una foto o un PDF" }))]);
    await selector.setFiles(join(import.meta.dirname, "recursos", "aviso-demostrativo.png"));
    await pausa(p, 1200);
    marca("imagen adjunta");
    await preguntar(p, "¿Qué trámite es este y cuánto cuesta?", marca);
    await leerRespuesta(p, marca);
  }),

  // 5. Cobro indebido → denuncia → evaluación con el pago no oficial marcado (preview, porque puede crear una evaluación)
  "sol-cobro": () => grabar("sol-cobro", Z, async (p, { marca }) => {
    escucharMeta(p, "sol-cobro");
    await p.goto(`${PREVIEW}/`, { waitUntil: "networkidle" });
    await pausa(p, 600);
    await abrirSol(p, { completa: true, marca });
    await preguntar(p, "En Tránsito me pidieron 500 pesos extra para no multarme", marca);
    await leerRespuesta(p, marca, { pausaInicial: 1400 });
    // Sol pide el trámite para comparar el costo; al decírselo ofrece la encuesta con el pago marcado.
    if (!(await p.locator('a[href*="pago=si"]').count())) {
      await preguntar(p, "Fue en el permiso de carga y descarga", (m) => marca(`${m} 2`));
      await leerRespuesta(p, (m) => marca(`${m} 2`), { pausaInicial: 1000 });
    }
    const conPago = p.locator('a[href*="pago=si"]').last();
    if (await conPago.count()) {
      await clic(p, conPago);
      await p.waitForLoadState("networkidle");
      await pausa(p, 800);
      // Cerrar el asistente (de pantalla completa pasa a panel; se cierra hasta que desaparezca)
      for (let k = 0; k < 3 && (await p.getByRole("dialog", { name: /Sol/ }).isVisible().catch(() => false)); k++) {
        await p.keyboard.press("Escape");
        await pausa(p, 400);
      }
      await pausa(p, 300);
      const pago = p.locator("fieldset").filter({ has: p.locator("legend", { hasText: /pago no oficial/ }) }).first();
      await pago.evaluate((e) => e.scrollIntoView({ behavior: "smooth", block: "center" }));
      await pausa(p, 1200);
      const si = pago.getByRole("radio", { name: /^Sí/ }).first();
      logrado["sol-cobro"] = await si.isChecked().catch(() => false);
      marca(`pago Sí marcado: ${logrado["sol-cobro"]}`);
      const caja = await pago.boundingBox();
      if (caja) await p.mouse.move(caja.x + caja.width * 0.3, caja.y + caja.height * 0.75, { steps: 20 });
      await pausa(p, 2800);
      marca("encuesta con pago marcado");
    } else marca("sin enlace pago=si");
  }),

  // 6. Datos abiertos: tablero, filtro, descarga y vista del JSON
  datos: () => grabar("datos", {}, async (p, { marca }) => {
    await p.goto(`${SITIO}/resultados`, { waitUntil: "networkidle" });
    await pausa(p, 1500);
    marca("tablero");
    await clic(p, p.getByRole("link", { name: "Agua de Hermosillo" }).first());
    await p.waitForLoadState("networkidle");
    await pausa(p, 2000);
    marca("filtro Agua");
    await p.goto(`${SITIO}/resultados`, { waitUntil: "networkidle" });
    const csv = p.getByRole("link", { name: /Descargar CSV/ });
    await csv.scrollIntoViewIfNeeded();
    await pausa(p, 800);
    const [descarga] = await Promise.all([p.waitForEvent("download"), clic(p, csv)]);
    await descarga.saveAs(join(crudos, "datos-descargado.csv"));
    await pausa(p, 1200);
    marca("CSV descargado");
    await clic(p, p.getByRole("link", { name: "Consumir API JSON" }));
    await p.waitForLoadState("load");
    await pausa(p, 3000);
    marca("JSON");
  }),

  // 7. Coordinación general: tablero, prioridades, bitácora y vista del asistente
  coordinacion: () => grabar("coordinacion", { estado: sesion("coordinacion") }, async (p, { marca }) => {
    await p.goto(`${SITIO}/panel`, { waitUntil: "networkidle" });
    await pausa(p, 2000);
    marca("tablero");
    await p.mouse.wheel(0, 700);
    await pausa(p, 2200);
    marca("prioridades y dependencias");
    await p.goto(`${SITIO}/panel/bitacora`, { waitUntil: "networkidle" });
    await pausa(p, 2200);
    marca("bitácora");
    await p.goto(`${SITIO}/panel/asistente`, { waitUntil: "networkidle" });
    await pausa(p, 2500);
    marca("vista del asistente");
  }),

  // 8a. Responsable: modera un comentario y registra una mejora
  "responsable": () => grabar("responsable", { estado: sesion("responsable") }, async (p, { marca }) => {
    await p.goto(`${SITIO}/panel/comentarios`, { waitUntil: "networkidle" });
    await pausa(p, 1800);
    await clic(p, p.getByRole("button", { name: "Aprobar" }).first());
    await p.waitForLoadState("networkidle");
    await pausa(p, 1800);
    marca("comentario aprobado");
    await p.goto(`${SITIO}/panel/acciones/nueva`, { waitUntil: "networkidle" });
    await pausa(p, 800);
    const tram = p.getByRole("combobox", { name: /Trámite/ });
    const opciones = await tram.locator("option").allTextContents();
    const elegida = opciones.find((o) => /reconexi|contrato|toma/i.test(o)) || opciones[1];
    await clic(p, tram, { espera: 250 });
    await tram.selectOption({ label: elegida });
    const titulo = p.getByRole("textbox", { name: "Título" });
    await clic(p, titulo);
    await escribir(titulo, "Demostración: turnos visibles en ventanilla", 40);
    const que = p.getByRole("textbox", { name: "¿Qué se hará?" });
    await clic(p, que);
    await escribir(que, "Pantalla con el turno y el tiempo de espera estimado.", 30);
    await pausa(p, 500);
    await clic(p, p.getByRole("button", { name: "Guardar acción" }));
    await p.waitForLoadState("networkidle");
    await p.getByText("Demostración: turnos visibles en ventanilla").first().scrollIntoViewIfNeeded().catch(() => {});
    await pausa(p, 3000);
    marca("acción registrada: otra persona debe validarla");
  }),

  // 8b. Otra persona (coordinación) valida y publica; aparece en «Mejoras»
  validar: () => grabar("validar", { estado: sesion("coordinacion") }, async (p, { marca }) => {
    await p.goto(`${SITIO}/panel/acciones?dependencia=agua-de-hermosillo`, { waitUntil: "networkidle" });
    const tarjeta = p.locator("li, article, div").filter({ has: p.getByRole("heading", { name: "Demostración: turnos visibles en ventanilla" }) }).last();
    await tarjeta.scrollIntoViewIfNeeded();
    await pausa(p, 1500);
    await clic(p, tarjeta.getByRole("button", { name: "Validar" }));
    await p.waitForLoadState("networkidle");
    await pausa(p, 1500);
    marca("validada");
    const t2 = p.locator("li, article, div").filter({ has: p.getByRole("heading", { name: "Demostración: turnos visibles en ventanilla" }) }).last();
    await t2.scrollIntoViewIfNeeded();
    await clic(p, t2.getByRole("button", { name: "Publicar" }));
    await p.waitForLoadState("networkidle");
    await pausa(p, 1500);
    marca("publicada");
    await p.goto(`${SITIO}/acciones`, { waitUntil: "networkidle" });
    await p.getByText("Demostración: turnos visibles en ventanilla").first().scrollIntoViewIfNeeded();
    await pausa(p, 3000);
    marca("en Mejoras");
  }),
};

const pedidas = process.argv.slice(2);
const lista = pedidas.includes("todas") ? Object.keys(tomas) : pedidas;
// sol-ia se repite hasta que conteste la IA (no el respaldo); sol-cobro, hasta que Sol ofrezca la encuesta con el pago marcado.
const intentos = { "sol-ia": 5, "sol-cobro": 4 };
for (const n of lista) {
  if (!tomas[n]) { console.error(`✗ toma desconocida: ${n}`); continue; }
  for (let i = 1; i <= (intentos[n] || 1); i++) {
    delete meta[n];
    try { await tomas[n](); } catch (e) { console.error(`✗ ${n}: ${e.message.split("\n")[0]}`); }
    if (n === "sol-cobro" ? logrado[n] : n !== "sol-ia" || meta[n]?.some((m) => m.modo === "ia")) break;
    console.log(`   intento ${i}: modo ${meta[n]?.map((m) => m.modo).join(",") || "sin meta"}, se repite`);
  }
}
if (Object.keys(meta).length) {
  const previo = JSON.parse(await readFile(join(crudos, "meta-sol.json"), "utf8").catch(() => "{}"));
  await writeFile(join(crudos, "meta-sol.json"), JSON.stringify({ ...previo, ...meta }, null, 2));
  for (const [k, v] of Object.entries(meta)) console.log(`meta ${k}: ${v.map((m) => `${m.modo}/${m.confianza}/${m.ms}ms`).join(", ")}`);
}
