import { describe, expect, it } from "vitest";
import tabla from "../../data/fuera-de-ambito.json";
import { ENTRADAS, buscarFueraDeAmbito, respuestaFueraDeAmbito } from "@/lib/asistente/fuera-de-ambito";

describe("data/fuera-de-ambito.json", () => {
  it("cada entrada tiene la forma esperada y un id único", () => {
    expect(tabla.entradas.length).toBeGreaterThan(5);
    const ids = new Set<string>();
    for (const e of ENTRADAS) {
      expect(e.id).toMatch(/^[a-z0-9_-]{1,40}$/);
      expect(ids.has(e.id)).toBe(false);
      ids.add(e.id);
      expect(e.palabras.length).toBeGreaterThan(0);
      for (const p of e.palabras) expect(p.trim().length).toBeGreaterThan(2);
      expect(["federal", "estatal", "extranjero"]).toContain(e.nivel);
      expect(e.dependencia.length).toBeGreaterThan(3);
    }
  });

  it("sólo hay enlace si se verificó: https y con fecha", () => {
    for (const e of ENTRADAS) {
      if (e.sitio) {
        expect(e.sitio).toMatch(/^https:\/\/[^\s]+$/);
        expect(e.verificado).toMatch(/^\d{4}-\d{2}-\d{2}$/);
      }
    }
  });

  it("ninguna palabra choca con una palabra suelta muy común de trámites municipales", () => {
    const municipales = ["licencia", "predial", "agua", "permiso", "multa", "placas", "acta"];
    for (const e of ENTRADAS) for (const p of e.palabras) expect(municipales).not.toContain(p.toLowerCase());
  });
});

describe("buscarFueraDeAmbito", () => {
  it("reconoce trámites de otros niveles de gobierno sin importar acentos", () => {
    expect(buscarFueraDeAmbito("¿Cómo saco mi PASAPORTE?")?.id).toBe("pasaporte");
    expect(buscarFueraDeAmbito("necesito la curp de mi hijo")?.id).toBe("curp");
  });

  it("no confunde un dato personal ya oculto con el tema de la pregunta", () => {
    expect(buscarFueraDeAmbito("Mi CURP es [dato removido], ¿qué trámite me conviene para mi negocio?")).toBeNull();
  });

  it("no responde a trámites municipales", () => {
    expect(buscarFueraDeAmbito("requisitos de la licencia de construcción")).toBeNull();
  });

  it("la respuesta nombra la dependencia y enlaza su sitio sólo si está verificado", () => {
    const pasaporte = ENTRADAS.find((e) => e.id === "pasaporte")!;
    expect(respuestaFueraDeAmbito(pasaporte)).toContain("(https://www.gob.mx/sre)");
    const sinSitio = ENTRADAS.find((e) => !e.sitio);
    if (sinSitio) expect(respuestaFueraDeAmbito(sinSitio)).not.toMatch(/https?:\/\//);
  });
});
