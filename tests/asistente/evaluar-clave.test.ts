import { beforeEach, describe, expect, it, vi } from "vitest";

const resolver = vi.fn();
vi.mock("@/lib/catalogo/resolver", () => ({ resolverTramitePorClave: (c: string) => resolver(c) }));

const { GET } = await import("@/app/(portal)/evaluar/clave/[clave]/route");
const pedir = async (ruta: string, clave: string) => {
  const r = await GET(new Request(`http://localhost:3000${ruta}`), { params: Promise.resolve({ clave }) } as never);
  return { status: r.status, location: r.headers.get("location") };
};

describe("/evaluar/clave/[clave]", () => {
  beforeEach(() => resolver.mockReset());

  it("conserva ?pago=si para dejar marcada la pregunta del pago no oficial", async () => {
    resolver.mockResolvedValue({ id: "abc123", clave: "HMO-00137", esAlias: false });
    expect(await pedir("/evaluar/clave/HMO-00137?pago=si", "HMO-00137")).toEqual({ status: 307, location: "/evaluar/abc123?pago=si" });
  });

  it("con una clave anterior también conserva ?pago=si en la redirección permanente", async () => {
    resolver.mockResolvedValue({ id: "abc123", clave: "HMO-00061", esAlias: true });
    const r = await pedir("/evaluar/clave/agua-tarifa-social?pago=si", "agua-tarifa-social");
    expect(r.status).toBe(308);
    expect(r.location).toBe("/evaluar/clave/HMO-00061?pago=si");
  });

  it("descarta cualquier otro parámetro o valor", async () => {
    resolver.mockResolvedValue({ id: "abc123", clave: "HMO-00137", esAlias: false });
    expect((await pedir("/evaluar/clave/HMO-00137?pago=no&x=1", "HMO-00137")).location).toBe("/evaluar/abc123");
  });
});
