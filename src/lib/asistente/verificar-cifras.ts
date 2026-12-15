/**
 * Verificación de cifras de las respuestas del asistente.
 *
 * Extrae de cada oración los montos ($, pesos, UMA/VUMAV/VSM), plazos (minutos, horas, días, semanas,
 * meses, años), teléfonos y horas del día, y comprueba que aparezcan en el contexto recuperado (fichas del
 * catálogo e instrucciones del sistema). Una oración con una cifra sin respaldo se elimina.
 *
 * Se trabaja por oración completa: en streaming, el texto se acumula hasta el final de una oración antes de
 * verificarlo, así que una cifra partida entre dos fragmentos («$11» + «3.14») se verifica completa.
 */

export type TipoCifra = "monto" | "unidad" | "plazo" | "telefono" | "hora";
export type Cifra = { tipo: TipoCifra; valor: string; original: string };

const UNIDADES_MONETARIAS: Record<string, string> = {
  vumav: "vumav",
  vuma: "vumav",
  uma: "uma",
  umas: "uma",
  vsm: "vsm",
  "salarios minimos": "vsm",
  "salario minimo": "vsm",
};

const UNIDADES_TIEMPO: Record<string, string> = {
  minuto: "minuto",
  minutos: "minuto",
  min: "minuto",
  hora: "hora",
  horas: "hora",
  hrs: "hora",
  dia: "dia",
  dias: "dia",
  semana: "semana",
  semanas: "semana",
  mes: "mes",
  meses: "mes",
  ano: "ano",
  anos: "ano",
};

const sinAcentos = (s: string) => s.normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase();

/** «1,234.50» → «1234.5»; «113.14» → «113.14»; «0.30» → «0.3». */
function numero(texto: string) {
  const limpio = texto.replace(/,(?=\d{3}\b)/g, "").replace(/,/g, ".");
  const n = Number(limpio);
  return Number.isFinite(n) ? String(Math.round(n * 1000) / 1000) : limpio;
}

/** Quita enlaces, rutas, claves de trámite y correos: tienen dígitos que no son cifras del trámite. */
function sinEnlaces(texto: string) {
  return texto
    .replace(/\]\(([^)]+)\)/g, "]")
    .replace(/https?:\/\/\S+/g, " ")
    .replace(/(^|\s)\/[\w/.-]+/g, " ")
    .replace(/\bHMO-\d+\b/gi, " ")
    .replace(/\S+@\S+/g, " ");
}

export function extraerCifras(texto: string): Cifra[] {
  const t = sinAcentos(sinEnlaces(texto)).replace(/\*\*/g, "");
  const cifras: Cifra[] = [];
  const usados: [number, number][] = [];
  const libre = (a: number, b: number) => !usados.some(([x, y]) => a < y && b > x);
  const agregar = (tipo: TipoCifra, valor: string, m: RegExpMatchArray) => {
    const a = m.index!;
    const b = a + m[0].length;
    if (!libre(a, b)) return;
    usados.push([a, b]);
    cifras.push({ tipo, valor, original: m[0].trim() });
  };

  // Teléfonos: 7 a 12 dígitos con separadores opcionales (se comparan sólo los dígitos).
  for (const m of t.matchAll(/(?:\+?52[\s.-]?)?\(?\d{2,3}\)?[\s.-]?\d{3,4}[\s.-]?\d{3,4}\b|\b\d{7,12}\b/g)) {
    const digitos = m[0].replace(/\D/g, "").replace(/^52(?=\d{10}$)/, "");
    if (digitos.length >= 7 && digitos.length <= 12) agregar("telefono", digitos, m);
  }
  // Horas del día: 8:00, 15:30, 3:00 p. m.
  for (const m of t.matchAll(/\b(\d{1,2}):(\d{2})\s*(a\.?\s?m\.?|p\.?\s?m\.?|hrs?\b|horas\b)?/g)) {
    let h = Number(m[1]);
    const pm = m[3] && m[3].startsWith("p");
    if (pm && h < 12) h += 12;
    agregar("hora", `${h}:${m[2]}`, m);
  }
  // Montos en pesos: $1,234.50 · 1,234.50 pesos · MXN.
  for (const m of t.matchAll(/\$\s?(\d[\d,]*(?:\.\d+)?)|(\d[\d,]*(?:\.\d+)?)\s?(?:pesos|mxn|m\.n\.)/g)) {
    agregar("monto", numero(m[1] ?? m[2]), m);
  }
  // Unidades de medida de costos: 60 VUMAV, 0.30 UMA, 5 salarios mínimos.
  for (const m of t.matchAll(/(\d+(?:[.,]\d+)?)\s?(vumav|vuma|umas|uma|vsm|salarios? minimos?)\b/g)) {
    agregar("unidad", `${numero(m[1])} ${UNIDADES_MONETARIAS[m[2]]}`, m);
  }
  // Plazos: 15 días hábiles, 24 horas, 3 meses.
  for (const m of t.matchAll(/(\d+(?:[.,]\d+)?)\s?(minutos?|min|horas?|hrs|dias?|semanas?|mes(?:es)?|anos?)\b/g)) {
    agregar("plazo", `${numero(m[1])} ${UNIDADES_TIEMPO[m[2]]}`, m);
  }
  return cifras;
}

