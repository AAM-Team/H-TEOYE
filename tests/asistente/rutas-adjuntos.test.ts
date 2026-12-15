import sharp from "sharp";
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";

/**
 * Rutas /api/asistente/archivo, /voz y /capacidades con el proveedor simulado (sin red).
 * Se comprueba que el archivo y el audio se procesan sólo en memoria: no se escribe en disco ni en la base de
 * datos (lo único que se toca son los contadores anónimos de límite de uso, simulados aquí).
 */

const escrituras: string[] = [];
type Cupo = { permitido: true; restantes: number } | { permitido: false; reintentarEnS: number };
const cupo = vi.fn<(ambito: string, ...resto: unknown[]) => Promise<Cupo>>(async () => ({ permitido: true, restantes: 1 }));

vi.mock("@/lib/limite-compartido", () => ({ consumirCupoCompartido: (ambito: string, ...resto: unknown[]) => cupo(ambito, ...resto) }));
vi.mock("@/lib/prisma", () => ({
  prisma: new Proxy({}, { get: (_o, p) => { escrituras.push(`prisma.${String(p)}`); throw new Error("La base de datos no debe usarse"); } }),
}));
vi.mock("node:fs", async (original) => {
  const real = await original<typeof import("node:fs")>();
  const espia = (n: string) => (...a: unknown[]) => (escrituras.push(`fs.${n}`), (real as unknown as Record<string, (...x: unknown[]) => unknown>)[n](...a));
  return { ...real, default: real, writeFileSync: espia("writeFileSync"), appendFileSync: espia("appendFileSync"), createWriteStream: espia("createWriteStream"), writeFile: espia("writeFile") };
});
vi.mock("node:fs/promises", async (original) => {
  const real = await original<typeof import("node:fs/promises")>();
  const espia = (n: string) => (...a: unknown[]) => (escrituras.push(`fs/promises.${n}`), (real as unknown as Record<string, (...x: unknown[]) => unknown>)[n](...a));
  return { ...real, default: real, writeFile: espia("writeFile"), appendFile: espia("appendFile") };
});

const ORIGEN = "http://localhost:3000";
const peticion = (ruta: string, cuerpo: BodyInit | null, tipo: string, extra: Record<string, string> = {}) =>
  new Request(`${ORIGEN}${ruta}`, { method: "POST", body: cuerpo, headers: { origin: ORIGEN, "x-hteoye-asistente": "1", "content-type": tipo, ...extra } });

async function eventos(r: Response) {
  return (await r.text())
    .trim()
    .split("\n")
    .filter(Boolean)
    .map((l) => JSON.parse(l) as { t: string; v?: string });
}

/** Una imagen real con metadatos EXIF (para comprobar que se quitan). */
async function imagenConExif() {
  return new Uint8Array(
    await sharp({ create: { width: 64, height: 48, channels: 3, background: "#ffffff" } })
      .jpeg()
      .withExif({ IFD0: { Artist: "Persona de prueba", ImageDescription: "GPS 29.07,-110.95" } })
      .toBuffer(),
  );
}

beforeEach(() => {
  escrituras.length = 0;
  cupo.mockClear();
  cupo.mockImplementation(async () => ({ permitido: true, restantes: 1 }));
  vi.stubEnv("ASISTENTE_PROVEEDOR", "simulado");
  vi.stubEnv("ASISTENTE_ARCHIVOS", "1");
  vi.stubEnv("ASISTENTE_VOZ", "1");
});
afterEach(() => vi.unstubAllEnvs());

