/**
 * Importador idempotente del catálogo completo de trámites.
 *
 * Fuente única: src/lib/asistente/tramites-hermosillo.json (generado por `npm run asistente:extraer`),
 * más src/lib/catalogo/dependencias.ts (slugs y nombres legibles) y src/lib/catalogo/equivalencias.json
 * (clave anterior de los 25 trámites originales → clave HMO).
 *
 * Garantías:
 * - Nunca borra trámites, dependencias ni evaluaciones. Conserva el id interno de cada trámite, así
 *   que sus evaluaciones y acciones de mejora siguen vinculadas.
 * - Empareja por clave HMO; un trámite original se reconoce por su clave anterior y se le asigna la
 *   clave HMO, dejando la anterior como alias (los QR impresos siguen funcionando).
 * - Sólo escribe cuando algo cambió: ejecutarlo dos veces seguidas no produce cambios.
 * - Un trámite que deja de aparecer en el catálogo se desactiva (activo = false), no se borra.
 * - Todo ocurre en una transacción: o se aplica el catálogo completo, o nada.
 * - Registra en la bitácora cada importación que cambia algo.
 */
import { readFileSync } from "node:fs";
import { join } from "node:path";
import type { Modalidad, PrismaClient } from "@prisma/client";
import { planearCatalogo, type Equivalencia, type Plan } from "../../src/lib/catalogo/plan";
import type { TramitePortal } from "../../src/lib/catalogo/reglas";

const RAIZ = join(__dirname, "..", "..");
export const RUTA_CATALOGO = join(RAIZ, "src", "lib", "asistente", "tramites-hermosillo.json");
export const RUTA_EQUIVALENCIAS = join(RAIZ, "src", "lib", "catalogo", "equivalencias.json");

/** Los trámites desactivados se mueven a posiciones altas para liberar las del catálogo vigente. */
const ORDEN_ARCHIVO = 10_000;
const ORDEN_TEMPORAL = 100_000;

export function leerCatalogo(): { tramites: TramitePortal[]; extraido: string; plan: Plan } {
  const base = JSON.parse(readFileSync(RUTA_CATALOGO, "utf8")) as { _extraido: string; tramites: TramitePortal[] };
  const equivalencias = (JSON.parse(readFileSync(RUTA_EQUIVALENCIAS, "utf8")) as { tramites: Equivalencia[] }).tramites;
  return { tramites: base.tramites, extraido: base._extraido, plan: planearCatalogo(base.tramites, equivalencias) };
}

export type Accion = "creado" | "asignado" | "actualizado" | "sin cambios";

export type ResultadoImportacion = {
  filas: { dependencia: string; orden: number; clave: string; nombre: string; modalidad: Modalidad; accion: Accion; tramiteId: string }[];
  desactivados: { dependencia: string; tramiteId: string; clave: string | null; nombre: string }[];
  dependenciasCreadas: string[];
  dependenciasActualizadas: string[];
  aliasCreados: string[];
  avisos: string[];
  totales: Record<Accion, number> & { desactivados: number };
};

