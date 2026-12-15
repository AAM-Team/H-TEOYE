import { describe, expect, it } from "vitest";
import { crearVerificadorFlujo, dividirOraciones, extraerCifras, verificarRespuesta } from "@/lib/asistente/verificar-cifras";

const FICHA = [
  "### Tarifa social (HMO-00061)",
  "Costo: $113.14 por trámite. Licencia: 0.30 VUMAV por m2; anuncio 60 VUMAV.",
  "Plazo de respuesta: 15 DÍAS HÁBILES",
  "Horario: LUNES A VIERNES DE 8:00 A 15:00 HORAS",
  "Teléfono: 662 2123847 662 2893000",
  "Evaluar este trámite en H-TEOYE: /evaluar/clave/HMO-00061",
].join("\n");
const INSTRUCCIONES = "La encuesta toma unos 2 minutos. Si hay riesgo inmediato, llama al 911.";
const CONTEXTO = [FICHA, INSTRUCCIONES];

describe("extraerCifras", () => {
  it("reconoce montos, unidades, plazos, teléfonos y horas", () => {
    const c = extraerCifras("Cuesta $1,234.50 o 60 VUMAV, tarda 15 días, llama al (662) 212-3847 de 8:00 a 3:00 p. m.");
    expect(c).toEqual(
      expect.arrayContaining([
        expect.objectContaining({ tipo: "monto", valor: "1234.5" }),
        expect.objectContaining({ tipo: "unidad", valor: "60 vumav" }),
        expect.objectContaining({ tipo: "plazo", valor: "15 dia" }),
        expect.objectContaining({ tipo: "telefono", valor: "6622123847" }),
        expect.objectContaining({ tipo: "hora", valor: "8:00" }),
        expect.objectContaining({ tipo: "hora", valor: "15:00" }),
      ]),
    );
  });

  it("ignora los dígitos de enlaces, rutas, claves y correos", () => {
    expect(extraerCifras("[Evaluar](/evaluar/clave/HMO-00061) o https://tramites.hermosillo.gob.mx/?page=12 o mesa2024@hermosillo.gob.mx")).toEqual([]);
  });

  it("no confunde una hora con un teléfono ni un monto con un plazo", () => {
    const c = extraerCifras("Abre a las 8:00 y cuesta $15.");
    expect(c.map((x) => x.tipo).sort()).toEqual(["hora", "monto"]);
  });
});

describe("verificarRespuesta: cifras respaldadas (se conservan)", () => {
  it.each([
    "El trámite cuesta **$113.14**.",
    "El costo es de 113.14 pesos.",
    "La licencia cuesta 0.3 VUMAV por m² y el anuncio, 60 VUMAV.",
    "La respuesta tarda 15 días hábiles.",
    "Atienden de lunes a viernes de 8:00 a 15:00 horas.",
    "Atienden de 8 a 3 p. m. — de 8:00 a 3:00 p.m.",
    "Atienden de 8 a 15 horas.",
    "Llama al 662 212 3847.",
    "Llama al (662) 289-3000.",
    "Llama al 2123847.",
    "La encuesta toma unos 2 minutos.",
    "Si hay riesgo inmediato, llama al 911.",
    "Puedes [evaluarlo aquí](/evaluar/clave/HMO-00061).",
    "Este trámite no tiene cifras que comprobar.",
  ])("%s", (texto) => {
    const r = verificarRespuesta(texto, CONTEXTO);
    expect(r.eliminadas).toEqual([]);
    expect(r.texto).toBe(texto);
  });
});

describe("verificarRespuesta: cifras sin respaldo (se eliminan)", () => {
  it.each([
    ["monto inventado", "El trámite cuesta $250."],
    ["monto redondeado", "Cuesta alrededor de $113."],
    ["conversión de VUMAV a pesos", "El anuncio cuesta $60."],
    ["unidad distinta", "Cuesta 60 UMA."],
    ["plazo inventado", "Te lo entregan en 5 días."],
    ["plazo en otra unidad", "Tarda 15 semanas."],
    ["horario inventado", "Abren a las 9:00."],
    ["teléfono inventado", "Llama al 662 999 0000."],
  ])("%s", (_caso, texto) => {
    const r = verificarRespuesta(texto, CONTEXTO);
    expect(r.eliminadas).toHaveLength(1);
    expect(r.texto.trim()).toBe("");
  });

  it("elimina sólo la oración con la cifra, no el resto de la respuesta", () => {
    const texto = "Es un trámite presencial. Cuesta $250. Lleva tu identificación.";
    const r = verificarRespuesta(texto, CONTEXTO);
    expect(r.texto).toBe("Es un trámite presencial. Lleva tu identificación.");
    expect(r.eliminadas[0].cifras[0]).toMatchObject({ tipo: "monto", valor: "250" });
  });

  it("elimina una viñeta con un dato inventado sin dejar la viñeta vacía", () => {
    const texto = "Datos:\n- Costo: $113.14\n- Plazo: 30 días\n- Horario: de 8:00 a 15:00";
    const r = verificarRespuesta(texto, CONTEXTO);
    expect(r.texto).toBe("Datos:\n- Costo: $113.14\n- Horario: de 8:00 a 15:00");
  });
});

describe("dividirOraciones", () => {
  it("no corta montos ni horas", () => {
    expect(dividirOraciones("Cuesta $113.14 y abre a las 8:00. Después, ve a la caja.")).toEqual([
      "Cuesta $113.14 y abre a las 8:00.",
      " Después, ve a la caja.",
    ]);
  });
});

describe("crearVerificadorFlujo", () => {
  it("verifica una cifra partida entre dos fragmentos del stream", () => {
    const v = crearVerificadorFlujo(CONTEXTO);
    let salida = v.agregar("El trámite cuesta $11");
    salida += v.agregar("3.14. Tarda 15 ");
    salida += v.agregar("días hábiles.");
    salida += v.terminar();
    expect(salida).toBe("El trámite cuesta $113.14. Tarda 15 días hábiles.");
    expect(v.eliminadas).toEqual([]);
  });

  it("elimina una cifra inventada aunque llegue partida", () => {
    const v = crearVerificadorFlujo(CONTEXTO);
    let salida = v.agregar("Es presencial. Cuesta $2");
    salida += v.agregar("50. Lleva tu INE.");
    salida += v.terminar();
    expect(salida).toBe("Es presencial. Lleva tu INE.");
    expect(v.eliminadas).toHaveLength(1);
  });

  it("no entrega una oración hasta que termina", () => {
    const v = crearVerificadorFlujo(CONTEXTO);
    expect(v.agregar("Llama al 662 21")).toBe("");
    expect(v.agregar("2 3847 en horario de oficina.")).toBe("Llama al 662 212 3847 en horario de oficina.");
  });
});
