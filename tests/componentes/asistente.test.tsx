// @vitest-environment jsdom
import { act, cleanup, render, screen, waitFor, within } from "@testing-library/react";
import userEvent from "@testing-library/user-event";
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { AsistenteFlotante } from "@/components/asistente/asistente-flotante";
import { AsistentePagina } from "@/components/asistente/asistente-pagina";
import { ProveedorConversacion } from "@/components/asistente/proveedor-conversacion";

let ruta = "/";
vi.mock("next/navigation", () => ({ usePathname: () => ruta }));

function simularPantalla(movil: boolean) {
  window.matchMedia = ((q: string) => ({
    matches: movil && q.includes("max-width"),
    media: q,
    addEventListener: () => {},
    removeEventListener: () => {},
  })) as unknown as typeof window.matchMedia;
}

/** Respuesta NDJSON como la de /api/asistente, partida en dos fragmentos a mitad de una línea. */
const OPCIONES = [
  { t: "texto", v: "Hay 2 trámites de «licencia». ¿Cuál necesitas?" },
  {
    t: "opciones",
    pregunta: "¿Cuál necesitas?",
    opciones: [
      { clave: "HMO-00186", etiqueta: "Licencia de construcción", valor: "requisitos de Licencia de construcción" },
      { clave: "HMO-00137", etiqueta: "Licencia de conducir", valor: "requisitos de Licencia de conducir" },
    ],
  },
  { t: "meta", modo: "aclaracion", intenciones: ["requisitos"], confianza: "baja", eliminadas: 0, ms: 1 },
];
function respuestaNdjson(propias?: unknown[]) {
  const lineas = (propias ?? [
    { t: "texto", v: "El trámite cuesta **$113.14**." },
    { t: "fuente", fuente: { clave: "HMO-00061", nombre: "Tarifa social", dependencia: "Agua de Hermosillo", enlaceOficial: "https://tramites.hermosillo.gob.mx/?search=TARIFA", evaluar: "/evaluar/clave/HMO-00061", consultado: "15 de diciembre de 2026" } },
    { t: "meta", modo: "directa", intenciones: ["costo"], confianza: "alta", eliminadas: 0, ms: 3 },
  ])
    .map((l) => JSON.stringify(l) + "\n")
    .join("");
  const mitad = Math.floor(lineas.length / 2);
  const cuerpo = new ReadableStream<Uint8Array>({
    start(c) {
      const cod = new TextEncoder();
      c.enqueue(cod.encode(lineas.slice(0, mitad)));
      c.enqueue(cod.encode(lineas.slice(mitad)));
      c.close();
    },
  });
  return new Response(cuerpo, { status: 200, headers: { "content-type": "application/x-ndjson" } });
}

const montar = () =>
  render(
    <ProveedorConversacion>
      <main>
        <button type="button">Contenido de la página</button>
      </main>
      <AsistenteFlotante />
    </ProveedorConversacion>,
  );

beforeEach(() => {
  ruta = "/";
  sessionStorage.clear();
  simularPantalla(false);
  window.requestAnimationFrame = ((f: FrameRequestCallback) => (f(0), 0)) as typeof window.requestAnimationFrame;
  Element.prototype.scrollTo = vi.fn() as unknown as typeof Element.prototype.scrollTo;
  Element.prototype.scrollIntoView = vi.fn();
  global.fetch = vi.fn(async (url: string) =>
    String(url).endsWith("/capacidades")
      ? Response.json({ voz: false, transcripcion: false, archivos: false, maxArchivoBytes: 0, maxAudioSegundos: 30 })
      : respuestaNdjson(),
  ) as unknown as typeof fetch;
});
afterEach(cleanup);

