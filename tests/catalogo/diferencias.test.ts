import { describe, expect, it } from "vitest";
import { diferencias, resumenMarkdown } from "../../scripts/diferencias-catalogo.mjs";

const t = (clave: string, nombre: string, costo = "100.00") => ({ clave, nombre, costo });

describe("diferencias del catálogo (workflow diario)", () => {
  it("detecta nuevos, desaparecidos y cambiados con sus campos", () => {
    const d = diferencias([t("HMO-1", "A"), t("HMO-2", "B")], [t("HMO-1", "A", "200.00"), t("HMO-3", "C")]);
    expect(d.nuevos.map((x: { clave: string }) => x.clave)).toEqual(["HMO-3"]);
    expect(d.desaparecidos.map((x: { clave: string }) => x.clave)).toEqual(["HMO-2"]);
    expect(d.cambiados).toEqual([{ clave: "HMO-1", nombre: "A", campos: ["costo"] }]);
    expect(resumenMarkdown(d, 2, 2)).toContain("### Ya no aparecen en el portal (1)");
  });
  it("sin cambios lo dice", () => {
    const d = diferencias([t("HMO-1", "A")], [t("HMO-1", "A")]);
    expect(resumenMarkdown(d, 1, 1)).toContain("Sin cambios.");
  });
});
