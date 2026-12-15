import { describe, expect, it } from "vitest";
import base from "@/lib/asistente/tramites-hermosillo.json";
import equivalencias from "@/lib/catalogo/equivalencias.json";
import { DEPENDENCIAS, SLUGS_ORIGINALES } from "@/lib/catalogo/dependencias";
import { CatalogoInvalido, planearCatalogo, type Equivalencia } from "@/lib/catalogo/plan";
import type { TramitePortal } from "@/lib/catalogo/reglas";

const tramites = base.tramites as TramitePortal[];
const eqs = equivalencias.tramites as Equivalencia[];

describe("planearCatalogo con el catálogo real", () => {
  const plan = planearCatalogo(tramites, eqs);

  it("cubre todos los trámites del catálogo extraído", () => {
    expect(plan.tramites).toHaveLength(tramites.length);
    expect(new Set(plan.tramites.map((t) => t.clave)).size).toBe(tramites.length);
  });

  it("no tiene dependencias sin definir ni avisos", () => {
    expect(plan.avisos).toEqual([]);
    expect(plan.dependencias.every((d) => !d.nueva)).toBe(true);
  });

  it("asigna cada trámite a la dependencia que indica el portal", () => {
    const slugPorPortal = new Map(DEPENDENCIAS.map((d) => [d.portal, d.slug]));
    const porClave = new Map(tramites.map((t) => [t.clave, t]));
    for (const t of plan.tramites) expect(t.dependenciaSlug).toBe(slugPorPortal.get(porClave.get(t.clave)!.dependencia));
  });

  it("conserva los slugs y el orden de las cinco dependencias originales", () => {
    expect(plan.dependencias.slice(0, 5).map((d) => d.slug)).toEqual(SLUGS_ORIGINALES);
    expect(plan.dependencias.slice(0, 5).map((d) => d.orden)).toEqual([1, 2, 3, 4, 5]);
  });

  it("los 25 originales conservan su clave anterior y su nombre verificado", () => {
    const originales = plan.tramites.filter((t) => t.anterior);
    expect(originales).toHaveLength(25);
    for (const e of eqs) {
      const t = plan.tramites.find((x) => x.clave === e.clave)!;
      expect(t.anterior).toBe(e.anterior);
      expect(t.nombre).toBe(e.nombre);
      expect(SLUGS_ORIGINALES).toContain(t.dependenciaSlug);
    }
  });

  it("asigna posiciones 1..N sin huecos ni repetidos dentro de cada dependencia", () => {
    for (const d of plan.dependencias) {
      const ordenes = plan.tramites.filter((t) => t.dependenciaSlug === d.slug).map((t) => t.orden);
      expect(ordenes).toEqual(ordenes.map((_, i) => i + 1));
    }
  });

  it("marca como supuestas sólo las modalidades que el portal no permite inferir", () => {
    const supuestas = plan.tramites.filter((t) => t.modalidadSupuesta);
    const porClave = new Map(tramites.map((t) => [t.clave, t]));
    for (const t of supuestas) expect(["Escrito libre", "Otro", ""]).toContain(porClave.get(t.clave)!.modalidad);
  });

  it("no repite slugs ni alias de dependencia", () => {
    const todos = plan.dependencias.flatMap((d) => [d.slug, ...d.alias]);
    expect(new Set(todos).size).toBe(todos.length);
  });
});

describe("planearCatalogo con catálogos inválidos", () => {
  const t = (clave: string, extra: Partial<TramitePortal> = {}): TramitePortal => ({
    clave,
    nombre: "TRÁMITE DE PRUEBA",
    dependencia: "TESORERIA MUNICIPAL",
    modalidad: "Personal y en ventanilla",
    enlaceEnLinea: "",
    ...extra,
  });
  const errores = (fn: () => unknown) => {
    try {
      fn();
    } catch (e) {
      if (e instanceof CatalogoInvalido) return e.errores;
      throw e;
    }
    return [];
  };

  it("rechaza claves repetidas o con formato inválido", () => {
    expect(errores(() => planearCatalogo([t("HMO-00001"), t("HMO-00001")], []))).toContain("Clave repetida en el catálogo: HMO-00001");
    expect(errores(() => planearCatalogo([t("ABC-1")], [])).join()).toMatch(/formato inválido/);
  });

  it("rechaza trámites sin nombre o sin dependencia", () => {
    const e = errores(() => planearCatalogo([t("HMO-00001", { nombre: " " }), t("HMO-00002", { dependencia: "" })], []));
    expect(e).toEqual(expect.arrayContaining(["HMO-00001 no tiene nombre", "HMO-00002 no tiene dependencia"]));
  });

  it("rechaza equivalencias hacia trámites que no existen o repetidas", () => {
    const eq = (anterior: string, clave: string): Equivalencia => ({ anterior, clave, nombre: "X", modalidad: "ventanilla" });
    const e = errores(() => planearCatalogo([t("HMO-00001")], [eq("viejo", "HMO-00009"), eq("viejo", "HMO-00001"), eq("otro", "HMO-00001")]));
    expect(e.join("\n")).toMatch(/apunta a un trámite que no está/);
    expect(e).toContain("Clave anterior repetida: viejo");
    expect(e).toContain("Dos claves anteriores apuntan a HMO-00001");
  });

  it("crea una dependencia nueva del portal con slug derivado y lo avisa", () => {
    const plan = planearCatalogo([t("HMO-00001", { dependencia: "DIRECCIÓN DE PRUEBAS NUEVAS" })], []);
    const nueva = plan.dependencias.find((d) => d.nueva)!;
    expect(nueva.slug).toBe("direccion-de-pruebas-nuevas");
    expect(nueva.nombre).toBe("Dirección de Pruebas Nuevas");
    expect(plan.tramites[0].dependenciaSlug).toBe(nueva.slug);
    expect(plan.avisos.join()).toMatch(/Dependencia nueva sin definir/);
  });
});
