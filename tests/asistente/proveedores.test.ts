import { afterEach, describe, expect, it, vi } from "vitest";
import { crearDependencias } from "@/lib/asistente/configuracion";
import { PROVEEDORES, proveedorActivo } from "@/lib/asistente/llm";
import { aMensajesConverse, proveedorBedrock } from "@/lib/asistente/llm/bedrock";

afterEach(() => vi.unstubAllEnvs());

describe("proveedores de IA", () => {
  it("Gemini es el activo por omisión; Bedrock está registrado pero no activo", () => {
    vi.stubEnv("ASISTENTE_PROVEEDOR", "");
    expect(proveedorActivo().nombre).toBe("gemini");
    expect(PROVEEDORES.bedrock.nombre).toBe("bedrock");
  });
  it("ambos cumplen la misma interfaz", () => {
    for (const p of [PROVEEDORES.gemini, PROVEEDORES.bedrock]) {
      expect(typeof p.configurado).toBe("function");
      expect(typeof p.generarTexto).toBe("function");
      expect(typeof p.extraerDeArchivo).toBe("function");
    }
  });
  it("Bedrock sólo se considera configurado con modelo y región", () => {
    vi.stubEnv("ASISTENTE_BEDROCK_MODELO", "");
    vi.stubEnv("AWS_REGION", "us-east-1");
    expect(proveedorBedrock.configurado()).toBe(false);
    vi.stubEnv("ASISTENTE_BEDROCK_MODELO", "us.modelo-de-prueba");
    expect(proveedorBedrock.configurado()).toBe(true);
  });
  it("el examen puede elegir el proveedor y avisa qué credenciales faltan", () => {
    vi.stubEnv("ASISTENTE_BEDROCK_MODELO", "");
    expect(() => crearDependencias({ modo: "ia", proveedor: "bedrock" })).toThrow(/ASISTENTE_BEDROCK_MODELO/);
    vi.stubEnv("ASISTENTE_BEDROCK_MODELO", "us.modelo-de-prueba");
    vi.stubEnv("AWS_REGION", "us-east-1");
    expect(crearDependencias({ modo: "ia", proveedor: "bedrock" }).proveedor.nombre).toBe("bedrock");
  });
});

describe("mensajes para Converse", () => {
  it("empieza con la persona usuaria y une turnos consecutivos del mismo rol", () => {
    const m = aMensajesConverse([
      { rol: "asistente", texto: "bienvenida" },
      { rol: "usuario", texto: "a" },
      { rol: "usuario", texto: "b" },
      { rol: "asistente", texto: "c" },
      { rol: "usuario", texto: "d" },
    ]);
    expect(m.map((x) => x.role)).toEqual(["user", "assistant", "user"]);
    expect(m[0].content?.[0]?.text).toBe("a\n\nb");
  });
});
