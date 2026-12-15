import type { Generacion, LlmProvider, OpcionesGeneracion } from "./tipos";

/**
 * Proveedor de IA falso y determinista: para el laboratorio, el examen y las pruebas sin clave.
 *
 * Responde con la primera ficha recuperada, copiando sus datos tal cual (así pasa la verificación de cifras),
 * o, si no hay fichas, con un mensaje de «no encontré». Puede simular fallas:
 *  - «tiempo»: no responde hasta que se cancela (simula un tiempo agotado).
 *  - «429»: sin cuota.
 *  - «caido»: el modelo no existe o está caído (503).
 *  - «corte»: empieza a responder y se corta.
 *  - «inventa»: agrega una oración con un monto que no está en las fichas (para ver la verificación).
 * Nunca hace peticiones de red.
 */

export type FallaSimulada = "ninguna" | "tiempo" | "429" | "caido" | "corte" | "inventa";
export const FALLAS: FallaSimulada[] = ["ninguna", "tiempo", "429", "caido", "corte", "inventa"];

function fichas(sistema: string) {
  const seccion = sistema.split("## Fichas recuperadas")[1] ?? "";
  return seccion
    .split(/\n(?=### )/)
    .map((f) => f.trim())
    .filter((f) => f.startsWith("### "));
}

function linea(ficha: string, etiqueta: string) {
  return ficha.split("\n").find((l) => l.startsWith(`${etiqueta}:`))?.slice(etiqueta.length + 1).trim();
}

export function respuestaSimulada(sistema: string) {
  const [primera, ...otras] = fichas(sistema);
  if (!primera) return "No encontré ese trámite en las fichas del portal. ¿Me das más detalles?";
  const titulo = primera.split("\n")[0].replace(/^### /, "").replace(/ \(HMO-\d+\)$/, "");
  const partes = [
    `Según la ficha de **${titulo}**:`,
    `- Costo: ${linea(primera, "Costo") ?? "NO PUBLICADO"}`,
    `- Horario: ${linea(primera, "Horario") ?? "NO PUBLICADO"}`,
    `- Teléfono: ${linea(primera, "Teléfono") ?? "NO PUBLICADO"}`,
  ];
  if (otras.length) partes.push(`También podría interesarte: ${otras.slice(0, 2).map((o) => o.split("\n")[0].replace(/^### /, "")).join("; ")}.`);
  return partes.join("\n");
}

export function crearProveedorSimulado(
  opciones: { falla?: FallaSimulada; demoraMs?: number; transcripcion?: string; extraccion?: string } = {},
): LlmProvider {
  const falla = opciones.falla ?? "ninguna";
  return {
    nombre: "simulado",
    configurado: () => true,
    async transcribir() {
      if (falla === "429" || falla === "caido") throw new Error(`simulado ${falla}`);
      return opciones.transcripcion ?? "horario de la vacuna antirrábica";
    },
    async extraerDeArchivo() {
      if (falla === "429" || falla === "caido") throw new Error(`simulado ${falla}`);
      return opciones.extraccion ?? JSON.stringify({ tipo: "ilegible", tramite: null, conceptos: [], total: null });
    },
    async generarTexto({ sistema, senal, json }: OpcionesGeneracion): Promise<Generacion> {
      if (falla === "429") throw new Error("simulado 429 (sin cuota)");
      if (falla === "caido") throw new Error("simulado 503 (modelo caído)");
      if (falla === "tiempo") {
        await new Promise<never>((_, rechazar) => {
          if (senal?.aborted) return rechazar(new Error("simulado: tiempo agotado"));
          senal?.addEventListener("abort", () => rechazar(new Error("simulado: tiempo agotado")), { once: true });
        });
      }
      // Selección estructurada: elige el primer candidato de la lista (determinista).
      if (json) {
        const primero = (sistema.split("## Trámites candidatos")[1] ?? "").trim().split("\n")[0]?.split(" | ")[0]?.trim();
        const texto = JSON.stringify({ clave: primero || null, intencion: "general", aclaracion: false, opciones: [], fuera_de_ambito: !primero, cobro: null });
        return { modelo: "simulado", flujo: new ReadableStream<string>({ start: (c) => (c.enqueue(texto), c.close()) }) };
      }
      let texto = respuestaSimulada(sistema);
      if (falla === "inventa") texto += "\nAdemás, hay un cargo extra de $987.65.";
      // Se entrega en fragmentos de 12 caracteres para ejercitar la verificación en streaming.
      const fragmentos = texto.match(/[\s\S]{1,12}/g) ?? [];
      let enviados = 0;
      const demora = opciones.demoraMs ?? 0;
      return {
        modelo: `simulado${falla === "ninguna" ? "" : `-${falla}`}`,
        flujo: new ReadableStream<string>({
          async pull(c) {
            if (demora) await new Promise((r) => setTimeout(r, demora));
            if (falla === "corte" && enviados >= Math.floor(fragmentos.length / 2)) return c.error(new Error("simulado: corte"));
            const f = fragmentos[enviados++];
            if (f === undefined) c.close();
            else c.enqueue(f);
          },
        }),
      };
    },
  };
}

export const proveedorSimulado = crearProveedorSimulado();
