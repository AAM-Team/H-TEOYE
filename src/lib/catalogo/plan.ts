import { DEPENDENCIAS, DESCRIPCION_GENERICA, type DefinicionDependencia } from "./dependencias";
import {
  PATRON_CLAVE_ANTERIOR,
  PATRON_CLAVE_PORTAL,
  inferirModalidad,
  nombreDependenciaLegible,
  nombreLegible,
  slugificar,
  type ModalidadTramite,
  type TramitePortal,
} from "./reglas";

/**
 * Plan del catálogo: a partir del catálogo extraído del portal, decide qué dependencias y trámites
 * deben existir en la base de datos. Es puro (sin base de datos) para poder probarlo; el importador
 * de prisma/catalogo/importar.ts lo aplica dentro de una transacción.
 */

export type Equivalencia = { anterior: string; clave: string; nombre: string; modalidad: "ventanilla" | "en_linea" | "con_formato" };

export type DependenciaPlan = Required<Omit<DefinicionDependencia, "alias">> & { alias: string[]; orden: number; nueva: boolean };

export type TramitePlan = {
  clave: string;
  nombre: string;
  dependenciaSlug: string;
  orden: number;
  modalidad: ModalidadTramite;
  modalidadSupuesta: boolean;
  reglaModalidad: string;
  /** Clave anterior del prototipo, si el trámite era uno de los 25 originales. */
  anterior: string | null;
};

export type Plan = { dependencias: DependenciaPlan[]; tramites: TramitePlan[]; avisos: string[] };

export class CatalogoInvalido extends Error {
  constructor(public errores: string[]) {
    super("El catálogo no es válido:\n - " + errores.join("\n - "));
  }
}

const comparar = new Intl.Collator("es-MX", { sensitivity: "base", numeric: true }).compare;

export function planearCatalogo(
  tramites: TramitePortal[],
  equivalencias: Equivalencia[],
  definiciones: readonly DefinicionDependencia[] = DEPENDENCIAS,
): Plan {
  const errores: string[] = [];
  const avisos: string[] = [];

  // Trámites: claves con formato válido, sin repetir, con nombre y dependencia.
  const claves = new Set<string>();
  for (const t of tramites) {
    if (!PATRON_CLAVE_PORTAL.test(t.clave)) errores.push(`Clave con formato inválido: «${t.clave}»`);
    if (claves.has(t.clave)) errores.push(`Clave repetida en el catálogo: ${t.clave}`);
    claves.add(t.clave);
    if (!t.nombre?.trim()) errores.push(`${t.clave} no tiene nombre`);
    if (!t.dependencia?.trim()) errores.push(`${t.clave} no tiene dependencia`);
  }

  // Equivalencias: cada clave anterior es única, tiene el formato anterior y apunta a un trámite existente.
  const porClave = new Map<string, Equivalencia>();
  const anteriores = new Set<string>();
  for (const e of equivalencias) {
    if (!PATRON_CLAVE_ANTERIOR.test(e.anterior)) errores.push(`Clave anterior inválida: «${e.anterior}»`);
    if (anteriores.has(e.anterior)) errores.push(`Clave anterior repetida: ${e.anterior}`);
    anteriores.add(e.anterior);
    if (!claves.has(e.clave)) errores.push(`La equivalencia ${e.anterior} → ${e.clave} apunta a un trámite que no está en el catálogo`);
    if (porClave.has(e.clave)) errores.push(`Dos claves anteriores apuntan a ${e.clave}`);
    porClave.set(e.clave, e);
  }

  // Dependencias: las definidas, más las que aparezcan en el portal sin definición.
  const porPortal = new Map(definiciones.map((d) => [d.portal, d]));
  const slugs = new Set<string>();
  const aliasVistos = new Set<string>();
  for (const d of definiciones) {
    if (slugs.has(d.slug)) errores.push(`Slug de dependencia repetido: ${d.slug}`);
    slugs.add(d.slug);
  }
  for (const d of definiciones) {
    for (const a of d.alias ?? []) {
      if (slugs.has(a) || aliasVistos.has(a)) errores.push(`El alias «${a}» ya se usa como slug o alias`);
      aliasVistos.add(a);
    }
  }
  const usadas = new Map<string, number>();
  for (const t of tramites) usadas.set(t.dependencia, (usadas.get(t.dependencia) ?? 0) + 1);
  const nuevas: DefinicionDependencia[] = [];
  for (const [portal, n] of [...usadas].sort((a, b) => b[1] - a[1] || comparar(a[0], b[0]))) {
    if (porPortal.has(portal)) continue;
    const nombre = nombreDependenciaLegible(portal);
    let slug = slugificar(nombre);
    while (slugs.has(slug) || aliasVistos.has(slug)) slug += "-2";
    slugs.add(slug);
    const def = { portal, slug, nombre, nombreCorto: nombre };
    nuevas.push(def);
    porPortal.set(portal, def);
    avisos.push(`Dependencia nueva sin definir (${n} trámites): «${portal}» → /dependencias/${slug}. Agrégala a src/lib/catalogo/dependencias.ts`);
  }

  if (errores.length) throw new CatalogoInvalido(errores);

  // Orden de las dependencias: las definidas en su orden; las nuevas al final.
  const dependencias: DependenciaPlan[] = [...definiciones, ...nuevas].map((d, i) => ({
    portal: d.portal,
    slug: d.slug,
    nombre: d.nombre,
    nombreCorto: d.nombreCorto,
    descripcion: d.descripcion ?? DESCRIPCION_GENERICA,
    alias: d.alias ?? [],
    orden: i + 1,
    nueva: nuevas.includes(d),
  }));
  for (const d of definiciones) if (!usadas.has(d.portal)) avisos.push(`La dependencia «${d.portal}» ya no tiene trámites en el portal`);

  // Trámites: nombre verificado (los 25 originales) o legible; orden alfabético dentro de su dependencia.
  const filas = tramites.map((t) => {
    const eq = porClave.get(t.clave);
    const inferida = inferirModalidad(t);
    return {
      clave: t.clave,
      nombre: eq?.nombre ?? nombreLegible(t.nombre),
      dependenciaSlug: porPortal.get(t.dependencia)!.slug,
      modalidad: inferida.modalidad,
      modalidadSupuesta: inferida.supuesto,
      reglaModalidad: inferida.regla,
      anterior: eq?.anterior ?? null,
    };
  });
  const tramitesPlan: TramitePlan[] = [];
  for (const d of dependencias) {
    const propios = filas.filter((f) => f.dependenciaSlug === d.slug).sort((a, b) => comparar(a.nombre, b.nombre) || comparar(a.clave, b.clave));
    propios.forEach((f, i) => tramitesPlan.push({ ...f, orden: i + 1 }));
  }
  return { dependencias, tramites: tramitesPlan, avisos };
}
