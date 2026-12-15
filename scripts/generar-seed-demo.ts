/**
 * Escribe seed.sql (datos DEMOSTRATIVOS para AWS Amplify) a partir del catálogo y del generador determinista de
 * prisma/demo/generador.ts. Sólo se carga en `preview` con `aws amplifygen3 backend seed --env preview`;
 * ver docs/DESPLIEGUE-AMPLIFY.md.
 *
 *   npm run db:seed-sql                 # escribe seed.sql
 *   npm run db:seed-sql -- --revisar    # sólo comprueba que seed.sql esté al día (código de salida 1 si no)
 */
import { readFileSync, writeFileSync } from "node:fs";
import { leerCatalogo } from "../prisma/catalogo/importar";
import { construirSeedSql } from "../prisma/demo/seed-sql";

const { plan } = leerCatalogo();
const sql = construirSeedSql({
  tramites: plan.tramites.map((t) => ({ clave: t.clave, dependenciaSlug: t.dependenciaSlug, modalidad: t.modalidad, orden: t.orden })),
  dependencias: plan.dependencias.map((d) => ({ slug: d.slug })),
});
if (process.argv.includes("--revisar")) {
  const actual = (() => {
    try {
      return readFileSync("seed.sql", "utf8");
    } catch {
      return null;
    }
  })();
  if (actual !== sql) {
    console.error("✘ seed.sql no está al día: ejecuta npm run db:seed-sql");
    process.exit(1);
  }
  console.log("✔ seed.sql está al día");
} else {
  writeFileSync("seed.sql", sql);
  console.log(`✔ seed.sql escrito (${(sql.length / 1024).toFixed(0)} KB, ${plan.tramites.length} trámites)`);
}