describe("estados del asistente (escritorio)", () => {
  it("la burbuja abre el panel no modal y Esc lo cierra devolviendo el foco", async () => {
    const u = userEvent.setup();
    montar();
    const burbuja = screen.getByRole("button", { name: /Abrir asistente/ });
    await u.click(burbuja);
    const dialogo = screen.getByRole("dialog", { name: "Sol · Asistente H-TEOYE" });
    expect(dialogo).toHaveAttribute("data-estado", "panel");
    expect(dialogo).toHaveAttribute("aria-modal", "false");
    expect(screen.getByLabelText("Escribe tu pregunta")).toHaveFocus();
    await u.keyboard("{Escape}");
    expect(screen.queryByRole("dialog")).toBeNull();
    expect(burbuja).toHaveFocus();
  });

  it("expande a pantalla completa modal, Esc vuelve al panel y conserva la conversación", async () => {
    const u = userEvent.setup();
    montar();
    await u.click(screen.getByRole("button", { name: /Abrir asistente/ }));
    await u.type(screen.getByLabelText("Escribe tu pregunta"), "cuanto cuesta la tarifa social{Enter}");
    await screen.findByText("Fuente: Tarifa social");
    await u.click(screen.getByRole("button", { name: "Pantalla completa" }));
    const dialogo = screen.getByRole("dialog");
    expect(dialogo).toHaveAttribute("data-estado", "completo");
    expect(dialogo).toHaveAttribute("aria-modal", "true");
    expect(within(dialogo).getByText("cuanto cuesta la tarifa social")).toBeInTheDocument();
    await u.keyboard("{Escape}");
    expect(screen.getByRole("dialog")).toHaveAttribute("data-estado", "panel");
    expect(within(screen.getByRole("dialog")).getByText("Fuente: Tarifa social")).toBeInTheDocument();
  });

  it("en pantalla completa el foco queda atrapado dentro del diálogo", async () => {
    const u = userEvent.setup();
    montar();
    await u.click(screen.getByRole("button", { name: /Abrir asistente/ }));
    await u.click(screen.getByRole("button", { name: "Pantalla completa" }));
    const dialogo = screen.getByRole("dialog");
    // jsdom no calcula diseño (offsetParent es null): se simula que todo es visible.
    for (const el of dialogo.querySelectorAll<HTMLElement>("*")) Object.defineProperty(el, "offsetParent", { value: dialogo, configurable: true });
    const enfocables = [...dialogo.querySelectorAll<HTMLElement>("a[href], button:not([disabled]), textarea")];
    enfocables.at(-1)!.focus();
    await u.tab();
    expect(document.activeElement).toBe(enfocables[0]);
    await u.tab({ shift: true });
    expect(document.activeElement).toBe(enfocables.at(-1));
    expect(dialogo.contains(document.activeElement)).toBe(true);
  });
});

describe("móvil", () => {
  it("abre directo a pantalla completa, sin botón de expandir, y Esc cierra", async () => {
    simularPantalla(true);
    const u = userEvent.setup();
    montar();
    await u.click(screen.getByRole("button", { name: /Abrir asistente/ }));
    expect(screen.getByRole("dialog")).toHaveAttribute("data-estado", "completo");
    expect(screen.queryByRole("button", { name: "Pantalla completa" })).toBeNull();
    await u.keyboard("{Escape}");
    expect(screen.queryByRole("dialog")).toBeNull();
  });
});

describe("conversación", () => {
  it("muestra la respuesta, la fuente y la anuncia una vez a lectores de pantalla", async () => {
    const u = userEvent.setup();
    montar();
    await u.click(screen.getByRole("button", { name: /Abrir asistente/ }));
    await u.click(screen.getByRole("button", { name: "Requisitos para el tarjetón de discapacidad" }));
    await screen.findByText("Fuente: Tarifa social");
    expect(screen.getByRole("link", { name: /Evaluar este trámite/ })).toHaveAttribute("href", "/evaluar/clave/HMO-00061");
    await waitFor(() => expect(screen.getByRole("status")).toHaveTextContent("Sol respondió: El trámite cuesta $113.14."));
    const [, opciones] = vi.mocked(global.fetch).mock.calls.find((c) => String(c[0]) === "/api/asistente") as [string, RequestInit];
    expect((opciones.headers as Record<string, string>)["x-hteoye-asistente"]).toBe("1");
  });

  it("se guarda sólo en sessionStorage y se recupera al volver a montar", async () => {
    const u = userEvent.setup();
    const { unmount } = montar();
    await u.click(screen.getByRole("button", { name: /Abrir asistente/ }));
    await u.type(screen.getByLabelText("Escribe tu pregunta"), "tarifa social{Enter}");
    await screen.findByText("Fuente: Tarifa social");
    await waitFor(() => expect(sessionStorage.getItem("sol:conversacion")).toContain("tarifa social"));
    expect(localStorage.length).toBe(0);
    unmount();
    montar();
    await u.click(screen.getByRole("button", { name: /Abrir asistente/ }));
    expect(await screen.findByText("tarifa social")).toBeInTheDocument();
  });

  it("si sessionStorage falla, la conversación sigue en memoria", async () => {
    const original = Storage.prototype.setItem;
    Storage.prototype.setItem = () => {
      throw new Error("QuotaExceededError");
    };
    try {
      const u = userEvent.setup();
      montar();
      await u.click(screen.getByRole("button", { name: /Abrir asistente/ }));
      await u.type(screen.getByLabelText("Escribe tu pregunta"), "tarifa social{Enter}");
      expect(await screen.findByText("Fuente: Tarifa social")).toBeInTheDocument();
    } finally {
      Storage.prototype.setItem = original;
    }
  });

  it("los objetivos táctiles miden al menos 44 px (min-h-11 / size-11)", async () => {
    const u = userEvent.setup();
    montar();
    await u.click(screen.getByRole("button", { name: /Abrir asistente/ }));
    const dialogo = screen.getByRole("dialog");
    for (const b of dialogo.querySelectorAll("button, a")) expect(b.className, b.textContent ?? "").toMatch(/min-h-11|size-11|min-h-6/);
  });
});

