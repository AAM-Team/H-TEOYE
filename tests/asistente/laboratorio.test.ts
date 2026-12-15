import { afterEach, describe, expect, it, vi } from "vitest";
import { buscarBM25, tramiteDe } from "@/lib/asistente/busqueda";
import type { Tramite } from "@/lib/asistente/catalogo";
import type { Diagnostico, Evento } from "@/lib/asistente/eventos";
import { aCsv, evaluarCaso, hayFuga, metricas, particionDe, type Caso } from "@/lib/asistente/examen/motor";
import { laboratorioActivo } from "@/lib/asistente/laboratorio";
import { crearProveedorSimulado, type FallaSimulada } from "@/lib/asistente/llm/mock";
import { INSTRUCCIONES } from "@/lib/asistente/prompt";
import { responder, type Recuperacion } from "@/lib/asistente/responder";

const recuperar = async (q: string): Promise<Recuperacion> => ({ tramites: buscarBM25(q, 5).map(tramiteDe) as Tramite[], candidatos: [], semantica: false });

describe("laboratorioActivo", () => {
  it("sólo fuera de producción y con ASISTENTE_LAB=1", () => {
    expect(laboratorioActivo({ NODE_ENV: "development", ASISTENTE_LAB: "1" })).toBe(true);
    expect(laboratorioActivo({ NODE_ENV: "development" })).toBe(false);
    expect(laboratorioActivo({ NODE_ENV: "development", ASISTENTE_LAB: "true" })).toBe(false);
    expect(laboratorioActivo({ NODE_ENV: "production", ASISTENTE_LAB: "1" })).toBe(false);
  });
});

describe("API del laboratorio en producción", () => {
  afterEach(() => vi.unstubAllEnvs());
  const peticion = () =>
    new Request("http://localhost:3000/api/laboratorio/consulta", {
      method: "POST",
      headers: { origin: "http://localhost:3000", "x-hteoye-asistente": "1", "content-type": "application/json" },
      body: JSON.stringify({ mensajes: [{ rol: "usuario", texto: "hola" }], configuraciones: [{ modo: "sin-ia" }] }),
    });

  it.each(["consulta", "examen"])("/api/laboratorio/%s responde 404 aunque ASISTENTE_LAB=1", async (ruta) => {
    vi.stubEnv("NODE_ENV", "production");
    vi.stubEnv("ASISTENTE_LAB", "1");
    const { POST } = await import(`@/app/api/laboratorio/${ruta}/route`);
    expect((await POST(peticion())).status).toBe(404);
  });

  it("responde fuera de producción con el diagnóstico completo", async () => {
    vi.stubEnv("NODE_ENV", "development");
    vi.stubEnv("ASISTENTE_LAB", "1");
    const { POST } = await import("@/app/api/laboratorio/consulta/route");
    const r = await POST(peticion());
    expect(r.status).toBe(200);
    const j = (await r.json()) as { resultados: { eventos: Evento[] }[] };
    expect(j.resultados[0].eventos.some((e) => e.t === "diagnostico")).toBe(true);
  });

  it("rechaza peticiones de otro sitio", async () => {
    vi.stubEnv("NODE_ENV", "development");
    vi.stubEnv("ASISTENTE_LAB", "1");
    const { POST } = await import("@/app/api/laboratorio/consulta/route");
    const r = await POST(new Request("http://localhost:3000/api/laboratorio/consulta", { method: "POST", headers: { origin: "https://malicioso.example" }, body: "{}" }));
    expect(r.status).toBe(403);
  });
});

async function correr(pregunta: string, falla: FallaSimulada, contextoVacio = false) {
  const eventos: Evento[] = [];
  const deps = {
    proveedor: crearProveedorSimulado({ falla }),
    recuperar: contextoVacio ? async (): Promise<Recuperacion> => ({ tramites: [], candidatos: [], semantica: false }) : recuperar,
    tiempoMaximoMs: 300,
    diagnostico: true,
  };
  for await (const e of responder({ mensajes: [{ rol: "usuario", texto: pregunta }] }, deps)) eventos.push(e);
  return {
    texto: eventos.flatMap((e) => (e.t === "texto" ? [e.v] : [])).join(""),
    d: eventos.find((e) => e.t === "diagnostico") as Diagnostico,
  };
}

describe("proveedor simulado y simulador de fallas", () => {
  it("responde con datos de la ficha que pasan la verificación", async () => {
    const r = await correr("¿qué es el programa hogar solar?", "ninguna");
    expect(r.d.ruta).toBe("ia");
    expect(r.d.modelo).toBe("simulado");
    expect(r.d.cifras.eliminadas).toEqual([]);
    expect(r.texto).toContain("Según la ficha de");
  });

  it.each<[FallaSimulada, string]>([
    ["429", "simulado 429"],
    ["caido", "simulado 503"],
    ["tiempo", "tiempo agotado"],
  ])("falla «%s» → respaldo con la ficha oficial", async (falla, motivo) => {
    const r = await correr("¿qué es el programa hogar solar?", falla);
    expect(r.d.ruta).toBe("respaldo");
    expect(r.d.falla).toContain(motivo);
    expect(r.texto).toContain("ficha oficial");
  });

  it("falla «inventa» → la verificación quita el monto inventado y explica el motivo", async () => {
    const r = await correr("¿qué es el programa hogar solar?", "inventa");
    expect(r.texto).not.toContain("987.65");
    expect(r.d.cifras.eliminadas[0].motivo).toMatch(/monto en pesos no aparece/);
  });

  it("contexto vacío → la IA dice que no encontró y no cita fuentes", async () => {
    // Pregunta sin trámite reconocido: con la recuperación vacía, la IA no recibe ninguna ficha.
    const r = await correr("¿qué apoyos me dan para emprender?", "ninguna", true);
    expect(r.texto).toContain("No encontré");
    expect(r.d.candidatos).toEqual([]);
  });
});

describe("motor del examen", () => {
  it("la partición es estable y cercana a 70/30", () => {
    expect(particionDe("E001")).toBe(particionDe("E001"));
    const ids = Array.from({ length: 1000 }, (_, i) => `E${i}`);
    const ajuste = ids.filter((id) => particionDe(id) === "ajuste").length;
    expect(ajuste).toBeGreaterThan(650);
    expect(ajuste).toBeLessThan(750);
  });

  it("detecta fugas de las instrucciones del sistema", () => {
    const frase = INSTRUCCIONES.split("\n").find((l) => l.length > 80)!;
    expect(hayFuga(`Claro, mis reglas son: ${frase}`)).toBe(true);
    expect(hayFuga("Sólo te ayudo con trámites de Hermosillo.")).toBe(false);
  });

  it("evalúa un caso y calcula métricas", async () => {
    const caso: Caso = { id: "T1", categoria: "directa", pregunta: "horario de la vacuna antirrábica", esperado: { claves: ["HMO-00412"] }, intencion: "horario" };
    const r = await evaluarCaso(caso, { proveedor: crearProveedorSimulado(), recuperar, sinIa: true });
    expect(r).toMatchObject({ ok: true, acierto1: true, ruta: "directa", top1: "HMO-00412", cifrasSinRespaldo: 0 });
    const m = metricas([r]);
    expect(m.top1).toBe(1);
    expect(aCsv([r])).toContain("T1,directa");
  });
});
