import { describe, expect, it } from "vitest";
import { PARADAS, TINTA, colorCalificacion, contraste, mezclar, tintaCalificacion } from "@/lib/escala";

const valores = Array.from({ length: 401 }, (_, i) => 1 + i / 100);

describe("contraste", () => {
  it("coincide con los valores de referencia de WCAG", () => {
    expect(contraste("#000000", "#ffffff")).toBeCloseTo(21, 5);
    expect(contraste("#ffffff", "#ffffff")).toBeCloseTo(1, 5);
    expect(contraste("#767676", "#ffffff")).toBeCloseTo(4.54, 2);
  });
});

describe("mezclar", () => {
  it("devuelve los extremos con t = 0 y t = 1", () => {
    expect(mezclar(PARADAS[0], PARADAS[1], 0)).toBe(PARADAS[0]);
    expect(mezclar(PARADAS[0], PARADAS[1], 1)).toBe(PARADAS[1]);
  });
});

describe("colorCalificacion", () => {
  it("usa los colores de la escala en los valores enteros", () => {
    [1, 2, 3, 4, 5].forEach((v, i) => expect(colorCalificacion(v).fondo).toBe(PARADAS[i]));
  });

  it("elige siempre el texto con más contraste y cumple 3:1 (texto grande) en toda la escala", () => {
    for (const v of valores) {
      const c = colorCalificacion(v);
      expect(contraste(c.fondo, c.texto), `valor ${v}`).toBeGreaterThanOrEqual(3);
      const otro = c.texto === TINTA ? "#ffffff" : TINTA;
      expect(contraste(c.fondo, c.texto)).toBeGreaterThanOrEqual(contraste(c.fondo, otro));
    }
  });

  it("cumple 4.5:1 en los valores enteros y en los ejemplos de la metodología", () => {
    for (const v of [1, 2, 3, 4, 5, 1.3, 2.6, 3.3, 3.9, 4.5]) {
      const c = colorCalificacion(v);
      expect(contraste(c.fondo, c.texto), `valor ${v}`).toBeGreaterThanOrEqual(4.5);
    }
  });
});

describe("tintaCalificacion", () => {
  it("cumple 4.5:1 (texto pequeño) en toda la escala", () => {
    for (const v of valores) {
      const c = tintaCalificacion(v);
      expect(contraste(c.fondo, c.texto), `valor ${v}`).toBeGreaterThanOrEqual(4.5);
    }
  });
});
