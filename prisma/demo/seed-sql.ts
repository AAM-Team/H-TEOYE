import { accionesDemo, USUARIO_MARCADOR, type AccionDemo } from "./acciones";
import { evaluacionesDemoDe, fechaDe, type EvaluacionDemo, type TramiteDemo } from "./generador";

const texto = (s: string | null) => (s == null ? "NULL" : `'${s.replace(/'/g, "''")}'`);
const marca = (d: Date) => `'${d.toISOString().slice(0, 19).replace("T", " ")}'`;

function fila(e: EvaluacionDemo) {
  const id = `demo-${e.folio.slice(5).toLowerCase()}`;
  const problemas = `'{${e.problemas.join(",")}}'`;
  const pago = e.pagoIndebido == null ? "NULL" : String(e.pagoIndebido);
  return `(${[texto(id), texto(e.folio), e.trato, e.claridad, e.facilidad, e.rapidez, e.satisfaccion, texto(e.canal), problemas, pago, texto(e.comentario), texto(e.estadoComentario), marca(fechaDe(e))].join(", ")})`;
}

const cuando = (d: Date | null) => (d ? `${marca(d)}::timestamp` : "NULL");

function sentenciaAccion(a: AccionDemo) {
  const m = USUARIO_MARCADOR;
  return `INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT ${texto(a.id)}, d."id", ${a.clave ? 't."id"' : "NULL"}, ${texto(a.titulo)}, ${texto(a.descripcion)}, ${texto(a.estado)}::"EstadoAccion", ${cuando(a.fechaCompromiso)}, u."id", ${a.validada}, ${a.validada ? 'u."id"' : "NULL"}, ${cuando(a.validadaEn)}, ${a.publicada}, ${cuando(a.publicadaEn)}, true, ${cuando(a.createdAt)}, ${cuando(a.createdAt)}
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = ${texto(m.email)}${a.clave ? `\nJOIN "Tramite" t ON t."clave" = ${texto(a.clave)} AND t."dependenciaId" = d."id"` : ""}
WHERE d."slug" = ${texto(a.dependenciaSlug)}
ON CONFLICT DO NOTHING;
`;
}

/**
 * Contenido de seed.sql: evaluaciones DEMOSTRATIVAS (esDemo = true) para todos los trámites del catálogo.
 * Sólo sentencias INSERT, idempotentes (ON CONFLICT DO NOTHING sobre el folio de cada dependencia). Los trámites y las
 * dependencias vienen de la migración de datos del catálogo; no hay cuentas ni contraseñas.
 */
export function construirSeedSql(catalogo: { tramites: (TramiteDemo & { orden: number })[]; dependencias: { slug: string }[] }): string {
  const tramites = catalogo.tramites;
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
  const acciones = accionesDemo(catalogo.dependencias, tramites.map((t) => ({ clave: t.clave, dependenciaSlug: t.dependenciaSlug, orden: t.orden })));
  const m = USUARIO_MARCADOR;
  const marcador = `-- Autor de las acciones de ejemplo: una cuenta de marcador SIN ACCESO (inactiva y con un valor que no es un hash de
-- contraseña, por lo que nadie puede iniciar sesión con ella). No es una cuenta del panel.
INSERT INTO "Usuario" ("id", "email", "nombre", "passwordHash", "rol", "dependenciaId", "activo", "updatedAt")
VALUES (${texto(m.id)}, ${texto(m.email)}, ${texto(m.nombre)}, ${texto(m.passwordHash)}, ${texto(m.rol)}::"Rol", NULL, false, CURRENT_TIMESTAMP)
ON CONFLICT ("email") DO NOTHING;
`;
  return `-- Datos DEMOSTRATIVOS de H-TEOYE para AWS Amplify (generado con npm run db:seed-sql; no lo edites a mano).
--
-- · Evaluaciones ficticias para los ${ordenados.length} trámites del catálogo (${total} en total), todas con esDemo = true y folios
--   «DEMO-…». El sitio las muestra como datos demostrativos. Algunos trámites reciben menos de 5 a propósito, para
--   ver el mensaje «Aún no hay suficientes evaluaciones».
-- · ${acciones.length} acciones de mejora de ejemplo (esDemo = true) para las ${catalogo.dependencias.length} dependencias, en los cuatro estados, publicadas y sin publicar.
-- · Sólo INSERT, idempotente: se puede ejecutar varias veces sin duplicar.
-- · NO crea cuentas con acceso ni contraseñas (ver seed-cuentas.sql, que no se sube a Git) y NO se ejecuta en producción.
-- · Requiere las dependencias y trámites de la migración «datos_catalogo», que Amplify aplica en cada despliegue.

${marcador}\n-- Acciones de mejora de ejemplo\n${acciones.map(sentenciaAccion).join("\n")}\n${bloques.join("\n")}`;
}