describe("/api/asistente/archivo", () => {
  it("responde 404 si la función está apagada", async () => {
    vi.stubEnv("ASISTENTE_ARCHIVOS", "0");
    const { POST } = await import("@/app/api/asistente/archivo/route");
    expect((await POST(peticion("/api/asistente/archivo", await imagenConExif(), "image/jpeg"))).status).toBe(404);
  });

  it("rechaza otro origen", async () => {
    const { POST } = await import("@/app/api/asistente/archivo/route");
    expect((await POST(peticion("/api/asistente/archivo", await imagenConExif(), "image/jpeg", { origin: "https://malicioso.example" }))).status).toBe(403);
  });

  it.each([
    ["tipo inválido", new TextEncoder().encode("GIF89a" + "x".repeat(40)), "image/gif", 415],
    ["firma falsa", new Uint8Array([0x89, 0x50, 0x4e, 0x47, 0x0d, 0x0a, 0x1a, 0x0a, ...new Array(40).fill(1)]), "application/pdf", 415],
    ["PDF cifrado", new TextEncoder().encode("%PDF-1.7\n<< /Type /Page >>\ntrailer << /Encrypt 3 0 R >>\n%%EOF"), "application/pdf", 422],
    ["imagen dañada", new Uint8Array([0x89, 0x50, 0x4e, 0x47, 0x0d, 0x0a, 0x1a, 0x0a, ...new Array(64).fill(7)]), "image/png", 422],
  ])("%s → %i", async (_caso, cuerpo, tipo, estado) => {
    const { POST } = await import("@/app/api/asistente/archivo/route");
    const r = await POST(peticion("/api/asistente/archivo", cuerpo, tipo));
    expect(r.status).toBe(estado);
    expect(escrituras).toEqual([]);
  });

  it("rechaza un archivo grande sin leerlo completo", async () => {
    vi.stubEnv("ASISTENTE_ARCHIVOS_MB", "1");
    const { POST } = await import("@/app/api/asistente/archivo/route");
    const r = await POST(peticion("/api/asistente/archivo", new Uint8Array(1024 * 1024 + 10), "image/jpeg"));
    expect(r.status).toBe(413);
  });

  it("aplica los límites de archivos (más estrictos que los de texto)", async () => {
    cupo.mockImplementation(async () => ({ permitido: false, reintentarEnS: 600 }));
    const { POST } = await import("@/app/api/asistente/archivo/route");
    const r = await POST(peticion("/api/asistente/archivo", await imagenConExif(), "image/jpeg"));
    expect(r.status).toBe(429);
    expect(r.headers.get("retry-after")).toBe("600");
    const ambitos = cupo.mock.calls.map((c) => c[0]);
    expect(ambitos).toEqual(expect.arrayContaining(["archivo-hora", "archivo-dia", "archivo-global"]));
    const { LIMITES_ARCHIVO } = await import("@/app/api/asistente/comun");
    expect(LIMITES_ARCHIVO.find((l) => l.ambito === "archivo-hora")!.maximo).toBeLessThan(60);
  });

  it("procesa una imagen real en memoria, le quita el EXIF y no escribe en disco ni en la base de datos", async () => {
    const { POST } = await import("@/app/api/asistente/archivo/route");
    const llm = await import("@/lib/asistente/llm");
    const p = llm.proveedorActivo();
    let recibido: Uint8Array | null = null;
    const original = p.extraerDeArchivo;
    p.extraerDeArchivo = async (a) => ((recibido = a.bytes), JSON.stringify({ tipo: "ilegible", tramite: null, conceptos: [], total: null }));
    try {
      const entrada = await imagenConExif();
      expect((await sharp(entrada).metadata()).exif).toBeDefined();
      const r = await POST(peticion("/api/asistente/archivo", entrada, "image/jpeg"));
      expect(r.status).toBe(200);
      const ev = await eventos(r);
      expect(ev.map((e) => e.v ?? "").join("")).toMatch(/No pude leer texto/);
      expect(recibido).not.toBeNull();
      expect((await sharp(recibido!).metadata()).exif).toBeUndefined();
      expect(escrituras).toEqual([]);
    } finally {
      p.extraerDeArchivo = original;
    }
  });
});

describe("/api/asistente/voz", () => {
  const audio = new Uint8Array([0x1a, 0x45, 0xdf, 0xa3, ...new Array(64).fill(0)]);

  it("responde 404 si la voz está apagada", async () => {
    vi.stubEnv("ASISTENTE_VOZ", "0");
    const { POST } = await import("@/app/api/asistente/voz/route");
    expect((await POST(peticion("/api/asistente/voz", audio, "audio/webm"))).status).toBe(404);
  });

  it("rechaza contenido que no es audio", async () => {
    const { POST } = await import("@/app/api/asistente/voz/route");
    expect((await POST(peticion("/api/asistente/voz", new Uint8Array([0x89, 0x50, 0x4e, 0x47, 0x0d, 0x0a, 0x1a, 0x0a, ...new Array(20).fill(0)]), "audio/webm"))).status).toBe(415);
  });

  it("transcribe en memoria, tacha datos personales y aplica sus propios límites", async () => {
    const { POST } = await import("@/app/api/asistente/voz/route");
    const p = (await import("@/lib/asistente/llm")).proveedorActivo();
    const original = p.transcribir;
    p.transcribir = async () => "mi CURP es GODE561231HSRNRL09, ¿qué requisitos piden?";
    try {
      const r = await POST(peticion("/api/asistente/voz", audio, "audio/webm;codecs=opus"));
      expect(r.status).toBe(200);
      const j = (await r.json()) as { texto: string };
      expect(j.texto).toContain("[dato removido]");
      expect(j.texto).not.toContain("GODE561231HSRNRL09");
      expect(cupo.mock.calls.map((c) => c[0])).toEqual(expect.arrayContaining(["voz-hora", "voz-dia", "voz-global"]));
      expect(escrituras).toEqual([]);
    } finally {
      p.transcribir = original;
    }
  });
});

describe("/api/asistente/capacidades", () => {
  it("informa qué está encendido", async () => {
    const { GET } = await import("@/app/api/asistente/capacidades/route");
    expect(await GET().json()).toMatchObject({ voz: true, transcripcion: true, archivos: true, maxArchivoBytes: 5 * 1024 * 1024, maxAudioSegundos: 30 });
    vi.stubEnv("ASISTENTE_VOZ", "0");
    vi.stubEnv("ASISTENTE_ARCHIVOS", "0");
    expect(await GET().json()).toMatchObject({ voz: false, transcripcion: false, archivos: false });
  });
});

describe("control de la prueba", () => {
  it("el espía sí detecta una escritura en disco (si no, «no escribe nada» no probaría nada)", async () => {
    const fs = await import("node:fs");
    const os = await import("node:os");
    const path = await import("node:path");
    const ruta = path.join(os.tmpdir(), `hteoye-espia-${process.pid}.txt`);
    fs.writeFileSync(ruta, "x");
    fs.rmSync(ruta, { force: true });
    expect(escrituras).toContain("fs.writeFileSync");
  });
});
