/**
 * Genera la carpeta `migrations/` que aplica AWS Amplify (Gen 3) a partir de las migraciones de Prisma.
 * Prisma sigue siendo la fuente del esquema (`prisma/migrations/<fecha>_<nombre>/migration.sql`); Amplify pide un
 * archivo por migración con el nombre `<14 dígitos>_<nombre>.sql`.
 *
 *   npm run db:amplify            # escribe migrations/
 *   npm run db:amplify -- --revisar   # sólo comprueba que estén al día (lo usa la prueba)
 *
 * Se quita `CREATE SCHEMA IF NOT EXISTS "public"` (el esquema ya existe y Amplify no deja crear esquemas propios).
 * Nunca edites un archivo de migrations/ ya desplegado: crea una migración nueva de Prisma y vuelve a generar.
 */
import { existsSync, mkdirSync, readdirSync, readFileSync, writeFileSync } from "node:fs";
import { join } from "node:path";

const ORIGEN = "prisma/migrations";
const DESTINO = "migrations";

export function migracionesEsperadas(raiz = process.cwd()) {
  return readdirSync(join(raiz, ORIGEN), { withFileTypes: true })
    .filter((d) => d.isDirectory() && /^\d{14}_[a-z0-9_]+$/.test(d.name))
    .sort((a, b) => a.name.localeCompare(b.name))
    .map((d) => {
      const sql = readFileSync(join(raiz, ORIGEN, d.name, "migration.sql"), "utf8")
        .replace(/^CREATE SCHEMA IF NOT EXISTS "public";\s*\n/m, "")
        .trimEnd();
      return { archivo: `${d.name}.sql`, sql: `-- Generado desde prisma/migrations/${d.name} con npm run db:amplify. No lo edites a mano.\n${sql}\n` };
    });
}

if (import.meta.url === `file://${process.argv[1]}`) {
  const revisar = process.argv.includes("--revisar");
  const esperadas = migracionesEsperadas();
  let distintas = 0;
  if (!revisar) mkdirSync(DESTINO, { recursive: true });
  for (const m of esperadas) {
    const ruta = join(DESTINO, m.archivo);
    const actual = existsSync(ruta) ? readFileSync(ruta, "utf8") : null;
    if (actual === m.sql) continue;
    distintas++;
    if (revisar) console.error(`✘ ${ruta} ${actual === null ? "falta" : "no coincide con Prisma"}`);
    else writeFileSync(ruta, m.sql);
  }
  const sobrantes = existsSync(DESTINO) ? readdirSync(DESTINO).filter((f) => f.endsWith(".sql") && !esperadas.some((m) => m.archivo === f)) : [];
  for (const f of sobrantes) console.error(`✘ migrations/${f} no tiene migración de Prisma`);
  if (revisar) process.exit(distintas || sobrantes.length ? 1 : 0);
  console.log(`✔ migrations/: ${esperadas.length} archivos (${distintas} escritos).`);
}
