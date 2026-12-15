/**
 * Vuelve a comprobar el corpus legal (data/corpus-legal.json): que cada enlace responda, sea un PDF y conserve su
 * huella (sha256, primeros 16 caracteres). También lista las normas que citan las fichas del portal y que no tienen
 * documento en el corpus, para saber qué falta buscar.
 *
 * Uso:  npm run verificar:corpus-legal          (sale con 1 si algún enlace falla)
 *       npm run verificar:corpus-legal -- --sin-red   (sólo la lista de normas sin documento)
 */
import { createHash } from "node:crypto";
import { readFileSync } from "node:fs";

const corpus = JSON.parse(readFileSync("data/corpus-legal.json", "utf8"));
const { tramites } = JSON.parse(readFileSync("src/lib/asistente/tramites-hermosillo.json", "utf8"));
const normalizar = (t) => t.normalize("NFD").replace(/[\u0300-\u036f]/g, "").toUpperCase().replace(/\s+/g, " ");
const sinRed = process.argv.includes("--sin-red");

let fallas = 0;
if (!sinRed) {
  for (const d of corpus.documentos) {
    try {
      const r = await fetch(d.url, { headers: { "user-agent": "Mozilla/5.0 (H-TEOYE verificacion de fuentes oficiales)" }, signal: AbortSignal.timeout(60_000) });
      const bytes = new Uint8Array(await r.arrayBuffer());
      const pdf = new TextDecoder().decode(bytes.slice(0, 5)) === "%PDF-";
      const huella = createHash("sha256").update(bytes).digest("hex").slice(0, 16);
      const ok = r.ok && pdf;
      if (!ok) fallas++;
      console.log(`${ok ? "✔" : "✘"} ${d.id}: HTTP ${r.status}${pdf ? "" : " · no es PDF"}${huella !== d.sha256 ? ` · cambió (huella ${huella}; actualiza 'sha256', 'paginas' y 'verificado')` : ""}`);
    } catch (e) {
      fallas++;
      console.log(`✘ ${d.id}: ${e.message}`);
    }
  }
}

// Normas citadas en los fundamentos sin documento en el corpus.
const patrones = corpus.documentos.map((d) => new RegExp(d.patron));
const sinDocumento = new Map();
for (const t of tramites) {
  const texto = normalizar(`${t.fundamento ?? ""} ${t.fundamentoCobro ?? ""}`);
  for (const m of texto.matchAll(/\b(REGLAMENTO|LEY|BANDO|CODIGO)\b[^,.;:]{8,110}/g)) {
    const cita = m[0].replace(/\s+(ARTICULOS?|ART\.?|FRACCION(ES)?|EN SU|Y DEMAS|EN LOS|EN EL)\b.*$/, "").trim();
    if (patrones.some((p) => p.test(cita))) continue;
    sinDocumento.set(cita, (sinDocumento.get(cita) ?? 0) + 1);
  }
}
const conDocumento = tramites.filter((t) => patrones.some((p) => p.test(normalizar(`${t.fundamento ?? ""} ${t.fundamentoCobro ?? ""}`)))).length;
console.log(`\nTrámites con al menos un documento oficial en el corpus: ${conDocumento} de ${tramites.length}.`);
console.log(`Normas citadas sin documento (las 25 más citadas):`);
for (const [cita, n] of [...sinDocumento.entries()].sort((a, b) => b[1] - a[1]).slice(0, 25)) console.log(`  ${String(n).padStart(3)} · ${cita}`);
process.exit(fallas ? 1 : 0);
