import { evaluacionesDemoDe, fechaDe, type EvaluacionDemo, type TramiteDemo } from "./generador";

const texto = (s: string | null) => (s == null ? "NULL" : `'${s.replace(/'/g, "''")}'`);
const marca = (d: Date) => `'${d.toISOString().slice(0, 19).replace("T", " ")}'`;

function fila(e: EvaluacionDemo) {
  const id = `demo-${e.folio.slice(5).toLowerCase()}`;
  const problemas = `'{${e.problemas.join(",")}}'`;
  const pago = e.pagoIndebido == null ? "NULL" : String(e.pagoIndebido);
  return `(${[texto(id), texto(e.folio), e.trato, e.claridad, e.facilidad, e.rapidez, e.satisfaccion, texto(e.canal), problemas, pago, texto(e.comentario), texto(e.estadoComentario), marca(fechaDe(e))].join(", ")})`;
}

/**
 * Contenido de seed.sql: evaluaciones DEMOSTRATIVAS (esDemo = true) para todos los trámites del catálogo.
 * Sólo sentencias INSERT, idempotentes (ON CONFLICT DO NOTHING sobre el folio de cada dependencia). Los trámites y las
 * dependencias vienen de la migración de datos del catálogo; no hay cuentas ni contraseñas.
 */
export function construirSeedSql(tramites: TramiteDemo[]): string {
  const ordenados = [...tramites].sort((a, b) => a.clave.localeCompare(b.clave));
  let total = 0;
  const bloques = ordenados.map((t) => {
    const filas = evaluacionesDemoDe(t);
    total += filas.length;
    return `-- ${t.clave} · ${filas.length} evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
${filas.map(fila).join(",\n")}
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = ${texto(t.clave)}
ON CONFLICT DO NOTHING;
`;
  });
  return `-- Datos DEMOSTRATIVOS de H-TEOYE para AWS Amplify (generado con npm run db:seed-sql; no lo edites a mano).
--
-- · Evaluaciones ficticias para los ${ordenados.length} trámites del catálogo (${total} en total), todas con esDemo = true y folios
--   «DEMO-…». El sitio las muestra como datos demostrativos. Algunos trámites reciben menos de 5 a propósito, para
--   ver el mensaje «Aún no hay suficientes evaluaciones».
-- · Sólo INSERT, idempotente: se puede ejecutar varias veces sin duplicar.
-- · NO crea cuentas ni contraseñas (ver seed-cuentas.sql, que no se sube a Git) y NO se ejecuta en producción.
-- · Requiere las dependencias y trámites de la migración «datos_catalogo», que Amplify aplica en cada despliegue.

${bloques.join("\n")}`;
}