export async function importarCatalogo(prisma: PrismaClient, plan: Plan = leerCatalogo().plan): Promise<ResultadoImportacion> {
  return prisma.$transaction(
    async (tx) => {
      const r: ResultadoImportacion = {
        filas: [],
        desactivados: [],
        dependenciasCreadas: [],
        dependenciasActualizadas: [],
        aliasCreados: [],
        avisos: [...plan.avisos],
        totales: { creado: 0, asignado: 0, actualizado: 0, "sin cambios": 0, desactivados: 0 },
      };

      /* ---------- 1. Dependencias ---------- */
      const depsExistentes = await tx.dependencia.findMany({ include: { alias: true } });
      const depPorSlug = new Map(depsExistentes.map((d) => [d.slug, d]));
      const depPorAlias = new Map(depsExistentes.flatMap((d) => d.alias.map((a) => [a.slug, d] as const)));
      const idDependencia = new Map<string, string>();
      for (const d of plan.dependencias) {
        const existente = depPorSlug.get(d.slug) ?? depPorAlias.get(d.slug);
        let id: string;
        if (!existente) {
          id = (await tx.dependencia.create({
            data: { slug: d.slug, nombre: d.nombre, nombreCorto: d.nombreCorto, descripcion: d.descripcion, orden: d.orden },
            select: { id: true },
          })).id;
          r.dependenciasCreadas.push(d.slug);
        } else {
          id = existente.id;
          const cambios = {
            ...(existente.slug !== d.slug && { slug: d.slug }),
            ...(existente.nombre !== d.nombre && { nombre: d.nombre }),
            ...(existente.nombreCorto !== d.nombreCorto && { nombreCorto: d.nombreCorto }),
            ...(existente.descripcion !== d.descripcion && { descripcion: d.descripcion }),
            ...(existente.orden !== d.orden && { orden: d.orden }),
            ...(!existente.activa && { activa: true }),
          };
          if (Object.keys(cambios).length) {
            await tx.dependencia.update({ where: { id }, data: cambios });
            r.dependenciasActualizadas.push(d.slug);
            // Si cambió el slug, el anterior queda como alias para no romper enlaces.
            if (cambios.slug) d.alias.push(existente.slug);
          }
        }
        idDependencia.set(d.slug, id);
        for (const slug of d.alias) {
          const duenio = depPorAlias.get(slug);
          if (duenio && duenio.id !== id) throw new Error(`El alias de dependencia «${slug}» ya pertenece a otra dependencia`);
          if (!duenio) {
            await tx.aliasDependencia.create({ data: { slug, dependenciaId: id } });
            r.aliasCreados.push(`/dependencias/${slug} → ${d.slug}`);
          }
        }
      }

      /* ---------- 2. Emparejar trámites ---------- */
      const existentes = await tx.tramite.findMany({ include: { alias: true } });
      const porClave = new Map(existentes.filter((t) => t.clave).map((t) => [t.clave!, t]));
      const porAlias = new Map(existentes.flatMap((t) => t.alias.map((a) => [a.clave, t] as const)));
      const usados = new Set<string>();
      const emparejados = plan.tramites.map((p) => {
        const existente =
          porClave.get(p.clave) ??
          porAlias.get(p.clave) ??
          (p.anterior ? (porClave.get(p.anterior) ?? porAlias.get(p.anterior)) : undefined);
        if (existente) {
          if (usados.has(existente.id)) throw new Error(`Dos entradas del catálogo apuntan al mismo trámite (${p.clave})`);
          usados.add(existente.id);
        }
        return { p, existente, dependenciaId: idDependencia.get(p.dependenciaSlug)! };
      });
      // Un alias no puede coincidir con la clave vigente de otro trámite.
      const clavesVigentes = new Set(plan.tramites.map((p) => p.clave));
      for (const a of porAlias.keys()) if (clavesVigentes.has(a) && porClave.has(a)) throw new Error(`La clave ${a} es a la vez alias y clave vigente`);

      /* ---------- 3. Posiciones finales y liberación de las que cambian ---------- */
      const sobrantes = existentes.filter((t) => !usados.has(t.id));
      const maxArchivo = new Map<string, number>();
      for (const t of existentes) if (t.orden >= ORDEN_ARCHIVO && t.orden < ORDEN_TEMPORAL) maxArchivo.set(t.dependenciaId, Math.max(maxArchivo.get(t.dependenciaId) ?? ORDEN_ARCHIVO - 1, t.orden));
      const destinoSobrante = new Map<string, number>();
      for (const t of sobrantes) {
        if (!t.activo && t.orden >= ORDEN_ARCHIVO && t.orden < ORDEN_TEMPORAL) continue; // ya archivado
        const siguiente = (maxArchivo.get(t.dependenciaId) ?? ORDEN_ARCHIVO - 1) + 1;
        maxArchivo.set(t.dependenciaId, siguiente);
        destinoSobrante.set(t.id, siguiente);
      }
      const aMover = [
        ...emparejados.filter((e) => e.existente && (e.existente.orden !== e.p.orden || e.existente.dependenciaId !== e.dependenciaId)).map((e) => e.existente!.id),
        ...destinoSobrante.keys(),
      ];
      if (aMover.length) await tx.tramite.updateMany({ where: { id: { in: aMover } }, data: { orden: { increment: ORDEN_TEMPORAL } } });

      /* ---------- 4. Aplicar ---------- */
      for (const { p, existente, dependenciaId } of emparejados) {
        let accion: Accion;
        let tramiteId: string;
        if (!existente) {
          tramiteId = (await tx.tramite.create({
            data: { clave: p.clave, nombre: p.nombre, modalidad: p.modalidad, orden: p.orden, dependenciaId },
            select: { id: true },
          })).id;
          accion = "creado";
        } else {
          tramiteId = existente.id;
          const cambios = {
            ...(existente.clave !== p.clave && { clave: p.clave }),
            ...(existente.nombre !== p.nombre && { nombre: p.nombre }),
            ...(existente.modalidad !== p.modalidad && { modalidad: p.modalidad }),
            ...(existente.dependenciaId !== dependenciaId && { dependenciaId }),
            ...((existente.orden !== p.orden || existente.dependenciaId !== dependenciaId) && { orden: p.orden }),
            ...(existente.porDefinir && { porDefinir: false, descripcion: null }),
            ...(!existente.activo && { activo: true }),
          };
          if (cambios.dependenciaId) {
            r.avisos.push(`${p.clave} cambió de dependencia: sus evaluaciones anteriores se quedan en la dependencia original`);
          }
          if (Object.keys(cambios).length === 0) accion = "sin cambios";
          else {
            await tx.tramite.update({ where: { id: existente.id }, data: cambios });
            accion = existente.clave === p.anterior ? "asignado" : "actualizado";
          }
          // La clave que tenía antes (si era otra) queda como alias.
          if (existente.clave && existente.clave !== p.clave && !porAlias.has(existente.clave)) {
            await tx.aliasTramite.create({ data: { clave: existente.clave, tramiteId } });
            porAlias.set(existente.clave, existente);
            r.aliasCreados.push(`${existente.clave} → ${p.clave}`);
          }
        }
        if (p.anterior && !porAlias.has(p.anterior)) {
          await tx.aliasTramite.create({ data: { clave: p.anterior, tramiteId } });
          r.aliasCreados.push(`${p.anterior} → ${p.clave}`);
        }
        r.totales[accion]++;
        r.filas.push({ dependencia: p.dependenciaSlug, orden: p.orden, clave: p.clave, nombre: p.nombre, modalidad: p.modalidad, accion, tramiteId });
      }

      /* ---------- 5. Trámites fuera del catálogo: se desactivan, nunca se borran ---------- */
      const slugPorId = new Map([...idDependencia].map(([slug, id]) => [id, slug]));
      for (const t of sobrantes) {
        const destino = destinoSobrante.get(t.id);
        if (destino === undefined) continue;
        await tx.tramite.update({ where: { id: t.id }, data: { activo: false, orden: destino } });
        if (t.activo) {
          r.desactivados.push({ dependencia: slugPorId.get(t.dependenciaId) ?? t.dependenciaId, tramiteId: t.id, clave: t.clave, nombre: t.nombre });
          r.totales.desactivados++;
        }
      }

      const t = r.totales;
      const huboCambios =
        t.creado + t.asignado + t.actualizado + t.desactivados + r.dependenciasCreadas.length + r.dependenciasActualizadas.length + r.aliasCreados.length > 0;
      if (huboCambios) {
        await tx.bitacora.create({
          data: {
            accion: "catalogo.importar",
            entidad: "Tramite",
            detalle: {
              totales: t,
              dependenciasCreadas: r.dependenciasCreadas,
              dependenciasActualizadas: r.dependenciasActualizadas,
              alias: r.aliasCreados,
              cambios: r.filas.filter((f) => f.accion !== "sin cambios").map((f) => ({ clave: f.clave, accion: f.accion, tramiteId: f.tramiteId })),
              desactivados: r.desactivados,
            },
          },
        });
      }
      return r;
    },
    // 196 trámites en una sola transacción: más tiempo que el predeterminado (5 s) para bases remotas.
    { timeout: 120_000, maxWait: 15_000 },
  );
}