/** Índice de las cifras que aparecen en el contexto (fichas e instrucciones). */
export function indiceContexto(contextos: string[]) {
  const cifras = contextos.flatMap(extraerCifras);
  const valores = new Set(cifras.map((c) => `${c.tipo}|${c.valor}`));
  const telefonos = cifras.filter((c) => c.tipo === "telefono").map((c) => c.valor);
  // También todos los dígitos seguidos del contexto, para teléfonos escritos de otra forma.
  const digitos = contextos.map((c) => sinEnlaces(c).replace(/\D+/g, " ")).join(" ");
  const numerosSueltos = new Set(contextos.flatMap((c) => (sinAcentos(sinEnlaces(c)).match(/\d+(?:[.,]\d+)?/g) ?? []).map(numero)));
  return { valores, telefonos, digitos, numerosSueltos };
}

export type IndiceContexto = ReturnType<typeof indiceContexto>;

export function cifraRespaldada(c: Cifra, indice: IndiceContexto) {
  if (indice.valores.has(`${c.tipo}|${c.valor}`)) return true;
  switch (c.tipo) {
    case "telefono":
      // Un teléfono del contexto puede venir con o sin lada (662).
      return indice.telefonos.some((t) => t.endsWith(c.valor) || c.valor.endsWith(t)) || indice.digitos.replace(/ /g, "").includes(c.valor);
    case "plazo": {
      // «de 8 a 15 horas» está respaldado por «8:00 A 15:00 HORAS».
      const [n, unidad] = c.valor.split(" ");
      return unidad === "hora" && indice.valores.has(`hora|${n}:00`);
    }
    case "hora":
      // «8:00» respalda «8 a 15 horas» y viceversa: se acepta la hora en punto si el número está en el contexto.
      return c.valor.endsWith(":00") && indice.numerosSueltos.has(c.valor.split(":")[0]);
    default:
      return false;
  }
}

export type OracionEliminada = { oracion: string; cifras: Cifra[]; motivo: string };
export type ResultadoVerificacion = { texto: string; eliminadas: OracionEliminada[]; verificadas: Cifra[] };

const MOTIVO: Record<TipoCifra, string> = {
  monto: "el monto en pesos no aparece en las fichas usadas",
  unidad: "la cantidad en UMA/VUMAV/VSM no aparece en las fichas usadas",
  plazo: "el plazo no aparece en las fichas usadas",
  telefono: "el teléfono no aparece en las fichas usadas",
  hora: "la hora no aparece en las fichas usadas",
};
const motivoDe = (cifras: Cifra[]) => cifras.map((c) => `«${c.original}»: ${MOTIVO[c.tipo]}`).join("; ");

