import { describe, expect, it } from "vitest";
import { GET } from "@/app/api/mis-tramites/[clave]/route";
import manifest from "@/app/manifest";
import {
  CLAVE_ALMACEN,
  agregarTramite,
  enlaceWhatsApp,
  guardarMisTramites,
  leerMisTramites,
  marcarRequisito,
  quitarTramite,
  textoParaCompartir,
  type TramiteGuardado,
} from "@/lib/mis-tramites/almacen";

function memoria(inicial: Record<string, string> = {}, { lleno = false } = {}) {
  const datos = new Map(Object.entries(inicial));
  return {
    getItem: (k: string) => datos.get(k) ?? null,
    setItem: (k: string, v: string) => {
      if (lleno) throw new DOMException("lleno", "QuotaExceededError");
      datos.set(k, v);
    },
    removeItem: (k: string) => void datos.delete(k),
    datos,
  };
}

const tramite = (clave = "HMO-00455", reqs = ["Solicitud", "Identificación oficial"]): TramiteGuardado => ({
  clave,
  nombre: "Permiso para maniobra de carga y descarga",
  dependencia: "Tránsito",
  enlaceOficial: "https://tramites.hermosillo.gob.mx/?search=X",
  evaluar: `/evaluar/clave/${clave}`,
  consultado: "15 de diciembre de 2026",
  agregado: "2026-12-15T00:00:00.000Z",
  requisitos: reqs.map((texto) => ({ texto, hecho: false })),
});

describe("Mis trámites en el dispositivo", () => {
  it("guarda y lee la lista con su versión", () => {
    const m = memoria();
    expect(guardarMisTramites([tramite()], m).ok).toBe(true);
    expect(JSON.parse(m.datos.get(CLAVE_ALMACEN)!).version).toBe(1);
    expect(leerMisTramites(m)).toEqual({ ok: true, valor: [tramite()] });
  });
  it("datos dañados o de otra versión no rompen la página", () => {
    expect(leerMisTramites(memoria({ [CLAVE_ALMACEN]: "{no es json" }))).toEqual({ ok: true, valor: [] });
    expect(leerMisTramites(memoria({ [CLAVE_ALMACEN]: JSON.stringify({ version: 99, tramites: [tramite()] }) }))).toEqual({ ok: true, valor: [] });
    const raro = JSON.stringify({ version: 1, tramites: [tramite(), { clave: "<script>", requisitos: [] }] });
    expect(leerMisTramites(memoria({ [CLAVE_ALMACEN]: raro })).ok && leerMisTramites(memoria({ [CLAVE_ALMACEN]: raro }))).toMatchObject({ valor: [tramite()] });
  });
  it("si el almacenamiento está lleno o no existe, lo dice sin lanzar errores", () => {
    expect(guardarMisTramites([tramite()], memoria({}, { lleno: true }))).toMatchObject({ ok: false });
    expect(guardarMisTramites([tramite()], null)).toMatchObject({ ok: false });
    expect(leerMisTramites(null)).toMatchObject({ ok: false });
  });
  it("al actualizar un trámite conserva lo marcado de los requisitos que no cambiaron", () => {
    let lista = agregarTramite([], tramite());
    lista = marcarRequisito(lista, "HMO-00455", 1, true);
    lista = agregarTramite(lista, tramite("HMO-00455", ["Solicitud nueva", "Identificación oficial"]));
    expect(lista[0].requisitos).toEqual([
      { texto: "Solicitud nueva", hecho: false },
      { texto: "Identificación oficial", hecho: true },
    ]);
    expect(quitarTramite(lista, "HMO-00455")).toEqual([]);
  });
  it("el texto para compartir sólo lleva datos públicos y abre WhatsApp", () => {
    const texto = textoParaCompartir(marcarRequisito([tramite()], "HMO-00455", 0, true), "https://hteoye.example");
    expect(texto).toContain("✅ Solicitud");
    expect(texto).toContain("⬜ Identificación oficial");
    expect(enlaceWhatsApp(texto)).toMatch(/^https:\/\/wa\.me\/\?text=/);
  });
});

describe("API de Mis trámites", () => {
  const pedir = (clave: string) => GET(new Request(`http://localhost/api/mis-tramites/${clave}`), { params: Promise.resolve({ clave }) } as never);
  it("devuelve los requisitos públicos del trámite", async () => {
    const r = await pedir("HMO-00455");
    expect(r.status).toBe(200);
    const d = await r.json();
    expect(d).toMatchObject({ clave: "HMO-00455", evaluar: "/evaluar/clave/HMO-00455" });
    expect(d.requisitos.length).toBeGreaterThan(0);
  });
  it("una clave inválida da 404", async () => {
    expect((await pedir("../../etc")).status).toBe(404);
    expect((await pedir("HMO-99999")).status).toBe(404);
  });
});

describe("manifiesto de la app", () => {
  it("es instalable: nombre, inicio, standalone e íconos de 192 y 512 (uno maskable)", () => {
    const m = manifest();
    expect(m).toMatchObject({ short_name: "H-TEOYE", start_url: "/", display: "standalone", lang: "es-MX" });
    expect(m.icons?.map((i) => i.sizes)).toEqual(expect.arrayContaining(["192x192", "512x512"]));
    expect(m.icons?.some((i) => i.purpose === "maskable")).toBe(true);
  });
});
