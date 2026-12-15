/**
 * Importa el catálogo completo (src/lib/asistente/tramites-hermosillo.json) a la base de datos y
 * verifica el resultado.
 * Uso: npm run db:catalogo
 *
 * No toca evaluaciones. Puede ejecutarse cuantas veces se quiera (idempotente).
 */
import "dotenv/config";
import { PrismaClient } from "@prisma/client";
import { PrismaPg } from "@prisma/adapter-pg";
import { importarCatalogo, leerCatalogo } from "./catalogo/importar";
import { imprimirComprobaciones, verificarCatalogo } from "./catalogo/verificar";

const prisma = new PrismaClient({ adapter: new PrismaPg({ connectionString: process.env.DATABASE_URL! }) });

async function evaluacionesPorTramite() {
  const g = await prisma.evaluacion.groupBy({ by: ["tramiteId"], _count: { _all: true } });
  return new Map(g.map((x) => [x.tramiteId, x._count._all]));
}

async function main() {
  const { plan, extraido } = leerCatalogo();
  const totalAntes = await prisma.evaluacion.count();
  const porTramiteAntes = await evaluacionesPorTramite();

  const r = await importarCatalogo(prisma, plan);

  const totalDespues = await prisma.evaluacion.count();
  const porTramiteDespues = await evaluacionesPorTramite();

  console.log(`\nImportación del catálogo de trámites (extraído el ${extraido})\n`);
  const cambios = r.filas.filter((f) => f.accion !== "sin cambios");
  for (const f of cambios.slice(0, 40)) console.log(`  ${f.accion.padEnd(11)} ${f.clave}  ${f.dependencia}  ${f.nombre.slice(0, 60)}`);
  if (cambios.length > 40) console.log(`  … y ${cambios.length - 40} cambios más`);
  if (r.dependenciasCreadas.length) console.log(`\nDependencias creadas: ${r.dependenciasCreadas.join(", ")}`);
  if (r.dependenciasActualizadas.length) console.log(`Dependencias actualizadas: ${r.dependenciasActualizadas.join(", ")}`);
  if (r.aliasCreados.length) console.log(`Alias creados (${r.aliasCreados.length}): ${r.aliasCreados.slice(0, 6).join(" · ")}${r.aliasCreados.length > 6 ? " …" : ""}`);
  if (r.desactivados.length) {
    console.log("\nDesactivados (ya no están en el catálogo; se conservan con sus evaluaciones):");
    for (const d of r.desactivados) console.log(`  - ${d.dependencia}: ${d.clave ?? "sin clave"} ${d.nombre}`);
  }
  for (const a of r.avisos) console.log(`⚠ ${a}`);

  const supuestas = plan.tramites.filter((t) => t.modalidadSupuesta);
  const t = r.totales;
  console.log(
    `\nResumen: ${t.creado} creados · ${t.asignado} asignados a su clave HMO · ${t.actualizado} actualizados · ` +
      `${t["sin cambios"]} sin cambios · ${t.desactivados} desactivados · ${supuestas.length} con modalidad supuesta (presencial)`,
  );

  console.log("\nVerificaciones:");
  let ok = imprimirComprobaciones(await verificarCatalogo(prisma, plan));
  const vinculosAlterados = [...porTramiteAntes].filter(([id, n]) => porTramiteDespues.get(id) !== n);
  const intactas = totalAntes === totalDespues && vinculosAlterados.length === 0;
  console.log(`  ${intactas ? "✔" : "✘"} Evaluaciones intactas: ${totalAntes} antes → ${totalDespues} después (${porTramiteAntes.size} trámites comparados)`);
  ok &&= intactas;

  if (!ok) {
    console.error("\n✘ La importación terminó con observaciones.");
    process.exitCode = 1;
  } else {
    console.log("\n✔ Catálogo importado correctamente.");
  }
}

main()
  .catch((e) => {
    console.error(e instanceof Error ? e.message : e);
    process.exitCode = 1;
  })
  .finally(() => prisma.$disconnect());
