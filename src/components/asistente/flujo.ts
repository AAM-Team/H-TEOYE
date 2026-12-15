import type { Evento } from "@/lib/asistente/eventos";
import type { Fuente } from "@/lib/asistente/catalogo";

/**
 * Lectura del stream NDJSON de /api/asistente en el navegador. Los fragmentos de red pueden partir una línea
 * a la mitad: se acumula hasta el salto de línea antes de interpretar cada evento.
 */
export function crearLectorNdjson() {
  let pendiente = "";
  return {
    agregar(fragmento: string): Evento[] {
      pendiente += fragmento;
      const lineas = pendiente.split("\n");
      pendiente = lineas.pop() ?? "";
      return lineas.flatMap(interpretar);
    },
    terminar(): Evento[] {
      const resto = pendiente;
      pendiente = "";
      return resto.trim() ? interpretar(resto) : [];
    },
  };
}

function interpretar(linea: string): Evento[] {
  if (!linea.trim()) return [];
  try {
    const e = JSON.parse(linea) as Evento;
    return e && typeof e === "object" && "t" in e ? [e] : [];
  } catch {
    return [];
  }
}

export type Faltante = { clave: string; campo: string; etiqueta: string; estado?: "enviando" | "enviado" | "error" };

export type OpcionAclaracion = { clave: string; etiqueta: string; valor: string };
export type Derivacion = { entidad: string; dependencia: string; sitio: string };
/** «¿Te sirvió?»: sin responder, enviando, enviado (con la respuesta) o error. */
export type Valoracion = { estado: "enviando" | "enviado" | "error"; util: boolean };
/** Lo que el widget muestra de una respuesta del asistente. */
export type RespuestaAsistente = {
  texto: string;
  fuentes: Fuente[];
  faltantes: Faltante[];
  error?: string;
  /** Opciones tocables para aclarar a qué trámite se refiere la pregunta. */
  opciones?: OpcionAclaracion[];
  /** Sitio oficial de otra dependencia (trámite de otro nivel de gobierno). */
  derivaciones?: Derivacion[];
  /** Cómo se respondió (para «¿Te sirvió?»; no se muestra). */
  modo?: string;
  valoracion?: Valoracion;
};

export function aplicarEvento(r: RespuestaAsistente, e: Evento): RespuestaAsistente {
  switch (e.t) {
    case "texto":
      return { ...r, texto: r.texto + e.v };
    case "fuente":
      return r.fuentes.some((f) => f.clave === e.fuente.clave) ? r : { ...r, fuentes: [...r.fuentes, e.fuente] };
    case "faltante":
      return r.faltantes.some((f) => f.clave === e.clave && f.campo === e.campo)
        ? r
        : { ...r, faltantes: [...r.faltantes, { clave: e.clave, campo: e.campo, etiqueta: e.etiqueta }] };
    case "error":
      return { ...r, error: e.mensaje };
    case "opciones":
      return { ...r, opciones: e.opciones.slice(0, 4) };
    case "derivacion":
      return /^https:\/\//.test(e.sitio) && !r.derivaciones?.some((d) => d.sitio === e.sitio)
        ? { ...r, derivaciones: [...(r.derivaciones ?? []), { entidad: e.entidad, dependencia: e.dependencia, sitio: e.sitio }] }
        : r;
    case "meta":
      return { ...r, modo: e.modo };
    default:
      return r;
  }
}
