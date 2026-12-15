import { describe, expect, it } from "vitest";
import { buscarBM25, tramiteDe } from "@/lib/asistente/busqueda";
import { TRAMITES, fuenteDe, tramitePorClave, type Tramite } from "@/lib/asistente/catalogo";
import type { Evento } from "@/lib/asistente/eventos";
import { DOCUMENTOS_LEGALES, SIN_FUENTE_OFICIAL, documentosCitados, fundamentoDe } from "@/lib/asistente/fundamento";
import { detectarIntenciones } from "@/lib/asistente/intenciones";
import { crearProveedorSimulado } from "@/lib/asistente/llm/mock";
import { responder } from "@/lib/asistente/responder";

const SITIOS_OFICIALES = /^https:\/\/([a-z0-9-]+\.)*(hermosillo\.gob\.mx|congresoson\.gob\.mx|sonora\.gob\.mx|gob\.mx)\//;

describe("data/corpus-legal.json", () => {
  it("cada documento viene de un sitio oficial, con fecha, páginas, huella y un patrón válido", () => {
    const ids = new Set<string>();
    for (const d of DOCUMENTOS_LEGALES) {
      expect(ids.has(d.id)).toBe(false);
      ids.add(d.id);
      expect(d.url).toMatch(SITIOS_OFICIALES);
      expect(d.verificado).toMatch(/^\d{4}-\d{2}-\d{2}$/);
      expect(d.ultimaReforma === null || /^\d{4}-\d{2}-\d{2}$/.test(d.ultimaReforma)).toBe(true);
      expect(d.paginas).toBeGreaterThan(0);
      expect(d.sha256).toMatch(/^[0-9a-f]{16}$/);
      expect(() => new RegExp(d.patron)).not.toThrow();
    }
  });
  it("documenta lo que no tiene fuente oficial", () => {
    expect(SIN_FUENTE_OFICIAL.length).toBeGreaterThan(0);
    for (const s of SIN_FUENTE_OFICIAL) expect(s.motivo.length).toBeGreaterThan(10);
  });
  it("cada documento lo cita al menos un trámite del catálogo", () => {
    for (const d of DOCUMENTOS_LEGALES) {
      expect(TRAMITES.some((t) => documentosCitados(`${t.fundamento ?? ""} ${t.fundamentoCobro ?? ""}`).some((x) => x.id === d.id)), d.id).toBe(true);
    }
  });
});

describe("fundamento de un trámite", () => {
  it("usa el texto del portal y enlaza sólo documentos que cita", () => {
    const t = tramitePorClave("HMO-00455")!;
    const f = fundamentoDe(t)!;
    expect(f.texto).toContain("REGLAMENTO DE TRANSITO MUNICIPAL");
    expect(f.documentos.map((d) => d.id)).toContain("reglamento-transito");
    expect(fuenteDe(t).fundamento?.texto).toBe(f.texto);
  });
  it("una Ley de Ingresos de otro año no se enlaza con la de 2026", () => {
    expect(documentosCitados("LEY DE INGRESOS Y PRESUPUESTO DE INGRESOS PARA EL EJERCICIO FISCAL 2024").map((d) => d.id)).not.toContain("ley-ingresos-2026");
    expect(documentosCitados("Ley de Ingresos y Presupuesto de Ingresos para el ejercicio fiscal 2026").map((d) => d.id)).toContain("ley-ingresos-2026");
  });
  it("sin fundamento publicado devuelve null", () => {
    expect(fundamentoDe({ fundamento: "" })).toBeNull();
    expect(fundamentoDe({ fundamento: "N/A" })).toBeNull();
  });
  it("detecta la pregunta por el fundamento", () => {
    expect(detectarIntenciones("¿en qué ley se basa este cobro?")).toContain("fundamento");
    expect(detectarIntenciones("fundamento legal del permiso")).toContain("fundamento");
    expect(detectarIntenciones("cuánto cuesta")).not.toContain("fundamento");
  });
  it("Sol responde el fundamento sin IA, con el documento oficial", async () => {
    const eventos: Evento[] = [];
    const recuperar = async (q: string) => ({ tramites: buscarBM25(q, 5).map(tramiteDe) as Tramite[], candidatos: [], semantica: false });
    for await (const e of responder({ mensajes: [{ rol: "usuario", texto: "fundamento legal del permiso de carga y descarga" }] }, { proveedor: crearProveedorSimulado(), recuperar, sinIa: true })) eventos.push(e);
    const texto = eventos.flatMap((e) => (e.t === "texto" ? [e.v] : [])).join("");
    expect((eventos.find((e) => e.t === "meta") as Extract<Evento, { t: "meta" }>).modo).toBe("directa");
    expect(texto).toContain("**Fundamento legal** (como lo publica el portal)");
    expect(texto).toContain("(https://pmt.hermosillo.gob.mx/uploads/REGLAMENTO%20DE%20TRANSITO%20MUNICIPAL.pdf)");
  });
});
