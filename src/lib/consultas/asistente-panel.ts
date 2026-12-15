import "server-only";
import { CAMPOS, nombreTramite, tramitePorClave, type Campo } from "@/lib/asistente/catalogo";
import { ENTRADAS } from "@/lib/asistente/fuera-de-ambito";
import { prisma } from "@/lib/prisma";

/**
 * Datos del panel «Asistente» (sólo coordinación general): contadores anónimos de los últimos N días.
 * Ninguna tabla tiene texto de la conversación; aquí sólo se suman conteos por clave.
 */
export const DIAS_PANEL_ASISTENTE = 30;

const etiquetaTramite = (clave: string) => {
  const t = tramitePorClave(clave);
  return t ? nombreTramite(t) : clave;
};

/** «los requisitos» → «Requisitos» (para una tabla). */
function etiquetaCampo(campo: string) {
  const e = (CAMPOS[campo as Campo] ?? campo).replace(/^(el|la|los|las) /, "");
  return e.charAt(0).toUpperCase() + e.slice(1);
}

/** «externo:pasaporte» → «el pasaporte (otro nivel de gobierno)»; clave HMO → nombre; vacío → «sin parecido». */
export function etiquetaSospechado(s: string) {
  if (!s) return "Sin ningún trámite parecido";
  if (s.startsWith("externo:")) {
    const e = ENTRADAS.find((x) => x.id === s.slice(8));
    return `${e?.entidad ?? s.slice(8)} (otro nivel de gobierno)`;
  }
  return `Parecido a: ${etiquetaTramite(s)}`;
}

export async function datosPanelAsistente(dias = DIAS_PANEL_ASISTENTE) {
  const desde = new Date(Date.now() - dias * 24 * 60 * 60_000);
  desde.setUTCHours(0, 0, 0, 0);
  const [faltantes, sinRespuesta, valoraciones] = await Promise.all([
    prisma.faltanteCatalogo.groupBy({ by: ["claveTramite", "campo"], where: { dia: { gte: desde } }, _sum: { conteo: true } }),
    prisma.consultaSinRespuesta.groupBy({ by: ["modo", "sospechado"], where: { dia: { gte: desde } }, _sum: { conteo: true } }),
    prisma.valoracionAsistente.groupBy({ by: ["modo", "util"], where: { dia: { gte: desde } }, _sum: { conteo: true } }),
  ]);
  const porModo = new Map<string, { si: number; no: number }>();
  for (const v of valoraciones) {
    const fila = porModo.get(v.modo) ?? { si: 0, no: 0 };
    fila[v.util ? "si" : "no"] += v._sum.conteo ?? 0;
    porModo.set(v.modo, fila);
  }
  return {
    desde,
    faltantes: faltantes
      .map((f) => ({ clave: f.claveTramite, tramite: etiquetaTramite(f.claveTramite), campo: etiquetaCampo(f.campo), conteo: f._sum.conteo ?? 0 }))
      .sort((a, b) => b.conteo - a.conteo)
      .slice(0, 50),
    sinRespuesta: sinRespuesta
      .map((s) => ({ modo: s.modo, sospechado: s.sospechado, etiqueta: etiquetaSospechado(s.sospechado), conteo: s._sum.conteo ?? 0 }))
      .sort((a, b) => b.conteo - a.conteo)
      .slice(0, 50),
    valoraciones: [...porModo.entries()].map(([modo, v]) => ({ modo, ...v, total: v.si + v.no })).sort((a, b) => b.total - a.total),
  };
}
