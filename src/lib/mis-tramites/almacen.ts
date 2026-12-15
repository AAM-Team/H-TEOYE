/**
 * «Mis trámites»: lista de trámites con su checklist de requisitos, guardada SÓLO en este dispositivo
 * (localStorage). Nunca se envía al servidor. Cada trámite guarda una copia de sus requisitos con la fecha de
 * consulta, para que la lista sirva sin conexión; se puede actualizar desde el portal.
 */
export const CLAVE_ALMACEN = "hteoye:mis-tramites";
export const VERSION_ALMACEN = 1;
export const MAXIMO_TRAMITES = 30;

export type RequisitoGuardado = { texto: string; hecho: boolean };
export type TramiteGuardado = {
  clave: string;
  nombre: string;
  dependencia: string;
  enlaceOficial: string;
  evaluar: string;
  /** Fecha legible de la consulta del catálogo («15 de diciembre de 2026»). */
  consultado: string;
  /** Cuándo se agregó a la lista (ISO). */
  agregado: string;
  requisitos: RequisitoGuardado[];
  /** El portal no publica requisitos de este trámite. */
  sinRequisitos?: boolean;
};

export type Resultado<T> = { ok: true; valor: T } | { ok: false; error: string };

type Almacen = Pick<Storage, "getItem" | "setItem" | "removeItem">;

const ERROR_GUARDAR =
  "No se pudo guardar en este dispositivo. Puede ser el modo privado del navegador o que el almacenamiento esté lleno o desactivado.";

function almacenPorDefecto(): Almacen | null {
  try {
    return typeof window === "undefined" ? null : window.localStorage;
  } catch {
    return null;
  }
}

const esTramite = (x: unknown): x is TramiteGuardado => {
  const t = x as TramiteGuardado;
  return (
    Boolean(t) &&
    typeof t.clave === "string" &&
    /^HMO-\d{5}$/.test(t.clave) &&
    typeof t.nombre === "string" &&
    Array.isArray(t.requisitos) &&
    t.requisitos.every((r) => r && typeof r.texto === "string" && typeof r.hecho === "boolean")
  );
};

/** Lee la lista. Datos dañados o de otra versión se descartan sin romper la página. */
export function leerMisTramites(almacen: Almacen | null = almacenPorDefecto()): Resultado<TramiteGuardado[]> {
  if (!almacen) return { ok: false, error: "Este navegador no permite guardar datos en el dispositivo." };
  try {
    const crudo = almacen.getItem(CLAVE_ALMACEN);
    if (!crudo) return { ok: true, valor: [] };
    const datos = JSON.parse(crudo) as { version?: number; tramites?: unknown[] };
    if (datos?.version !== VERSION_ALMACEN || !Array.isArray(datos.tramites)) return { ok: true, valor: [] };
    return { ok: true, valor: datos.tramites.filter(esTramite).slice(0, MAXIMO_TRAMITES) };
  } catch {
    return { ok: true, valor: [] };
  }
}

export function guardarMisTramites(lista: TramiteGuardado[], almacen: Almacen | null = almacenPorDefecto()): Resultado<TramiteGuardado[]> {
  if (!almacen) return { ok: false, error: ERROR_GUARDAR };
  const valor = lista.slice(0, MAXIMO_TRAMITES);
  try {
    if (valor.length) almacen.setItem(CLAVE_ALMACEN, JSON.stringify({ version: VERSION_ALMACEN, tramites: valor }));
    else almacen.removeItem(CLAVE_ALMACEN);
    return { ok: true, valor };
  } catch {
    return { ok: false, error: ERROR_GUARDAR };
  }
}

/** Agrega o actualiza un trámite (conserva las casillas marcadas de los requisitos que no cambiaron). */
export function agregarTramite(lista: TramiteGuardado[], nuevo: TramiteGuardado): TramiteGuardado[] {
  const previo = lista.find((t) => t.clave === nuevo.clave);
  const hechos = new Set(previo?.requisitos.filter((r) => r.hecho).map((r) => r.texto));
  const actualizado = { ...nuevo, agregado: previo?.agregado ?? nuevo.agregado, requisitos: nuevo.requisitos.map((r) => ({ ...r, hecho: hechos.has(r.texto) })) };
  return previo ? lista.map((t) => (t.clave === nuevo.clave ? actualizado : t)) : [actualizado, ...lista];
}

export function marcarRequisito(lista: TramiteGuardado[], clave: string, indice: number, hecho: boolean) {
  return lista.map((t) => (t.clave === clave ? { ...t, requisitos: t.requisitos.map((r, i) => (i === indice ? { ...r, hecho } : r)) } : t));
}

export const quitarTramite = (lista: TramiteGuardado[], clave: string) => lista.filter((t) => t.clave !== clave);

/** Texto para compartir (WhatsApp) o copiar: sólo datos públicos del catálogo, nunca datos de la persona. */
export function textoParaCompartir(lista: TramiteGuardado[], sitio: string) {
  const bloques = lista.map((t) => {
    const reqs = t.sinRequisitos
      ? ["  (el portal no publica los requisitos)"]
      : t.requisitos.map((r) => `  ${r.hecho ? "✅" : "⬜"} ${r.texto}`);
    return [`*${t.nombre}* (${t.dependencia})`, ...reqs, `  Ficha oficial: ${t.enlaceOficial}`].join("\n");
  });
  return [`Mis trámites en H-TEOYE (requisitos según el Portal de Trámites del Ayuntamiento de Hermosillo):`, "", ...bloques, "", `Consulta y evalúa: ${sitio}`].join("\n");
}

export const enlaceWhatsApp = (texto: string) => `https://wa.me/?text=${encodeURIComponent(texto)}`;
