import { describe, expect, it } from "vitest";
import base from "@/lib/asistente/tramites-hermosillo.json";
import equivalencias from "@/lib/catalogo/equivalencias.json";
import {
  coincideBusqueda,
  inferirModalidad,
  nombreDependenciaLegible,
  nombreLegible,
  normalizarClave,
  ORTOGRAFIA,
  rutaEvaluacion,
  slugificar,
} from "@/lib/catalogo/reglas";

describe("normalizarClave", () => {
  it.each([
    ["HMO-00061", "HMO-00061"],
    ["hmo-00061", "HMO-00061"],
    ["  HMO-00061 ", "HMO-00061"],
    ["agua-tarifa-social", "agua-tarifa-social"],
    ["Agua-Tarifa-Social", "agua-tarifa-social"],
  ])("acepta %s", (entrada, esperado) => {
    expect(normalizarClave(entrada)).toBe(esperado);
  });

  it.each(["", "   ", "HMO-0061", "../etc/passwd", "agua tarifa", "<script>", "a".repeat(81), "x--y"])("rechaza %j", (entrada) => {
    expect(normalizarClave(entrada)).toBeNull();
  });

  it("acepta null y undefined", () => {
    expect(normalizarClave(null)).toBeNull();
    expect(normalizarClave(undefined)).toBeNull();
  });
});

describe("nombreLegible", () => {
  it.each([
    ["TARIFA SOCIAL", "Tarifa social"],
    ["REGULARIZACIÓN DE CONSTRUCCIÓN (MENOR A 60 M2)", "Regularización de construcción (menor a 60 m²)"],
    ["LICENCIA DE CONSTRUCCIÓN PARA BARDA Y CERCO PERIMETRAL (ALTURA MAYOR A 2.50M)", "Licencia de construcción para barda y cerco perimetral (altura mayor a 2.50 m)"],
    ["REGISTRO EN PADRÓN DE PROVEEDORES DEL H. AYUNTAMIENTO DE HERMOSILLO", "Registro en padrón de proveedores del H. Ayuntamiento de Hermosillo"],
    ["REGISTRO INICIAL COMO DIRECTOR RESPONSABLE DE OBRA (DRO)", "Registro inicial como director responsable de obra (DRO)"],
    ["AUTORIZACIÓN DE RÉGIMEN EN PROPIEDAD EN CONDOMINIO.", "Autorización de régimen en propiedad en condominio"],
    ["AYU-DAR", "Ayu-dar"],
    ["REINSCRIPCION/INSCRIPCION DE USUARIO H BUS", "Reinscripción/inscripción de usuario H Bus"],
  ])("%s", (oficial, esperado) => {
    expect(nombreLegible(oficial)).toBe(esperado);
  });

  it.each([
    ["ASESORIA LEGAL Y TERAPIA PSICOLOGICA", "Asesoría legal y terapia psicológica"],
    ["MANIFESTACIÓN DE TARSLADO DE DOMINIO POR JUICIO DECLARATIVO DE PROPIEDAD", "Manifestación de traslado de dominio por juicio declarativo de propiedad"],
    ["DICTÁMEN DE ESTUDIO DE IMPACTO VIAL O MOVILIDAD", "Dictamen de estudio de impacto vial o movilidad"],
    ["TRAMITE DE TARJETON DE DISCAPACIDAD", "Trámite de tarjetón de discapacidad"],
    ["PRIMEROS 1000 DIAS DE VIDA", "Primeros 1000 días de vida"],
    ["PERMISO PARA INSTALAR INFRAESTRUCTURA EN LA VIA PUBLICA", "Permiso para instalar infraestructura en la vía pública"],
    ["OPINION TÉCNICA DE VIALIDAD", "Opinión técnica de vialidad"],
  ])("corrige la ortografía: %s", (oficial, esperado) => {
    expect(nombreLegible(oficial)).toBe(esperado);
  });

  it("no cambia «el» ni «o», que el corpus a veces acentúa por error", () => {
    expect(nombreLegible("PAGO DE SERVICIOS DE AGUA O DRENAJE EN EL MUNICIPIO")).toBe("Pago de servicios de agua o drenaje en el municipio");
  });

  it("ningún nombre del catálogo queda con una palabra del diccionario sin corregir", () => {
    const pendientes = Object.keys(ORTOGRAFIA).filter((k) => ORTOGRAFIA[k] !== k);
    for (const t of base.tramites) {
      const palabras = nombreLegible(t.nombre).toLowerCase().split(/[^a-záéíóúñü]+/);
      for (const p of palabras) expect(pendientes, `${t.clave}: «${p}»`).not.toContain(p);
    }
  });

  it("deja un nombre no vacío para todos los trámites del catálogo", () => {
    for (const t of base.tramites) expect(nombreLegible(t.nombre).length).toBeGreaterThan(3);
  });
});