/** Divide en oraciones sin cortar montos («$113.14»), horas («8:00») ni abreviaturas comunes. */
export function dividirOraciones(texto: string): string[] {
  const partes: string[] = [];
  let actual = "";
  const lineas = texto.split(/(\n)/);
  for (const linea of lineas) {
    if (linea === "\n") {
      partes.push(actual + "\n");
      actual = "";
      continue;
    }
    // Final de oración: . ! ? seguido de espacio y mayúscula, signo de apertura, viñeta o asterisco.
    const trozos = linea.split(/(?<=[.!?])(?=\s+[¿¡A-ZÁÉÍÓÚÑ*•\-[(])/);
    for (let i = 0; i < trozos.length; i++) {
      actual += trozos[i];
      if (i < trozos.length - 1) {
        partes.push(actual);
        actual = "";
      }
    }
  }
  if (actual) partes.push(actual);
  return partes.filter((p) => p.length > 0);
}

export function verificarOracion(oracion: string, indice: IndiceContexto) {
  const cifras = extraerCifras(oracion);
  const sinRespaldo = cifras.filter((c) => !cifraRespaldada(c, indice));
  return { ok: sinRespaldo.length === 0, sinRespaldo, respaldadas: cifras.filter((c) => !sinRespaldo.includes(c)) };
}

/** Verifica un texto completo: devuelve el texto sin las oraciones con cifras no respaldadas. */
export function verificarRespuesta(texto: string, contextos: string[]): ResultadoVerificacion {
  const indice = indiceContexto(contextos);
  const eliminadas: OracionEliminada[] = [];
  const verificadas: Cifra[] = [];
  const conservadas = dividirOraciones(texto).filter((o) => {
    const r = verificarOracion(o, indice);
    if (!r.ok) eliminadas.push({ oracion: o.trim(), cifras: r.sinRespaldo, motivo: motivoDe(r.sinRespaldo) });
    else verificadas.push(...r.respaldadas);
    return r.ok;
  });
  return { texto: limpiarHuecos(conservadas.join("")), eliminadas, verificadas };
}

/** Quita viñetas vacías y saltos de línea repetidos que deja una oración eliminada. */
function limpiarHuecos(texto: string) {
  return texto.replace(/^[ \t]*[-*•]\s*$/gm, "").replace(/\n{3,}/g, "\n\n");
}

/**
 * Verificador para streaming: recibe fragmentos y entrega sólo oraciones completas ya verificadas.
 * `terminar()` verifica lo que quede al final.
 */
export function crearVerificadorFlujo(contextos: string[]) {
  const indice = indiceContexto(contextos);
  let pendiente = "";
  const eliminadas: OracionEliminada[] = [];
  const verificadas: Cifra[] = [];
  const procesar = (oraciones: string[]) =>
    oraciones
      .filter((o) => {
        const r = verificarOracion(o, indice);
        if (!r.ok) eliminadas.push({ oracion: o.trim(), cifras: r.sinRespaldo, motivo: motivoDe(r.sinRespaldo) });
        else verificadas.push(...r.respaldadas);
        return r.ok;
      })
      .join("");
  return {
    agregar(fragmento: string) {
      pendiente += fragmento;
      const oraciones = dividirOraciones(pendiente);
      // La última puede estar incompleta: se guarda hasta que llegue su final (o el fin del flujo).
      const ultima = oraciones.pop() ?? "";
      const completa = /[.!?:]\s*$|\n$/.test(ultima) && !/\d[.,]?$/.test(ultima.trimEnd());
      pendiente = completa ? "" : ultima;
      return limpiarHuecos(procesar(completa ? [...oraciones, ultima] : oraciones));
    },
    terminar() {
      const resto = pendiente;
      pendiente = "";
      return limpiarHuecos(procesar(resto ? [resto] : []));
    },
    eliminadas,
    verificadas,
  };
}
