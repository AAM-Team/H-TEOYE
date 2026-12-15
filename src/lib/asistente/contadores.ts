import "server-only";
import { prisma } from "@/lib/prisma";
import type { ModoRespuesta } from "./eventos";

/**
 * Contadores anónimos del asistente para la coordinación (panel → Asistente). Nunca guardan el texto de la pregunta
 * ni datos de quien pregunta: sólo el modo de respuesta, una clave y el día. Un error al contar no afecta la respuesta.
 */

/** Modos que cuentan como «sin respuesta». «rechazo» (intento de manipulación) no cuenta: no es un hueco del catálogo. */
export const MODOS_SIN_RESPUESTA: ModoRespuesta[] = ["sin_resultados", "fuera_de_ambito"];

/** Lo que más se parecía: clave HMO, «externo:<id>» o nada. Cualquier otra cosa se descarta. */
export function sospechadoValido(s: string | null | undefined) {
  return s && /^(HMO-\d{5}|externo:[a-z0-9_-]{1,40})$/.test(s) ? s : "";
}

const hoy = () => new Date(new Date().toISOString().slice(0, 10));

export async function contarSinRespuesta(modo: ModoRespuesta, sospechado: string | null | undefined) {
  if (!MODOS_SIN_RESPUESTA.includes(modo)) return;
  try {
    await prisma.$executeRaw`
      INSERT INTO "ConsultaSinRespuesta" ("modo", "sospechado", "dia", "conteo") VALUES (${modo}, ${sospechadoValido(sospechado)}, ${hoy()}, 1)
      ON CONFLICT ("modo", "sospechado", "dia") DO UPDATE SET "conteo" = "ConsultaSinRespuesta"."conteo" + 1`;
  } catch (e) {
    console.warn("[contadores] sin respuesta:", (e as Error).message.slice(0, 120));
  }
}

export async function contarValoracion(modo: ModoRespuesta, claveTramite: string | null, util: boolean) {
  await prisma.$executeRaw`
    INSERT INTO "ValoracionAsistente" ("modo", "claveTramite", "util", "dia", "conteo") VALUES (${modo}, ${claveTramite ?? ""}, ${util}, ${hoy()}, 1)
    ON CONFLICT ("modo", "claveTramite", "util", "dia") DO UPDATE SET "conteo" = "ValoracionAsistente"."conteo" + 1`;
}
