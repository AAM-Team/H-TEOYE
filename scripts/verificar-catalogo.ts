/**
 * Comprueba que los trámites del catálogo oficial se pueden evaluar de punta a punta.
 *
 * Uso:
 *   npm run verificar:catalogo                          # base de datos (cobertura, claves, alias, QR)
 *   npm run verificar:catalogo -- --sitio http://localhost:3000   # además, las rutas del sitio en marcha
 *
 * Sale con código 1 si alguna comprobación falla (lo usa la CI).
 */
import "dotenv/config";
import { PrismaClient } from "@prisma/client";
import { PrismaPg } from "@prisma/adapter-pg";
import { leerCatalogo } from "../prisma/catalogo/importar";
import { imprimirComprobaciones, verificarCatalogo } from "../prisma/catalogo/verificar";

const indice = process.argv.indexOf("--sitio");
const sitio = indice > -1 ? process.argv[indice + 1]?.replace(/\/+$/, "") : undefined;
if (indice > -1 && !sitio) {
  console.error("Uso: npm run verificar:catalogo -- --sitio http://localhost:3000");
  process.exit(2);
}

const prisma = new PrismaClient({ adapter: new PrismaPg({ connectionString: process.env.DATABASE_URL! }) });

async function main() {
  const { plan, extraido } = leerCatalogo();
  console.log(`\nVerificación del catálogo (${plan.tramites.length} trámites, extraído el ${extraido})\n`);
  for (const a of plan.avisos) console.log(`  ⚠ ${a}`);
  const ok = imprimirComprobaciones(await verificarCatalogo(prisma, plan, { sitio }));
  console.log(ok ? "\n✔ Todo en orden." : "\n✘ Hay comprobaciones que fallaron.");
  if (!ok) process.exitCode = 1;
}

main()
  .catch((e) => {
    console.error(e instanceof Error ? e.message : e);
    process.exitCode = 1;
  })
  .finally(() => prisma.$disconnect());
