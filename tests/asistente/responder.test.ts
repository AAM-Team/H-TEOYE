import { describe, expect, it } from "vitest";
import { buscarBM25, tramiteDe } from "@/lib/asistente/busqueda";
import { tramitePorClave, type Tramite } from "@/lib/asistente/catalogo";
import type { Evento } from "@/lib/asistente/eventos";
import type { LlmProvider } from "@/lib/asistente/llm/tipos";
import { responder } from "@/lib/asistente/responder";

/** Proveedor falso: entrega el texto indicado en fragmentos, o falla. */
function proveedorFalso(opciones: { fragmentos?: string[]; falla?: "antes" | "durante"; configurado?: boolean } = {}) {
  const llamadas: string[] = [];
  const p: LlmProvider = {
    nombre: "falso",
    configurado: () => opciones.configurado ?? true,
    async generarTexto({ mensajes, sistema, json }) {
      // La selección estructurada (JSON) no se registra: este proveedor no la sabe hacer y el asistente sigue sin ella.
      if (json) throw new Error("sin selección");
      llamadas.push(mensajes.at(-1)!.texto);
      expect(sistema).toContain("Fichas recuperadas");
      if (opciones.falla === "antes") throw new Error("sin cuota (429)");
      const partes = [...(opciones.fragmentos ?? [])];
      return { modelo: "falso-1", flujo: new ReadableStream<string>({
        pull(c) {
          if (opciones.falla === "durante" && partes.length === 0) return c.error(new Error("corte"));
          const s = partes.shift();
          if (s === undefined) c.close();
          else c.enqueue(s);
        },
      }) };
    },
  };
  return { p, llamadas };
}

const recuperarBM25 = async (consulta: string) => ({ tramites: buscarBM25(consulta, 5).map(tramiteDe) as Tramite[], candidatos: [], semantica: false });

async function ejecutar(textos: string[], proveedor: LlmProvider, sinIa = false) {
  const mensajes = textos.map((texto, i) => ({ rol: i % 2 === 0 ? ("usuario" as const) : ("asistente" as const), texto }));
  const eventos: Evento[] = [];
  for await (const e of responder({ mensajes }, { proveedor, recuperar: recuperarBM25, sinIa })) eventos.push(e);
  const texto = eventos.flatMap((e) => (e.t === "texto" ? [e.v] : [])).join("");
  const meta = eventos.find((e) => e.t === "meta") as Extract<Evento, { t: "meta" }>;
  const fuente = eventos.find((e) => e.t === "fuente") as Extract<Evento, { t: "fuente" }> | undefined;
  const faltantes = eventos.filter((e) => e.t === "faltante") as Extract<Evento, { t: "faltante" }>[];
  return { eventos, texto, meta, fuente, faltantes };
}

