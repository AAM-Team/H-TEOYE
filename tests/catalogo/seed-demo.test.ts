import { readFileSync } from "node:fs";
import { describe, expect, it } from "vitest";
import { leerCatalogo } from "../../prisma/catalogo/importar";
import { accionesDemo, USUARIO_MARCADOR } from "../../prisma/demo/acciones";
import { evaluacionesDemoDe } from "../../prisma/demo/generador";
import { construirSeedSql } from "../../prisma/demo/seed-sql";

const { plan } = leerCatalogo();
const tramites = plan.tramites.map((t) => ({ clave: t.clave, dependenciaSlug: t.dependenciaSlug, modalidad: t.modalidad, orden: t.orden }));
const sql = construirSeedSql({ tramites, dependencias: plan.dependencias.map((d) => ({ slug: d.slug })) });
const acciones = accionesDemo(plan.dependencias, tramites);

describe("seed.sql (datos demostrativos para Amplify)", () => {
  it("está al día con el catálogo (si falla: npm run db:seed-sql)", () => {
    expect(readFileSync("seed.sql", "utf8")).toBe(sql);
  });
  it("sólo tiene sentencias INSERT: nada de \\copy, \\i, borrados ni contraseñas", () => {
    const sentencias = sql
      .split("\n")
      .filter((l) => /^[A-Z]/.test(l) && !l.startsWith("--"))
      .map((l) => l.split(" ")[0]);
    expect(new Set(sentencias)).toEqual(new Set(["INSERT", "SELECT", "FROM", "JOIN", "WHERE", "ON", "VALUES"]));
    expect(sql).not.toMatch(/\\(copy|i|ir|include)\b/);
    expect(sql).not.toMatch(/bcrypt|\$2[aby]\$|\bDELETE\b|\bUPDATE\b|\bDROP\b|\bTRUNCATE\b/i);
    expect(sql.match(/ON CONFLICT DO NOTHING;/g)?.length).toBe(tramites.length + acciones.length);
  });
  it("no crea cuentas con acceso: la única cuenta es un marcador inactivo con un valor que no es un hash", () => {
    const usuarios = sql.match(/INSERT INTO "Usuario"[\s\S]*?ON CONFLICT[^;]*;/g) ?? [];
    expect(usuarios).toHaveLength(1);
    expect(usuarios[0]).toContain(USUARIO_MARCADOR.email);
    expect(usuarios[0]).toMatch(/, NULL, false, CURRENT_TIMESTAMP\)/); // sin dependencia, activo = false
    expect(USUARIO_MARCADOR.passwordHash).not.toMatch(/^\$2[aby]\$\d\d\$.{53}$/);
  });
  it("las acciones de mejora cubren todas las dependencias y los cuatro estados, publicadas y sin publicar", () => {
    expect(new Set(acciones.map((a) => a.dependenciaSlug)).size).toBe(plan.dependencias.length);
    expect(new Set(acciones.map((a) => a.estado))).toEqual(new Set(["PENDIENTE", "EN_REVISION", "EN_PROCESO", "CONCLUIDA"]));
    expect(acciones.some((a) => a.publicada)).toBe(true);
    expect(acciones.some((a) => !a.publicada)).toBe(true);
    for (const a of acciones) {
      expect(a.descripcion.startsWith("Ejemplo demostrativo:")).toBe(true);
      expect(a.validada).toBe(a.publicada); // nada se publica sin validar
      if (a.clave) expect(tramites.find((t) => t.clave === a.clave)?.dependenciaSlug).toBe(a.dependenciaSlug);
      if (a.estado === "PENDIENTE") expect(a.publicada).toBe(false);
    }
    expect(new Set(acciones.map((a) => a.id)).size).toBe(acciones.length);
  });
  it("todas las evaluaciones son demostrativas y tienen folio DEMO-", () => {
    expect(sql).not.toMatch(/false, false, \d/); // la columna esDemo siempre es true
    expect(sql.match(/, false, true, v\.creado::timestamp/g)?.length).toBe(tramites.length);
    for (const t of tramites) for (const e of evaluacionesDemoDe(t)) expect(e.folio).toMatch(/^DEMO-\d{5}-\d{3}$/);
  });
  it("cubre los trámites y las dependencias del catálogo, con algunos bajo la muestra mínima", () => {
    const porTramite = tramites.map((t) => ({ t, n: evaluacionesDemoDe(t).length }));
    expect(porTramite.every((x) => x.n >= 2)).toBe(true);
    expect(new Set(porTramite.map((x) => x.t.dependenciaSlug)).size).toBe(plan.dependencias.length);
    expect(porTramite.filter((x) => x.n < 5).length).toBeGreaterThan(5);
    expect(porTramite.filter((x) => x.n >= 5).length).toBeGreaterThan(100);
  });
  it("es determinista y sus valores son válidos", () => {
    const t = tramites[10];
    expect(evaluacionesDemoDe(t)).toEqual(evaluacionesDemoDe(t));
    for (const e of tramites.flatMap(evaluacionesDemoDe)) {
      for (const v of [e.trato, e.claridad, e.facilidad, e.rapidez, e.satisfaccion]) {
        expect(v).toBeGreaterThanOrEqual(1);
        expect(v).toBeLessThanOrEqual(5);
      }
      expect(e.problemas).not.toContain("OTRO");
    }
  });
});
