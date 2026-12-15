import "server-only";
import { consumirCupoCompartido, type ResultadoCupo } from "@/lib/limite-compartido";
import { ipCliente } from "@/lib/red/ip-cliente";
import { mismoOrigen } from "@/lib/red/origen";

/** Guardia común de las API del asistente: apagado, mismo origen y encabezado propio. */
export function rechazoComun(req: Request): Response | null {
  if (process.env.ASISTENTE_DESACTIVADO === "1") return respuestaError("El asistente está en mantenimiento. Vuelve más tarde.", 503);
  if (!mismoOrigen(req)) return respuestaError("Origen no permitido.", 403);
  if (req.headers.get("x-hteoye-asistente") !== "1") return respuestaError("Solicitud no válida.", 400);
  return null;
}

export function respuestaError(mensaje: string, status: number, extra: Record<string, string> = {}) {
  return Response.json({ error: mensaje }, { status, headers: { "cache-control": "no-store", ...extra } });
}

export type Limite = { ambito: string; maximo: number; ventanaMs: number; global?: boolean };

/** Aplica varios límites a la vez (por IP o globales). Devuelve una respuesta 429 si alguno se excede. */
export async function aplicarLimites(req: Request, limites: Limite[], mensaje: string): Promise<Response | null> {
  const ip = ipCliente(req.headers);
  const dia = new Date().toISOString().slice(0, 10);
  const resultados: ResultadoCupo[] = await Promise.all(
    limites.map((l) => consumirCupoCompartido(l.ambito, l.global ? dia : ip, l.maximo, l.ventanaMs)),
  );
  const excedido = resultados.find((r) => !r.permitido);
  return excedido && !excedido.permitido ? respuestaError(mensaje, 429, { "retry-after": String(excedido.reintentarEnS) }) : null;
}

const HORA = 60 * 60_000;
const DIA = 24 * HORA;

/** Audio: más estricto que el texto (8 por minuto y 60 por hora). */
export const LIMITES_AUDIO: Limite[] = [
  { ambito: "voz-hora", maximo: 10, ventanaMs: HORA },
  { ambito: "voz-dia", maximo: 30, ventanaMs: DIA },
  { ambito: "voz-global", maximo: Number(process.env.ASISTENTE_LIMITE_DIARIO_VOZ ?? 300), ventanaMs: DIA, global: true },
];

/** Archivos: los más estrictos (cuestan más y pueden traer datos personales). */
export const LIMITES_ARCHIVO: Limite[] = [
  { ambito: "archivo-hora", maximo: 5, ventanaMs: HORA },
  { ambito: "archivo-dia", maximo: 10, ventanaMs: DIA },
  { ambito: "archivo-global", maximo: Number(process.env.ASISTENTE_LIMITE_DIARIO_ARCHIVOS ?? 200), ventanaMs: DIA, global: true },
];
