// @vitest-environment jsdom
import { cleanup, render, screen } from "@testing-library/react";
import { afterEach, describe, expect, it, vi } from "vitest";

vi.mock("@/app/(portal)/evaluar/acciones", () => ({ enviarEvaluacion: vi.fn() }));
const { FormularioEncuesta } = await import("@/components/encuesta/formulario-encuesta");

afterEach(cleanup);

const preguntaPago = () => screen.getByRole("group", { name: /pago no oficial/ });

describe("encuesta: pregunta del pago no oficial", () => {
  it("llega marcada en «Sí» desde el asistente (?pago=si) y se puede cambiar", () => {
    render(<FormularioEncuesta tramiteId="t1" modalidad="PRESENCIAL" pagoInicial="si" />);
    const grupo = preguntaPago();
    expect(grupo.querySelector<HTMLInputElement>('input[value="si"]')!.checked).toBe(true);
    expect(grupo.querySelector<HTMLInputElement>('input[value="no"]')!.disabled).toBe(false);
  });
  it("sin el parámetro no hay nada marcado", () => {
    render(<FormularioEncuesta tramiteId="t1" modalidad="PRESENCIAL" />);
    expect(preguntaPago().querySelector("input:checked")).toBeNull();
  });
});