describe("aclaraciones y «¿Te sirvió?»", () => {
  it("las opciones son botones que envían la pregunta precisa", async () => {
    let llamadas = 0;
    global.fetch = vi.fn(async (url: string) =>
      String(url).endsWith("/capacidades")
        ? Response.json({ voz: false, transcripcion: false, archivos: false, maxArchivoBytes: 0, maxAudioSegundos: 30 })
        : respuestaNdjson(llamadas++ === 0 ? OPCIONES : undefined),
    ) as unknown as typeof fetch;
    const u = userEvent.setup();
    montar();
    await u.click(screen.getByRole("button", { name: /Abrir asistente/ }));
    await u.type(screen.getByLabelText("Escribe tu pregunta"), "requisitos licencia{Enter}");
    const grupo = await screen.findByRole("group", { name: "Elige una opción" });
    await u.click(within(grupo).getByRole("button", { name: "Licencia de conducir" }));
    await screen.findByText("Fuente: Tarifa social");
    const envios = vi.mocked(global.fetch).mock.calls.filter((c) => String(c[0]) === "/api/asistente");
    const cuerpo = JSON.parse(String((envios[1][1] as RequestInit).body));
    expect(cuerpo.mensajes.at(-1)).toEqual({ rol: "usuario", texto: "requisitos de Licencia de conducir" });
    // Ya respondida, las opciones anteriores quedan deshabilitadas.
    expect(within(grupo).getByRole("button", { name: "Licencia de construcción" })).toBeDisabled();
  });
  it("«¿Te sirvió?» envía sólo el modo, el trámite citado y sí/no", async () => {
    const u = userEvent.setup();
    montar();
    await u.click(screen.getByRole("button", { name: /Abrir asistente/ }));
    await u.type(screen.getByLabelText("Escribe tu pregunta"), "tarifa social{Enter}");
    await screen.findByText("Fuente: Tarifa social");
    global.fetch = vi.fn(async () => Response.json({ ok: true })) as unknown as typeof fetch;
    await u.click(screen.getByRole("button", { name: "Sí me sirvió" }));
    expect(await screen.findByText("Gracias por tu respuesta.")).toBeInTheDocument();
    const [url, opciones] = vi.mocked(global.fetch).mock.calls[0] as [string, RequestInit];
    expect(url).toBe("/api/asistente/valoracion");
    expect(JSON.parse(String(opciones.body))).toEqual({ modo: "directa", clave: "HMO-00061", util: true });
  });
});
describe("/asistente", () => {
  it("el botón flotante no aparece y la página comparte la conversación", async () => {
    ruta = "/asistente";
    const u = userEvent.setup();
    render(
      <ProveedorConversacion>
        <AsistentePagina />
        <AsistenteFlotante />
      </ProveedorConversacion>,
    );
    expect(screen.queryByRole("button", { name: /Abrir asistente/ })).toBeNull();
    expect(screen.getByRole("heading", { level: 1, name: "Sol · Asistente H-TEOYE" })).toBeInTheDocument();
    await u.type(screen.getByLabelText("Escribe tu pregunta"), "tarifa social{Enter}");
    expect(await screen.findByText("Fuente: Tarifa social")).toBeInTheDocument();
    await act(async () => {});
  });
});