describe("nombreDependenciaLegible y slugificar", () => {
  it("quita el prefijo con guion bajo y respeta las palabras menores", () => {
    expect(nombreDependenciaLegible("CMCOP_CONSEJO MUNICIPAL DE CONCERTACIÓN PARA LA OBRA PÚBLICA")).toBe(
      "Consejo Municipal de Concertación para la Obra Pública",
    );
  });

  it("genera slugs sin acentos ni eñes", () => {
    expect(slugificar("Dirección General de Atención a la Mujer")).toBe("direccion-general-de-atencion-a-la-mujer");
    expect(slugificar("Año Niño")).toBe("ano-nino");
  });
});

describe("inferirModalidad", () => {
  it.each([
    [{ modalidad: "En línea (HDIGITAL)", enlaceEnLinea: "https://hdigital.hermosillo.gob.mx/" }, "EN_LINEA", false],
    [{ modalidad: "Personal y en ventanilla", enlaceEnLinea: "https://ejemplo.gob.mx" }, "EN_LINEA", false],
    [{ modalidad: "Plataforma Nacional de Transparencia", enlaceEnLinea: "" }, "EN_LINEA", false],
    [{ modalidad: "Con formato", enlaceEnLinea: "" }, "CON_FORMATO", false],
    [{ modalidad: "Personal y en ventanilla", enlaceEnLinea: "" }, "VENTANILLA", false],
    [{ modalidad: "Verbalmente", enlaceEnLinea: "" }, "VENTANILLA", false],
    [{ modalidad: "Escrito libre", enlaceEnLinea: "" }, "VENTANILLA", true],
    [{ modalidad: "Otro", enlaceEnLinea: "" }, "VENTANILLA", true],
    [{ modalidad: "", enlaceEnLinea: "" }, "VENTANILLA", true],
  ])("%j → %s (supuesto: %s)", (t, modalidad, supuesto) => {
    const r = inferirModalidad(t);
    expect(r.modalidad).toBe(modalidad);
    expect(r.supuesto).toBe(supuesto);
  });

  it("coincide con la modalidad que el equipo verificó a mano en los 25 trámites originales", () => {
    const porClave = new Map(base.tramites.map((t) => [t.clave, t]));
    const MAPA = { ventanilla: "VENTANILLA", en_linea: "EN_LINEA", con_formato: "CON_FORMATO" } as const;
    for (const e of equivalencias.tramites) {
      const t = porClave.get(e.clave)!;
      expect(inferirModalidad(t).modalidad, e.clave).toBe(MAPA[e.modalidad as keyof typeof MAPA]);
    }
  });
});

describe("coincideBusqueda", () => {
  it("ignora acentos, mayúsculas y palabras de una letra", () => {
    expect(coincideBusqueda("regularizacion construccion", "Regularización de construcción (menor a 60 m²)")).toBe(true);
    expect(coincideBusqueda("PREDIAL", "Convenio de impuesto predial")).toBe(true);
    expect(coincideBusqueda("a", "Tarifa social")).toBe(true);
  });

  it("exige todas las palabras", () => {
    expect(coincideBusqueda("predial agua", "Convenio de impuesto predial")).toBe(false);
  });

  it("encuentra por clave HMO y por clave anterior", () => {
    expect(coincideBusqueda("hmo-00061", "Tarifa social", "HMO-00061")).toBe(true);
    expect(coincideBusqueda("agua-tarifa-social", "Tarifa social", "HMO-00061", "agua-tarifa-social")).toBe(true);
  });
});

describe("rutaEvaluacion", () => {
  it("usa la clave estable", () => {
    expect(rutaEvaluacion("HMO-00061")).toBe("/evaluar/clave/HMO-00061");
  });
});
