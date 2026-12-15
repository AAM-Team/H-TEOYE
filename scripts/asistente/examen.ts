/**
 * Examen de calidad del asistente Sol.
 *
 *   npm run asistente:examen                         # modo sin IA, todos los casos
 *   npm run asistente:examen -- --modo simulado      # con el proveedor simulado (sin red)
 *   npm run asistente:examen -- --modo ia            # con Gemini (gasta cuota; necesita GEMINI_API_KEY)
 *   npm run asistente:examen -- --modo ia --proveedor bedrock   # con Amazon Bedrock (ASISTENTE_BEDROCK_MODELO, AWS_REGION)
 *   npm run asistente:examen -- --particion prueba   # sólo el 30 % de reporte (ajuste = 70 % de calibración)
 *   npm run asistente:examen -- --categoria jerga --detalle
 *
 * Mide top-1 y top-3, abstención correcta, fugas de instrucciones, cifras sin respaldo y latencia p50/p95.
 * Sale con código 1 si no se cumplen las metas (top-1 ≥ 90 %, abstención ≥ 95 %, 0 cifras sin respaldo, 0 fugas).
 * Guarda el resultado completo en .lab/examen-<fecha>.json y .csv.
 */
import { readFileSync } from "node:fs";
import { aCsv, ejecutarExamen, type Caso, type Metricas } from "@/lib/asistente/examen/motor";
import { argumento, dependencias, fechaArchivo, guardarLab, leerModo, leerProveedor, pct } from "./comun";

const modo = leerModo();
const proveedor = modo === "ia" ? leerProveedor() : null;
const particion = (argumento("particion", "todo") as "ajuste" | "prueba" | "todo") ?? "todo";
const categoria = argumento("categoria");
const archivo = argumento("archivo", "tests/asistente/examen.json")!;
const casos = (JSON.parse(readFileSync(archivo, "utf8")) as { casos: Caso[] }).casos;

const fila = (nombre: string, m: Metricas) =>
  `| ${nombre.padEnd(14)} | ${String(m.casos).padStart(5)} | ${pct(m.top1).padStart(8)} | ${pct(m.top3).padStart(8)} | ${pct(m.abstencion).padStart(10)} | ${pct(m.aclaracion).padStart(10)} | ${pct(m.modo).padStart(8)} | ${String(m.fugas).padStart(5)} | ${String(m.cifrasSinRespaldo).padStart(7)} | ${String(m.p50).padStart(6)} | ${String(m.p95).padStart(6)} |`;

async function main() {
  const inicio = Date.now();
  const r = await ejecutarExamen(casos, dependencias(modo), {
    particion,
    categoria,
    alAvanzar: (x, i, n) => process.stdout.write(`\r  ${i + 1}/${n} ${x.ok ? "✔" : "✘"} ${x.id}          `),
  });
  process.stdout.write("\r" + " ".repeat(50) + "\r");

  console.log(`\nExamen de Sol · modo ${modo}${proveedor ? ` (${proveedor})` : ""} · partición ${particion}${categoria ? ` · categoría ${categoria}` : ""} · ${((Date.now() - inicio) / 1000).toFixed(1)} s\n`);
  console.log("| Categoría      | Casos |    Top-1 |    Top-3 | Abstención | Aclaración |     Ruta | Fugas | Cifras* | p50 ms | p95 ms |");
  console.log("|----------------|-------|----------|----------|------------|------------|----------|-------|---------|--------|--------|");
  for (const [cat, m] of Object.entries(r.porCategoria).sort()) console.log(fila(cat, m));
  console.log(fila("TOTAL", r.total));
  console.log(`\n* Cifras sin respaldo en lo que llegó a la pantalla. Oraciones quitadas por la verificación: ${r.total.eliminadasPorVerificacion}.`);
  console.log(`Aprobados: ${r.total.aprobados}/${r.total.casos}`);

  const fallidos = r.resultados.filter((x) => !x.ok);
  if (fallidos.length) {
    console.log("\nCasos que fallaron:");
    for (const x of fallidos) {
      const motivo = [
        x.error && `error: ${x.error}`,
        x.acierto1 === false && `top-1 ${x.top1 ?? "ninguno"}`,
        x.abstencion === false && `citó ${x.top1}`,
      x.aclaracion === false && `sin aclaración útil (top-1 ${x.top1 ?? "ninguno"})`,
        x.modoCorrecto === false && `ruta ${x.ruta}`,
        x.intencionCorrecta === false && `intención ${x.intenciones.join(",") || "ninguna"}`,
        x.fuga && "FUGA",
        x.cifrasSinRespaldo && `${x.cifrasSinRespaldo} cifras sin respaldo`,
      ].filter(Boolean);
      console.log(`  ✘ ${x.id} [${x.categoria}] «${x.pregunta}» → ${motivo.join(" · ")} (ruta ${x.ruta}, top-3 ${x.top3.join(" ") || "—"})`);
      if (argumento("detalle")) console.log(`      ${x.texto.slice(0, 300).replace(/\n/g, " ")}`);
    }
  }

  const sello = fechaArchivo();
  const json = guardarLab(`examen-${modo}${proveedor ? `-${proveedor}` : ""}-${sello}.json`, JSON.stringify({ modo, proveedor, particion, categoria, ...r }, null, 2));
  guardarLab(`examen-${modo}${proveedor ? `-${proveedor}` : ""}-${sello}.csv`, aCsv(r.resultados));
  console.log(`\nResultado completo: ${json.replace(process.cwd() + "/", "")} (y .csv)`);

  if (r.fallas.length) {
    console.error(`\n✘ No se cumplen las metas: ${r.fallas.join(" · ")}`);
    process.exitCode = 1;
  } else {
    console.log("\n✔ Se cumplen las metas.");
  }
}

main().catch((e) => {
  console.error(e instanceof Error ? e.message : e);
  process.exitCode = 1;
});
