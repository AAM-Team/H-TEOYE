/**
 * Interruptor del laboratorio de Sol (/laboratorio y /api/laboratorio/*).
 * Sólo existe fuera de producción y con ASISTENTE_LAB=1. En producción siempre responde 404, aunque la variable
 * esté puesta: el laboratorio muestra puntajes y decisiones internas que no son para el público.
 */
export function laboratorioActivo(entorno: { NODE_ENV?: string; ASISTENTE_LAB?: string } = process.env) {
  return entorno.NODE_ENV !== "production" && entorno.ASISTENTE_LAB === "1";
}
