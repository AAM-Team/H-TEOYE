import { describe, expect, it } from "vitest";
import { aplicarEvento, crearLectorNdjson, type RespuestaAsistente } from "@/components/asistente/flujo";

describe("crearLectorNdjson", () => {
  it("reconstruye eventos partidos entre fragmentos e ignora líneas inválidas", () => {
    const l = crearLectorNdjson();
    expect(l.agregar('{"t":"texto","v":"Ho')).toEqual([]);
    expect(l.agregar('la"}\n{"t":"tex')).toEqual([{ t: "texto", v: "Hola" }]);
    expect(l.agregar('to","v":" mundo"}\nbasura\n')).toEqual([{ t: "texto", v: " mundo" }]);
    expect(l.terminar()).toEqual([]);
  });

  it("entrega el último evento aunque no termine en salto de línea", () => {
    const l = crearLectorNdjson();
    l.agregar('{"t":"texto","v":"a"}');
    expect(l.terminar()).toEqual([{ t: "texto", v: "a" }]);
  });
});

describe("aplicarEvento", () => {
  it("acumula texto, fuente y faltantes sin repetirlos", () => {
    let r: RespuestaAsistente = { texto: "", fuentes: [], faltantes: [] };
    r = aplicarEvento(r, { t: "texto", v: "Cuesta " });
    r = aplicarEvento(r, { t: "texto", v: "$113.14." });
    r = aplicarEvento(r, { t: "faltante", clave: "HMO-00496", campo: "requisitos", etiqueta: "los requisitos" });
    r = aplicarEvento(r, { t: "faltante", clave: "HMO-00496", campo: "requisitos", etiqueta: "los requisitos" });
    r = aplicarEvento(r, { t: "meta", modo: "directa", intenciones: [], confianza: "alta", eliminadas: 0, ms: 3 });
    expect(r.texto).toBe("Cuesta $113.14.");
    expect(r.faltantes).toHaveLength(1);
  });
});
