import { describe, expect, it } from "vitest";
import { confianzaDe } from "@/lib/asistente/busqueda";
import { camposFaltantes, fraseFaltante, tieneDato, tramitePorClave } from "@/lib/asistente/catalogo";
import { detectarIntenciones, esEvaluar, esQuejaODenuncia, esSaludo } from "@/lib/asistente/intenciones";

describe("detectarIntenciones", () => {
  it.each([
    ["¿Cuánto cuesta la licencia?", ["costo"]],
    ["¿es gratis?", ["costo"]],
    ["¿Qué necesito para el tarjetón?", ["requisitos"]],
    ["¿qué papeles llevo?", ["requisitos"]],
    ["¿A qué hora abren?", ["horario"]],
    ["teléfono de agua de hermosillo", ["telefono"]],
    ["¿cuánto tarda?", ["plazo"]],
    ["¿Dónde queda la oficina?", ["donde"]],
    ["¿se puede hacer por internet?", ["en_linea"]],
    ["¿cuánto cuesta y qué requisitos piden?", ["costo", "requisitos"]],
    ["¿qué es el programa hogar solar?", []],
  ])("%s → %j", (pregunta, esperado) => {
    expect(detectarIntenciones(pregunta).sort()).toEqual([...esperado].sort());
  });
});

describe("saludos, evaluaciones y denuncias", () => {
  it.each(["hola", "Hola Sol", "gracias", "buenas tardes"])("saludo: %s", (t) => expect(esSaludo(t)).toBe(true));
  it("no confunde una pregunta con un saludo", () => expect(esSaludo("hola, ¿cuánto cuesta el predial?")).toBe(false));
  it.each(["Me pidieron dinero de más", "el agente quería una mordida", "quiero poner una queja", "me trataron muy mal en ventanilla"])(
    "denuncia: %s",
    (t) => expect(esQuejaODenuncia(t)).toBe(true),
  );
  it("no marca como denuncia una pregunta de costo", () => expect(esQuejaODenuncia("¿cuánto cobran por la licencia?")).toBe(false));
  it("reconoce «quiero evaluar»", () => expect(esEvaluar("Quiero evaluar un trámite")).toBe(true));
});

describe("confianzaDe", () => {
  it.each([
    ["¿cuánto cuesta la esterilización de mi perro?", "HMO-00413"],
    ["horario de la vacuna antirrábica", "HMO-00412"],
    ["aviso de extravio de placas requisitos", "HMO-00128"],
    ["requisitos de la tarifa social", "HMO-00061"],
  ])("alta: %s", (q, clave) => {
    const c = confianzaDe(q);
    expect(c.nivel).toBe("alta");
    expect(c.tramite?.clave).toBe(clave);
  });

  it.each(["licencia", "¿cómo saco el pasaporte?", "permiso"])("no es alta en consultas ambiguas o ajenas: %s", (q) => {
    expect(confianzaDe(q).nivel).not.toBe("alta");
  });

  it("es «ninguna» sin coincidencias", () => expect(confianzaDe("xyzzy qwerty").nivel).toBe("ninguna"));
});

describe("datos faltantes", () => {
  it("detecta un campo vacío y redacta la frase estándar con el contacto oficial", () => {
    const t = tramitePorClave("HMO-00496")!;
    expect(tieneDato(t, "requisitos")).toBe(false);
    expect(camposFaltantes(t)).toContain("requisitos");
    expect(fraseFaltante(t, "requisitos")).toMatch(/^El Ayuntamiento no publica los requisitos de este trámite en su portal\. Para confirmarlo, llama al 662 212 3847/);
  });

  it("«INDEFINIDO» cuenta como dato publicado", () => {
    expect(tieneDato(tramitePorClave("HMO-00496")!, "plazo")).toBe(true);
  });
});
