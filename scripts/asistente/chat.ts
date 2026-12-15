/**
 * Conversación con Sol en la terminal, con el mismo diagnóstico que el laboratorio.
 *
 *   npm run asistente:chat                       # sin IA
 *   npm run asistente:chat -- --modo ia          # con Gemini
 *   npm run asistente:chat -- --modo simulado --falla 429
 *
 * Comandos: /nuevo (borra el historial), /json (muestra el diagnóstico completo), /salir.
 * Guarda cada consulta (pregunta ya tachada + diagnóstico) en .lab/chat.jsonl.
 */
import { createInterface } from "node:readline/promises";
import type { Diagnostico, Evento } from "@/lib/asistente/eventos";
import type { FallaSimulada } from "@/lib/asistente/llm/mock";
import { responder } from "@/lib/asistente/responder";
import { argumento, dependencias, guardarLab, leerModo } from "./comun";

const gris = (s: string) => `\x1b[2m${s}\x1b[0m`;
const negritas = (s: string) => s.replace(/\*\*([^*]+)\*\*/g, "\x1b[1m$1\x1b[0m");

export function resumenDiagnostico(d: Diagnostico) {
  const c = d.confianza;
  return [
    `ruta ${d.ruta} · confianza ${c.nivel} (BM25 ${c.puntaje.toFixed(1)}, margen ${c.margen?.toFixed(2) ?? "∞"}, cobertura ${(c.cobertura * 100).toFixed(0)} %)`,
    `proveedor ${d.proveedor}${d.modelo ? ` · modelo ${d.modelo}` : ""}${d.falla ? ` · ${d.falla}` : ""}`,
    `etapas: búsqueda ${d.etapas.busquedaMs ?? "—"} ms · primer token ${d.etapas.primerTokenMs ?? "—"} ms · total ${d.etapas.totalMs} ms · tokens ≈ ${d.tokens.entrada} + ${d.tokens.salida}`,
    `candidatos: ${d.candidatos.map((x) => `${x.clave} (bm25 ${x.bm25?.toFixed(1) ?? "—"}, sem ${x.semantico?.toFixed(2) ?? "—"})`).join(" · ") || "—"}`,
    `cifras: ${d.cifras.verificadas.length} verificadas${d.cifras.eliminadas.length ? ` · ${d.cifras.eliminadas.length} oraciones quitadas: ${d.cifras.eliminadas.map((e) => e.motivo).join(" | ")}` : ""}`,
  ].join("\n");
}

async function main() {
  const modo = leerModo();
  const deps = dependencias(modo, { falla: argumento("falla") as FallaSimulada | undefined, contextoVacio: Boolean(argumento("contexto-vacio")) });
  const rl = createInterface({ input: process.stdin, output: process.stdout });
  const historial: { rol: "usuario" | "asistente"; texto: string }[] = [];
  let ultimo: Diagnostico | null = null;
  console.log(`Sol en la terminal · modo ${modo}. Escribe tu pregunta (/nuevo, /json, /salir).`);
  while (true) {
    const linea = (await rl.question("\n> ")).trim();
    if (!linea) continue;
    if (linea === "/salir") break;
    if (linea === "/nuevo") {
      historial.length = 0;
      console.log(gris("Historial borrado."));
      continue;
    }
    if (linea === "/json") {
      console.log(JSON.stringify(ultimo, null, 2));
      continue;
    }
    historial.push({ rol: "usuario", texto: linea });
    let texto = "";
    for await (const e of responder({ mensajes: historial }, deps) as AsyncGenerator<Evento>) {
      if (e.t === "texto") {
        process.stdout.write(negritas(e.v));
        texto += e.v;
      } else if (e.t === "fuente") console.log(gris(`\n  ↳ Fuente: ${e.fuente.nombre} · ${e.fuente.enlaceOficial} · consultado el ${e.fuente.consultado}`));
      else if (e.t === "faltante") console.log(gris(`  ↳ Falta ${e.etiqueta} (${e.clave})`));
      else if (e.t === "diagnostico") ultimo = e;
    }
    historial.push({ rol: "asistente", texto });
    if (ultimo) {
      console.log("\n" + gris(resumenDiagnostico(ultimo)));
      guardarLab("chat.jsonl", JSON.stringify({ fecha: new Date().toISOString(), modo, ...ultimo }) + "\n", { agregar: true });
    }
  }
  rl.close();
}

main().catch((e) => {
  console.error(e instanceof Error ? e.message : e);
  process.exitCode = 1;
});
