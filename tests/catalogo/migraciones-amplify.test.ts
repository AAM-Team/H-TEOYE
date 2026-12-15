import { existsSync, readFileSync, readdirSync } from "node:fs";
import { describe, expect, it } from "vitest";
import { migracionesEsperadas } from "../../scripts/migraciones-amplify.mjs";

describe("migrations/ para AWS Amplify", () => {
  const esperadas = migracionesEsperadas() as { archivo: string; sql: string }[];
  it("está al día con prisma/migrations (si falla: npm run db:amplify)", () => {
    for (const m of esperadas) {
      expect(existsSync(`migrations/${m.archivo}`), m.archivo).toBe(true);
      expect(readFileSync(`migrations/${m.archivo}`, "utf8"), m.archivo).toBe(m.sql);
    }
    expect(readdirSync("migrations").filter((f) => f.endsWith(".sql")).sort()).toEqual(esperadas.map((m) => m.archivo));
  });
  it("cada nombre tiene el formato que acepta Amplify y no crea esquemas", () => {
    for (const m of esperadas) {
      expect(m.archivo).toMatch(/^\d{14}_[a-z0-9_]+\.sql$/);
      expect(m.sql).not.toMatch(/CREATE SCHEMA/i);
      expect(m.sql).not.toMatch(/^\s*COMMIT\s*;/im);
    }
  });
  it("la última migración activa RLS sin dar permisos a la API pública", () => {
    const todo = esperadas.map((m) => m.sql).join("\n");
    expect(todo).toMatch(/ENABLE ROW LEVEL SECURITY/);
    expect(todo).not.toMatch(/GRANT .* TO (anon|authenticated)/i);
  });
});