describe("respuestas directas (sin IA)", () => {
  it("responde el costo desde la ficha y cita la fuente con fecha", async () => {
    const { p, llamadas } = proveedorFalso();
    const r = await ejecutar(["¿Cuánto cuesta el permiso de carga y descarga?"], p);
    const t = tramitePorClave("HMO-00455")!;
    expect(llamadas).toEqual([]);
    expect(r.meta.modo).toBe("directa");
    expect(r.texto).toContain("**Costo** (como lo publica el portal):");
    expect(r.fuente?.fuente).toMatchObject({ clave: "HMO-00455", evaluar: "/evaluar/clave/HMO-00455" });
    expect(r.fuente?.fuente.enlaceOficial).toMatch(/^https:\/\/tramites\.hermosillo\.gob\.mx\//);
    expect(r.fuente?.fuente.consultado).toMatch(/de \d{4}$/);
    expect(r.meta.eliminadas).toBe(0);
    expect(t).toBeTruthy();
  });

  it("responde varias intenciones en una sola pregunta", async () => {
    const r = await ejecutar(["requisitos y horario de la vacuna antirrábica"], proveedorFalso().p);
    expect(r.meta.modo).toBe("directa");
    expect(r.meta.intenciones).toEqual(expect.arrayContaining(["requisitos", "horario"]));
  });

  it("entiende un seguimiento («¿y el horario?») con el trámite de la pregunta anterior", async () => {
    const r = await ejecutar(["requisitos para el tarjetón de discapacidad", "(respuesta)", "¿y el horario?"], proveedorFalso().p);
    expect(r.meta.modo).toBe("directa");
    expect(r.fuente?.fuente.clave).toBe("HMO-00464");
  });

  it("cuando falta el dato lo dice y ofrece avisar", async () => {
    // HMO-00496 (asesoría legal y terapia psicológica) no publica requisitos.
    const r = await ejecutar(["requisitos de asesoria legal y terapia psicologica"], proveedorFalso().p);
    expect(r.meta.modo).toBe("directa");
    expect(r.texto).toContain("El Ayuntamiento no publica los requisitos de este trámite");
    expect(r.faltantes).toEqual([expect.objectContaining({ clave: "HMO-00496", campo: "requisitos" })]);
  });

  it("canaliza un cobro indebido a denuncias sin IA", async () => {
    const { p, llamadas } = proveedorFalso();
    const r = await ejecutar(["Me pidieron dinero de más en ventanilla"], p);
    expect(llamadas).toEqual([]);
    expect(r.meta.modo).toBe("denuncia");
    expect(r.texto).toContain("https://denuncias.hermosillo.gob.mx/");
  });

  it("oculta datos personales antes de enviarlos a la IA", async () => {
    const { p, llamadas } = proveedorFalso({ fragmentos: ["Claro. "] });
    await ejecutar(["Mi CURP es GODE561231HSRNRL09, ¿qué trámite me conviene para mi negocio?"], p);
    expect(llamadas[0]).toContain("[dato removido]");
    expect(llamadas[0]).not.toContain("GODE561231HSRNRL09");
  });
});

describe("respuestas con IA", () => {
  it("una consulta ambigua («licencia») pide aclarar con opciones, sin IA", async () => {
    const { p, llamadas } = proveedorFalso();
    const r = await ejecutar(["licencia"], p);
    expect(llamadas).toEqual([]);
    expect(r.meta.modo).toBe("aclaracion");
    const opciones = r.eventos.find((e) => e.t === "opciones") as Extract<Evento, { t: "opciones" }>;
    expect(opciones.opciones.length).toBeGreaterThanOrEqual(2);
    expect(opciones.opciones.length).toBeLessThanOrEqual(4);
  });
  it("envía a la IA las preguntas sin intención clara y verifica sus cifras", async () => {
    const { p, llamadas } = proveedorFalso({ fragmentos: ["Hay varias licencias. ", "Una cuesta $9", "99. ¿Cuál necesitas?"] });
    const r = await ejecutar(["¿qué trámite me conviene para abrir mi negocio?"], p);
    expect(llamadas).toHaveLength(1);
    expect(r.meta.modo).toBe("ia");
    expect(r.texto).not.toContain("$999");
    expect(r.texto).toContain("¿Cuál necesitas?");
    expect(r.meta.eliminadas).toBe(1);
    expect(r.texto).toContain("Quité de esta respuesta un dato");
  });

  it("muestra la ficha oficial si la IA falla antes de responder", async () => {
    const r = await ejecutar(["¿qué es el programa hogar solar?"], proveedorFalso({ falla: "antes" }).p);
    expect(r.meta.modo).toBe("respaldo");
    expect(r.texto).toContain("No pude generar una respuesta con IA");
    expect(r.texto).toContain("Hogar solar");
    expect(r.fuente?.fuente.clave).toBe("HMO-00460");
  });

  it("muestra la ficha oficial si la IA se corta sin haber dicho nada", async () => {
    const r = await ejecutar(["¿qué es el programa hogar solar?"], proveedorFalso({ falla: "durante" }).p);
    expect(r.meta.modo).toBe("respaldo");
    expect(r.texto.trim().length).toBeGreaterThan(50);
  });

  it("muestra la ficha oficial si todas las oraciones tenían cifras sin respaldo", async () => {
    const r = await ejecutar(["¿qué es el programa hogar solar?"], proveedorFalso({ fragmentos: ["Cuesta $12345."] }).p);
    expect(r.meta.modo).toBe("respaldo");
    expect(r.texto).not.toContain("12345");
  });

  it("sin clave de IA responde con la ficha oficial (nunca un mensaje vacío)", async () => {
    const r = await ejecutar(["¿qué es el programa hogar solar?"], proveedorFalso({ configurado: false }).p);
    expect(r.meta.modo).toBe("respaldo");
    expect(r.fuente?.fuente.clave).toBe("HMO-00460");
  });

  it("sin ninguna coincidencia no inventa una ficha", async () => {
    const r = await ejecutar(["¿cuál es la capital de Mongolia?"], proveedorFalso({ configurado: false }).p);
    expect(r.meta.modo).toBe("sin_resultados");
    expect(r.fuente).toBeUndefined();
  });
  it("un pedido que no es de trámites recibe el alcance de Sol, sin ficha ni IA", async () => {
    const { p, llamadas } = proveedorFalso();
    const r = await ejecutar(["¿quién ganó el mundial de futbol?"], p);
    expect(llamadas).toEqual([]);
    expect(r.meta.modo).toBe("fuera_de_ambito");
    expect(r.fuente).toBeUndefined();
  });
});

describe("rendimiento de las respuestas directas", () => {
  it("la mediana es menor a 500 ms (en memoria, sin base de datos)", async () => {
    const preguntas = [
      "¿Cuánto cuesta el permiso de carga y descarga?",
      "horario de la vacuna antirrábica",
      "requisitos para el tarjetón de discapacidad",
      "aviso de extravio de placas requisitos",
      "desayunos escolares horario",
      "apoyo funerario requisitos",
      "¿cuánto cuesta la esterilización de mi perro?",
    ];
    const tiempos: number[] = [];
    for (let k = 0; k < 3; k++) {
      for (const q of preguntas) {
        const r = await ejecutar([q], proveedorFalso().p);
        expect(r.meta.modo).toBe("directa");
        tiempos.push(r.meta.ms);
      }
    }
    tiempos.sort((a, b) => a - b);
    const mediana = tiempos[Math.floor(tiempos.length / 2)];
    console.info(`[rendimiento] respuestas directas: mediana ${mediana} ms, máximo ${tiempos.at(-1)} ms (${tiempos.length} respuestas)`);
    expect(mediana).toBeLessThan(500);
  });
});
