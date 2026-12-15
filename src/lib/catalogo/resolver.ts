import "server-only";
import { prisma } from "@/lib/prisma";
import { normalizarClave } from "./reglas";

export type TramiteResuelto = { id: string; clave: string; esAlias: boolean };

/**
 * Busca un trámite activo por su clave HMO o por una clave anterior (alias).
 * Devuelve null si la clave no tiene un formato válido o no corresponde a ningún trámite activo.
 */
export async function resolverTramitePorClave(entrada: string | null | undefined): Promise<TramiteResuelto | null> {
  const clave = normalizarClave(entrada);
  if (!clave) return null;
  const activo = { activo: true, dependencia: { activa: true } } as const;
  const directo = await prisma.tramite.findFirst({ where: { clave, ...activo }, select: { id: true, clave: true } });
  if (directo?.clave) return { id: directo.id, clave: directo.clave, esAlias: false };
  const alias = await prisma.aliasTramite.findUnique({
    where: { clave },
    select: { tramite: { select: { id: true, clave: true, activo: true, dependencia: { select: { activa: true } } } } },
  });
  const t = alias?.tramite;
  if (t?.clave && t.activo && t.dependencia.activa) return { id: t.id, clave: t.clave, esAlias: true };
  return null;
}

/** Slug vigente de una dependencia a partir de un slug anterior (alias), o null. */
export async function resolverAliasDependencia(slug: string) {
  if (!/^[a-z0-9-]{1,80}$/.test(slug)) return null;
  const alias = await prisma.aliasDependencia.findUnique({ where: { slug }, select: { dependencia: { select: { slug: true, activa: true } } } });
  return alias?.dependencia.activa ? alias.dependencia.slug : null;
}

/**
 * Para filtros `?tramite=`: devuelve la clave vigente si se recibió una clave HMO o una anterior.
 * Si la clave no existe se devuelve tal cual (normalizada) para que el filtro no traiga resultados.
 */
export async function claveVigente(entrada: string | null | undefined): Promise<string | undefined> {
  if (!entrada) return undefined;
  const resuelto = await resolverTramitePorClave(entrada);
  return resuelto?.clave ?? normalizarClave(entrada) ?? "__clave-invalida__";
}
