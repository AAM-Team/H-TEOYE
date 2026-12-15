/**
 * Comprobaciones del catálogo en la base de datos. Las usan `npm run db:catalogo` (al terminar de
 * importar) y `npm run verificar:catalogo` (también en la CI).
 *
 * Cada comprobación devuelve ok/falla y un detalle legible. Nada aquí escribe en la base de datos.
 */
import QRCode from "qrcode";
import type { PrismaClient } from "@prisma/client";
import type { Plan } from "../../src/lib/catalogo/plan";
import { rutaEvaluacion } from "../../src/lib/catalogo/reglas";

export type Comprobacion = { ok: boolean; titulo: string; detalle?: string[] };

const muestra = (lista: string[], n = 8) => (lista.length > n ? [...lista.slice(0, n), `… y ${lista.length - n} más`] : lista);

export async function verificarCatalogo(
  prisma: PrismaClient,
  plan: Plan,
  opciones: { sitio?: string } = {},
): Promise<Comprobacion[]> {
  const resultado: Comprobacion[] = [];
  const esperadas = plan.tramites.map((t) => t.clave);
  const total = esperadas.length;

  const tramites = await prisma.tramite.findMany({
    where: { clave: { in: esperadas } },
    select: { id: true, clave: true, activo: true, nombre: true, dependencia: { select: { slug: true, activa: true } } },
  });
  const porClave = new Map(tramites.map((t) => [t.clave!, t]));

  // 1. Cobertura: cada trámite del catálogo existe, está activo y tiene dependencia activa.
  const faltan = esperadas.filter((c) => !porClave.has(c));
  const inactivos = tramites.filter((t) => !t.activo).map((t) => t.clave!);
  const sinDependencia = tramites.filter((t) => !t.dependencia?.activa).map((t) => t.clave!);
  const malAsignados = plan.tramites.filter((p) => porClave.get(p.clave) && porClave.get(p.clave)!.dependencia.slug !== p.dependenciaSlug).map((p) => p.clave);
  const cubiertos = total - new Set([...faltan, ...inactivos, ...sinDependencia]).size;
  resultado.push({
    ok: cubiertos === total,
    titulo: `Cobertura: ${cubiertos}/${total} trámites del catálogo activos en la base de datos`,
    detalle: [
      ...muestra(faltan).map((c) => `No existe: ${c}`),
      ...muestra(inactivos).map((c) => `Inactivo: ${c}`),
      ...muestra(sinDependencia).map((c) => `Sin dependencia activa: ${c}`),
    ],
  });
  resultado.push({
    ok: malAsignados.length === 0,
    titulo: "Cada trámite está en la dependencia que indica el portal",
    detalle: muestra(malAsignados),
  });

  // 2. Sin claves duplicadas ni alias que choquen con una clave vigente.
  const [duplicadas, choques] = await Promise.all([
    prisma.tramite.groupBy({ by: ["clave"], where: { clave: { not: null } }, having: { clave: { _count: { gt: 1 } } } }),
    prisma.aliasTramite.findMany({ where: { clave: { in: esperadas } }, select: { clave: true } }),
  ]);
  resultado.push({
    ok: duplicadas.length === 0 && choques.length === 0,
    titulo: "Sin claves duplicadas",
    detalle: [...duplicadas.map((d) => `Repetida: ${d.clave}`), ...choques.map((c) => `Alias igual a una clave vigente: ${c.clave}`)],
  });

  // 3. Claves anteriores: cada una apunta al mismo trámite que su clave HMO.
  const anteriores = plan.tramites.filter((p) => p.anterior);
  const alias = await prisma.aliasTramite.findMany({
    where: { clave: { in: anteriores.map((p) => p.anterior!) } },
    select: { clave: true, tramiteId: true },
  });
  const aliasPorClave = new Map(alias.map((a) => [a.clave, a.tramiteId]));
  const aliasMal = anteriores.filter((p) => aliasPorClave.get(p.anterior!) !== porClave.get(p.clave)?.id).map((p) => `${p.anterior} → ${p.clave}`);
  resultado.push({
    ok: aliasMal.length === 0,
    titulo: `Claves anteriores: ${anteriores.length - aliasMal.length}/${anteriores.length} redirigen a su trámite`,
    detalle: muestra(aliasMal),
  });

  // 4. Ruta de evaluación y código QR generables para cada trámite.
  const base = opciones.sitio ?? "https://h-teoye.example";
  const sinQr: string[] = [];
  for (const clave of esperadas) {
    try {
      const svg = await QRCode.toString(`${base}${rutaEvaluacion(clave)}`, { type: "svg", errorCorrectionLevel: "M" });
      if (!svg.startsWith("<svg")) sinQr.push(clave);
    } catch {
      sinQr.push(clave);
    }
  }
  resultado.push({ ok: sinQr.length === 0, titulo: `Códigos QR generables: ${total - sinQr.length}/${total}`, detalle: muestra(sinQr) });

  // 5. (Opcional) Con el sitio en marcha: cada ruta responde con la redirección esperada.
  if (opciones.sitio) {
    const malas: string[] = [];
    const comprobar = async (ruta: string, esperado: (destino: string, estado: number) => boolean) => {
      try {
        const r = await fetch(`${opciones.sitio}${ruta}`, { redirect: "manual" });
        const destino = r.headers.get("location") ?? "";
        if (!esperado(destino, r.status)) malas.push(`${ruta} → ${r.status} ${destino}`);
      } catch (e) {
        malas.push(`${ruta} → ${(e as Error).message}`);
      }
    };
    for (const clave of esperadas) {
      const id = porClave.get(clave)?.id;
      await comprobar(rutaEvaluacion(clave), (destino, estado) => estado === 307 && destino.endsWith(`/evaluar/${id}`));
    }
    for (const p of anteriores) {
      await comprobar(rutaEvaluacion(p.anterior!), (destino, estado) => estado === 308 && destino.endsWith(rutaEvaluacion(p.clave)));
    }
    await comprobar(rutaEvaluacion("HMO-99999"), (destino) => destino.includes("/evaluar/no-encontrado"));
    resultado.push({
      ok: malas.length === 0,
      titulo: `Rutas en ${opciones.sitio}: ${esperadas.length + anteriores.length + 1 - malas.length}/${esperadas.length + anteriores.length + 1} responden bien`,
      detalle: muestra(malas),
    });
  }

  return resultado;
}

export function imprimirComprobaciones(lista: Comprobacion[]) {
  for (const c of lista) {
    console.log(`  ${c.ok ? "✔" : "✘"} ${c.titulo}`);
    if (!c.ok) for (const d of c.detalle ?? []) console.log(`      ${d}`);
  }
  return lista.every((c) => c.ok);
}
