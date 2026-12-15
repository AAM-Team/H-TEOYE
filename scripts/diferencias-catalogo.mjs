/**
 * Compara dos versiones del catálogo extraído (src/lib/asistente/tramites-hermosillo.json) y escribe un resumen en
 * Markdown: trámites nuevos, que desaparecieron y que cambiaron (con los campos que cambiaron).
 *
 * Uso:  node scripts/diferencias-catalogo.mjs <anterior.json> <actual.json> [--resumen archivo.md] [--minimo 0.9]
 *
 * - Ignora la fecha de extracción («_extraido»): si sólo cambió eso, no hay cambios.
 * - Falla (código 2) si el catálogo nuevo tiene menos del --minimo (90 % por omisión) de los trámites anteriores:
 *   casi seguro el portal respondió a medias y no conviene proponer que «desaparecieron» decenas de trámites.
 * - En GitHub Actions escribe «cambios=true|false» en $GITHUB_OUTPUT.
 */
import { appendFileSync, readFileSync, writeFileSync } from "node:fs";

const leer = (ruta) => JSON.parse(readFileSync(ruta, "utf8")).tramites ?? [];

/** Diferencias entre dos listas de trámites (por clave). Exportada para las pruebas. */
export function diferencias(anteriores, actuales) {
  const antes = new Map(anteriores.map((t) => [t.clave, t]));
  const ahora = new Map(actuales.map((t) => [t.clave, t]));
  const nuevos = actuales.filter((t) => !antes.has(t.clave));
  const desaparecidos = anteriores.filter((t) => !ahora.has(t.clave));
  const cambiados = [];
  for (const t of actuales) {
    const previo = antes.get(t.clave);
    if (!previo) continue;
    const campos = [...new Set([...Object.keys(previo), ...Object.keys(t)])].filter((c) => JSON.stringify(previo[c] ?? null) !== JSON.stringify(t[c] ?? null));
    if (campos.length) cambiados.push({ clave: t.clave, nombre: t.nombre, campos });
  }
  return { nuevos, desaparecidos, cambiados };
}

export function resumenMarkdown(d, totalAntes, totalAhora) {
  const lineas = [`Trámites: ${totalAntes} → ${totalAhora}.`, ""];
  const lista = (titulo, elementos, f) => {
    if (!elementos.length) return;
    lineas.push(`### ${titulo} (${elementos.length})`, "", ...elementos.slice(0, 100).map(f));
    if (elementos.length > 100) lineas.push(`- … y ${elementos.length - 100} más`);
    lineas.push("");
  };
  lista("Nuevos", d.nuevos, (t) => `- \`${t.clave}\` ${t.nombre}`);
  lista("Ya no aparecen en el portal", d.desaparecidos, (t) => `- \`${t.clave}\` ${t.nombre}`);
  lista("Cambiaron", d.cambiados, (t) => `- \`${t.clave}\` ${t.nombre}: ${t.campos.join(", ")}`);
  if (!d.nuevos.length && !d.desaparecidos.length && !d.cambiados.length) lineas.push("Sin cambios.");
  return lineas.join("\n");
}

const principal = import.meta.url === `file://${process.argv[1]}`;
if (principal) {
  const args = process.argv.slice(2);
  const opcion = (nombre, porOmision) => {
    const i = args.indexOf(nombre);
    return i >= 0 ? args[i + 1] : porOmision;
  };
  const [rutaAnterior, rutaActual] = args.filter((a, i) => !a.startsWith("--") && !args[i - 1]?.startsWith("--"));
  if (!rutaAnterior || !rutaActual) {
    console.error("Uso: node scripts/diferencias-catalogo.mjs <anterior.json> <actual.json> [--resumen archivo.md] [--minimo 0.9]");
    process.exit(1);
  }
  const minimo = Number(opcion("--minimo", "0.9"));
  const rutaResumen = opcion("--resumen", null);
  const anteriores = leer(rutaAnterior);
  const actuales = leer(rutaActual);
  if (anteriores.length && actuales.length < anteriores.length * minimo) {
    console.error(`El catálogo nuevo tiene ${actuales.length} trámites y el anterior ${anteriores.length} (mínimo ${Math.round(minimo * 100)} %). Probablemente la extracción quedó incompleta; no se propone el cambio.`);
    process.exit(2);
  }
  const d = diferencias(anteriores, actuales);
  const hay = d.nuevos.length + d.desaparecidos.length + d.cambiados.length > 0;
  const resumen = resumenMarkdown(d, anteriores.length, actuales.length);
  console.log(resumen);
  if (rutaResumen) writeFileSync(rutaResumen, resumen + "\n");
  if (process.env.GITHUB_OUTPUT) appendFileSync(process.env.GITHUB_OUTPUT, `cambios=${hay}\n`);
}
