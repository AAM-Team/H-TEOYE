import { campoLegible, tieneDato, type Tramite } from "./catalogo";
import { extraerCifras } from "./verificar-cifras";

/**
 * Verificador de cobros: compara lo que alguien leyó en un ticket, recibo o ficha con el costo que publica el
 * portal. La IA sólo extrae montos y conceptos; la decisión es de estas reglas fijas. Nunca acusa: sólo dice si
 * coincide o no con lo publicado.
 */

export type MontoLeido = { concepto: string; monto: number | null };

export type Comparacion =
  /** El portal dice que el trámite no tiene costo y el documento trae un monto. */
  | { resultado: "sin_costo_publicado"; leidos: number[] }
  /** El monto leído está entre los montos en pesos que publica el portal. */
  | { resultado: "coincide"; monto: number }
  /** Hay montos en pesos publicados y el leído no es ninguno. */
  | { resultado: "no_coincide"; leidos: number[]; publicados: number[] }
  /** El portal publica el costo en UMA/VUMAV/VSM o por metro: no se puede comparar en pesos con reglas fijas. */
  | { resultado: "no_comparable"; leidos: number[]; costo: string }
  /** El portal no publica el costo. */
  | { resultado: "sin_dato"; leidos: number[] }
  /** El documento no traía montos legibles. */
  | { resultado: "sin_montos" };

const SIN_COSTO = /^\s*(sin costo|gratuito|no (genera|tiene|aplica) (ningun |ningún )?costo|no aplica costo)/i;

/**
 * Montos en pesos que publica el portal para el trámite (tal cual aparecen, sin conversiones). El campo de costo
 * del portal empieza con el monto en pesos con dos decimales cuando lo hay («176.00 1.50 VUMA», «880.00 COSTOS
 * 2026: …»); ese primer número también cuenta, salvo que lo siga una unidad («60.00 VUMAV»).
 */
export function montosPublicados(t: Tramite) {
  const conSigno = extraerCifras(t.costo).filter((c) => c.tipo === "monto").map((c) => Number(c.valor));
  const inicial = t.costo.trim().match(/^(\d{1,3}(?:,\d{3})*\.\d{2})(?!\s*(?:vumav|vuma|umas?|vsm|salario|%))/i)?.[1];
  return [...new Set([...conSigno, ...(inicial ? [Number(inicial.replace(/,/g, ""))] : [])])];
}

export function compararCobro(t: Tramite, leidos: MontoLeido[]): Comparacion {
  const montos = [...new Set(leidos.map((l) => l.monto).filter((m): m is number => typeof m === "number" && Number.isFinite(m) && m > 0))];
  if (!montos.length) return { resultado: "sin_montos" };
  if (!tieneDato(t, "costo")) return { resultado: "sin_dato", leidos: montos };
  if (SIN_COSTO.test(t.costo)) return { resultado: "sin_costo_publicado", leidos: montos };
  const publicados = montosPublicados(t);
  // Diferencias menores a un centavo cuentan como iguales («113.14» y «$113.14 MXN»).
  const igual = (a: number, b: number) => Math.abs(a - b) < 0.01;
  const coincidente = montos.find((m) => publicados.some((p) => igual(p, m)));
  if (coincidente !== undefined) return { resultado: "coincide", monto: coincidente };
  const enUnidades = /vumav|vuma|\buma|vsm|salario|por m2|por metro|m²|varía|varia/i.test(t.costo);
  if (!publicados.length || enUnidades) return { resultado: "no_comparable", leidos: montos, costo: campoLegible(t, "costo").split("\n")[0] };
  return { resultado: "no_coincide", leidos: montos, publicados };
}

const pesos = (n: number) => `$${n.toLocaleString("es-MX", { minimumFractionDigits: 2, maximumFractionDigits: 2 })}`;

/** Texto para la persona. Sin acusar: «no coincide con lo publicado». */
export function explicarComparacion(c: Comparacion): string {
  switch (c.resultado) {
    case "coincide":
      return `El monto ${pesos(c.monto)} **coincide** con un costo que publica el portal para este trámite.`;
    case "no_coincide":
      return `Los montos que leí (${c.leidos.map(pesos).join(", ")}) **no coinciden con lo publicado** en el portal (${c.publicados.map(pesos).join(", ")}). Puede haber cargos que el portal no detalla; pide a la dependencia que te explique el cobro.`;
    case "sin_costo_publicado":
      return `El portal publica este trámite **sin costo**, y el documento trae ${c.leidos.map(pesos).join(", ")}. Esto no coincide con lo publicado; pide a la dependencia que te explique el cobro.`;
    case "no_comparable":
      return `El portal publica el costo así: «${c.costo}». Está en unidades de medida (UMA/VUMAV) o depende del caso, así que no puedo compararlo con ${c.leidos.map(pesos).join(", ")} sin hacer cuentas. Confirma el monto en pesos con la dependencia.`;
    case "sin_dato":
      return `El Ayuntamiento no publica el costo de este trámite en su portal, así que no puedo comparar ${c.leidos.map(pesos).join(", ")}. Confírmalo con la dependencia.`;
    case "sin_montos":
      return "No encontré montos legibles en el archivo.";
  }
}
