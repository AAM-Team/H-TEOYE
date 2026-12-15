-- Datos DEMOSTRATIVOS de H-TEOYE para AWS Amplify (generado con npm run db:seed-sql; no lo edites a mano).
--
-- · Evaluaciones ficticias para los 197 trámites del catálogo (2815 en total), todas con esDemo = true y folios
--   «DEMO-…». El sitio las muestra como datos demostrativos. Algunos trámites reciben menos de 5 a propósito, para
--   ver el mensaje «Aún no hay suficientes evaluaciones».
-- · 49 acciones de mejora de ejemplo (esDemo = true) para las 21 dependencias, en los cuatro estados, publicadas y sin publicar.
-- · Sólo INSERT, idempotente: se puede ejecutar varias veces sin duplicar.
-- · NO crea cuentas con acceso ni contraseñas (ver seed-cuentas.sql, que no se sube a Git) y NO se ejecuta en producción.
-- · Requiere las dependencias y trámites de la migración «datos_catalogo», que Amplify aplica en cada despliegue.

-- Autor de las acciones de ejemplo: una cuenta de marcador SIN ACCESO (inactiva y con un valor que no es un hash de
-- contraseña, por lo que nadie puede iniciar sesión con ella). No es una cuenta del panel.
INSERT INTO "Usuario" ("id", "email", "nombre", "passwordHash", "rol", "dependenciaId", "activo", "updatedAt")
VALUES ('demo-sin-acceso', 'demo-sin-acceso@hteoye.example', 'Equipo demostrativo (sin acceso)', '!sin-acceso', 'ADMINISTRADOR'::"Rol", NULL, false, CURRENT_TIMESTAMP)
ON CONFLICT ("email") DO NOTHING;

-- Acciones de mejora de ejemplo
INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-01-1', d."id", NULL, 'Turnos por mensaje para reducir filas', 'Ejemplo demostrativo: Probar un sistema de turnos que avise por mensaje cuando se acerque el turno, en la oficina con más espera.', 'CONCLUIDA'::"EstadoAccion", '2026-11-16 18:00:00'::timestamp, u."id", true, u."id", '2026-10-19 18:00:00'::timestamp, true, '2026-10-20 18:00:00'::timestamp, true, '2026-10-10 18:00:00'::timestamp, '2026-10-10 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
WHERE d."slug" = 'agua-de-hermosillo'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-01-2', d."id", NULL, 'Capacitación en trato y atención ciudadana', 'Ejemplo demostrativo: Taller para el personal de ventanilla sobre trato respetuoso, lenguaje claro y orientación al público.', 'EN_PROCESO'::"EstadoAccion", '2027-03-16 18:00:00'::timestamp, u."id", true, u."id", '2026-10-18 18:00:00'::timestamp, true, '2026-10-19 18:00:00'::timestamp, true, '2026-10-13 18:00:00'::timestamp, '2026-10-13 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
WHERE d."slug" = 'agua-de-hermosillo'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-01-3', d."id", t."id", 'Formato único y descargable', 'Ejemplo demostrativo: Unificar el formato de solicitud y publicarlo para llenarlo antes de ir a la oficina.', 'EN_PROCESO'::"EstadoAccion", '2027-01-20 18:00:00'::timestamp, u."id", true, u."id", '2026-06-28 18:00:00'::timestamp, true, '2026-06-30 18:00:00'::timestamp, true, '2026-06-24 18:00:00'::timestamp, '2026-06-24 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
JOIN "Tramite" t ON t."clave" = 'HMO-00449' AND t."dependenciaId" = d."id"
WHERE d."slug" = 'agua-de-hermosillo'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-02-1', d."id", NULL, 'Capacitación en trato y atención ciudadana', 'Ejemplo demostrativo: Taller para el personal de ventanilla sobre trato respetuoso, lenguaje claro y orientación al público.', 'EN_REVISION'::"EstadoAccion", '2027-02-20 18:00:00'::timestamp, u."id", false, NULL, NULL, false, NULL, true, '2026-07-21 18:00:00'::timestamp, '2026-07-21 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
WHERE d."slug" = 'atencion-a-la-mujer'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-02-2', d."id", t."id", 'Revisión de requisitos repetidos', 'Ejemplo demostrativo: Revisar qué documentos ya tiene el Ayuntamiento para dejar de pedirlos de nuevo a la persona solicitante.', 'PENDIENTE'::"EstadoAccion", '2027-03-03 18:00:00'::timestamp, u."id", false, NULL, NULL, false, NULL, true, '2026-08-15 18:00:00'::timestamp, '2026-08-15 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
JOIN "Tramite" t ON t."clave" = 'HMO-00496' AND t."dependenciaId" = d."id"
WHERE d."slug" = 'atencion-a-la-mujer'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-03-1', d."id", t."id", 'Aviso de que el trámite no cobra de más', 'Ejemplo demostrativo: Carteles y mensajes que indiquen el costo oficial y que ninguna persona servidora puede pedir pagos fuera de caja.', 'EN_PROCESO'::"EstadoAccion", '2026-12-11 18:00:00'::timestamp, u."id", true, u."id", '2026-07-20 18:00:00'::timestamp, true, '2026-07-20 18:00:00'::timestamp, true, '2026-07-18 18:00:00'::timestamp, '2026-07-18 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
JOIN "Tramite" t ON t."clave" = 'HMO-00349' AND t."dependenciaId" = d."id"
WHERE d."slug" = 'atencion-ciudadana'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-03-2', d."id", NULL, 'Atención telefónica en horario ampliado', 'Ejemplo demostrativo: Ampliar el horario de la línea telefónica y confirmar que los números publicados en el portal contestan.', 'EN_REVISION'::"EstadoAccion", '2027-01-23 18:00:00'::timestamp, u."id", false, NULL, NULL, false, NULL, true, '2026-11-02 18:00:00'::timestamp, '2026-11-02 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
WHERE d."slug" = 'atencion-ciudadana'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-04-1', d."id", NULL, 'Módulo de orientación en la entrada', 'Ejemplo demostrativo: Una persona orientadora que indique a qué ventanilla ir y qué documentos llevar, para evitar que envíen a la gente de una ventanilla a otra.', 'CONCLUIDA'::"EstadoAccion", '2026-12-09 18:00:00'::timestamp, u."id", true, u."id", '2026-09-02 18:00:00'::timestamp, true, '2026-09-02 18:00:00'::timestamp, true, '2026-08-27 18:00:00'::timestamp, '2026-08-27 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
WHERE d."slug" = 'concertacion-obra-publica'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-04-2', d."id", NULL, 'Turnos por mensaje para reducir filas', 'Ejemplo demostrativo: Probar un sistema de turnos que avise por mensaje cuando se acerque el turno, en la oficina con más espera.', 'EN_PROCESO'::"EstadoAccion", '2027-04-10 18:00:00'::timestamp, u."id", true, u."id", '2026-07-20 18:00:00'::timestamp, true, '2026-07-21 18:00:00'::timestamp, true, '2026-07-13 18:00:00'::timestamp, '2026-07-13 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
WHERE d."slug" = 'concertacion-obra-publica'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-04-3', d."id", t."id", 'Aviso de que el trámite no cobra de más', 'Ejemplo demostrativo: Carteles y mensajes que indiquen el costo oficial y que ninguna persona servidora puede pedir pagos fuera de caja.', 'EN_PROCESO'::"EstadoAccion", '2027-02-23 18:00:00'::timestamp, u."id", true, u."id", '2026-09-17 18:00:00'::timestamp, true, '2026-09-17 18:00:00'::timestamp, true, '2026-09-10 18:00:00'::timestamp, '2026-09-10 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
JOIN "Tramite" t ON t."clave" = 'HMO-00314' AND t."dependenciaId" = d."id"
WHERE d."slug" = 'concertacion-obra-publica'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-05-1', d."id", NULL, 'Atención telefónica en horario ampliado', 'Ejemplo demostrativo: Ampliar el horario de la línea telefónica y confirmar que los números publicados en el portal contestan.', 'EN_REVISION'::"EstadoAccion", '2027-03-05 18:00:00'::timestamp, u."id", false, NULL, NULL, false, NULL, true, '2026-09-22 18:00:00'::timestamp, '2026-09-22 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
WHERE d."slug" = 'contraloria-municipal'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-05-2', d."id", NULL, 'Capacitación en trato y atención ciudadana', 'Ejemplo demostrativo: Taller para el personal de ventanilla sobre trato respetuoso, lenguaje claro y orientación al público.', 'PENDIENTE'::"EstadoAccion", '2027-04-08 18:00:00'::timestamp, u."id", false, NULL, NULL, false, NULL, true, '2026-07-24 18:00:00'::timestamp, '2026-07-24 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
WHERE d."slug" = 'contraloria-municipal'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-06-1', d."id", NULL, 'Turnos por mensaje para reducir filas', 'Ejemplo demostrativo: Probar un sistema de turnos que avise por mensaje cuando se acerque el turno, en la oficina con más espera.', 'EN_PROCESO'::"EstadoAccion", '2026-12-03 18:00:00'::timestamp, u."id", true, u."id", '2026-08-11 18:00:00'::timestamp, true, '2026-08-12 18:00:00'::timestamp, true, '2026-08-06 18:00:00'::timestamp, '2026-08-06 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
WHERE d."slug" = 'cultura-y-arte'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-06-2', d."id", t."id", 'Seguimiento del trámite con folio', 'Ejemplo demostrativo: Entregar un folio al iniciar el trámite y permitir consultar su avance por teléfono o en línea.', 'EN_REVISION'::"EstadoAccion", '2027-04-06 18:00:00'::timestamp, u."id", false, NULL, NULL, false, NULL, true, '2026-09-12 18:00:00'::timestamp, '2026-09-12 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
JOIN "Tramite" t ON t."clave" = 'HMO-00458' AND t."dependenciaId" = d."id"
WHERE d."slug" = 'cultura-y-arte'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-07-1', d."id", NULL, 'Capacitación en trato y atención ciudadana', 'Ejemplo demostrativo: Taller para el personal de ventanilla sobre trato respetuoso, lenguaje claro y orientación al público.', 'CONCLUIDA'::"EstadoAccion", '2026-11-03 18:00:00'::timestamp, u."id", true, u."id", '2026-08-22 18:00:00'::timestamp, true, '2026-08-22 18:00:00'::timestamp, true, '2026-08-16 18:00:00'::timestamp, '2026-08-16 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
WHERE d."slug" = 'dif-hermosillo'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-07-2', d."id", t."id", 'Seguimiento del trámite con folio', 'Ejemplo demostrativo: Entregar un folio al iniciar el trámite y permitir consultar su avance por teléfono o en línea.', 'EN_PROCESO'::"EstadoAccion", '2027-01-31 18:00:00'::timestamp, u."id", true, u."id", '2026-11-23 18:00:00'::timestamp, true, '2026-11-25 18:00:00'::timestamp, true, '2026-11-14 18:00:00'::timestamp, '2026-11-14 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
JOIN "Tramite" t ON t."clave" = 'HMO-00399' AND t."dependenciaId" = d."id"
WHERE d."slug" = 'dif-hermosillo'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-07-3', d."id", t."id", 'Formato único y descargable', 'Ejemplo demostrativo: Unificar el formato de solicitud y publicarlo para llenarlo antes de ir a la oficina.', 'EN_PROCESO'::"EstadoAccion", '2027-01-02 18:00:00'::timestamp, u."id", true, u."id", '2026-08-12 18:00:00'::timestamp, true, '2026-08-13 18:00:00'::timestamp, true, '2026-08-06 18:00:00'::timestamp, '2026-08-06 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
JOIN "Tramite" t ON t."clave" = 'HMO-00274' AND t."dependenciaId" = d."id"
WHERE d."slug" = 'dif-hermosillo'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-08-1', d."id", t."id", 'Aviso de que el trámite no cobra de más', 'Ejemplo demostrativo: Carteles y mensajes que indiquen el costo oficial y que ninguna persona servidora puede pedir pagos fuera de caja.', 'EN_REVISION'::"EstadoAccion", '2027-03-21 18:00:00'::timestamp, u."id", true, u."id", '2026-07-15 18:00:00'::timestamp, true, '2026-07-15 18:00:00'::timestamp, true, '2026-07-08 18:00:00'::timestamp, '2026-07-08 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
JOIN "Tramite" t ON t."clave" = 'HMO-00460' AND t."dependenciaId" = d."id"
WHERE d."slug" = 'energia-y-cambio-climatico'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-08-2', d."id", NULL, 'Módulo de orientación en la entrada', 'Ejemplo demostrativo: Una persona orientadora que indique a qué ventanilla ir y qué documentos llevar, para evitar que envíen a la gente de una ventanilla a otra.', 'PENDIENTE'::"EstadoAccion", '2027-04-07 18:00:00'::timestamp, u."id", false, NULL, NULL, false, NULL, true, '2026-10-20 18:00:00'::timestamp, '2026-10-20 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
WHERE d."slug" = 'energia-y-cambio-climatico'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-09-1', d."id", t."id", 'Revisión de requisitos repetidos', 'Ejemplo demostrativo: Revisar qué documentos ya tiene el Ayuntamiento para dejar de pedirlos de nuevo a la persona solicitante.', 'EN_PROCESO'::"EstadoAccion", '2027-02-09 18:00:00'::timestamp, u."id", true, u."id", '2026-10-31 18:00:00'::timestamp, true, '2026-10-31 18:00:00'::timestamp, true, '2026-10-22 18:00:00'::timestamp, '2026-10-22 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
JOIN "Tramite" t ON t."clave" = 'HMO-00522' AND t."dependenciaId" = d."id"
WHERE d."slug" = 'inspeccion-y-vigilancia'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-09-2', d."id", NULL, 'Atención telefónica en horario ampliado', 'Ejemplo demostrativo: Ampliar el horario de la línea telefónica y confirmar que los números publicados en el portal contestan.', 'EN_REVISION'::"EstadoAccion", '2027-02-04 18:00:00'::timestamp, u."id", false, NULL, NULL, false, NULL, true, '2026-10-05 18:00:00'::timestamp, '2026-10-05 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
WHERE d."slug" = 'inspeccion-y-vigilancia'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-10-1', d."id", t."id", 'Formato único y descargable', 'Ejemplo demostrativo: Unificar el formato de solicitud y publicarlo para llenarlo antes de ir a la oficina.', 'CONCLUIDA'::"EstadoAccion", '2026-11-04 18:00:00'::timestamp, u."id", true, u."id", '2026-10-05 18:00:00'::timestamp, true, '2026-10-05 18:00:00'::timestamp, true, '2026-09-30 18:00:00'::timestamp, '2026-09-30 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
JOIN "Tramite" t ON t."clave" = 'HMO-00330' AND t."dependenciaId" = d."id"
WHERE d."slug" = 'instituto-del-deporte'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-10-2', d."id", NULL, 'Horario extendido en temporada alta', 'Ejemplo demostrativo: Abrir más horas en los días y meses de mayor demanda, y avisarlo con anticipación en el portal.', 'EN_PROCESO'::"EstadoAccion", '2027-03-30 18:00:00'::timestamp, u."id", true, u."id", '2026-11-18 18:00:00'::timestamp, true, '2026-11-19 18:00:00'::timestamp, true, '2026-11-11 18:00:00'::timestamp, '2026-11-11 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
WHERE d."slug" = 'instituto-del-deporte'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-10-3', d."id", t."id", 'Revisión de requisitos repetidos', 'Ejemplo demostrativo: Revisar qué documentos ya tiene el Ayuntamiento para dejar de pedirlos de nuevo a la persona solicitante.', 'EN_PROCESO'::"EstadoAccion", '2026-12-02 18:00:00'::timestamp, u."id", true, u."id", '2026-08-07 18:00:00'::timestamp, true, '2026-08-09 18:00:00'::timestamp, true, '2026-08-02 18:00:00'::timestamp, '2026-08-02 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
JOIN "Tramite" t ON t."clave" = 'HMO-00329' AND t."dependenciaId" = d."id"
WHERE d."slug" = 'instituto-del-deporte'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-11-1', d."id", NULL, 'Horario extendido en temporada alta', 'Ejemplo demostrativo: Abrir más horas en los días y meses de mayor demanda, y avisarlo con anticipación en el portal.', 'EN_REVISION'::"EstadoAccion", '2027-04-03 18:00:00'::timestamp, u."id", false, NULL, NULL, false, NULL, true, '2026-09-27 18:00:00'::timestamp, '2026-09-27 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
WHERE d."slug" = 'oficialia-mayor'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-11-2', d."id", NULL, 'Capacitación en trato y atención ciudadana', 'Ejemplo demostrativo: Taller para el personal de ventanilla sobre trato respetuoso, lenguaje claro y orientación al público.', 'PENDIENTE'::"EstadoAccion", '2027-01-14 18:00:00'::timestamp, u."id", false, NULL, NULL, false, NULL, true, '2026-11-14 18:00:00'::timestamp, '2026-11-14 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
WHERE d."slug" = 'oficialia-mayor'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-12-1', d."id", NULL, 'Capacitación en trato y atención ciudadana', 'Ejemplo demostrativo: Taller para el personal de ventanilla sobre trato respetuoso, lenguaje claro y orientación al público.', 'EN_PROCESO'::"EstadoAccion", '2026-12-06 18:00:00'::timestamp, u."id", true, u."id", '2026-11-14 18:00:00'::timestamp, true, '2026-11-15 18:00:00'::timestamp, true, '2026-11-09 18:00:00'::timestamp, '2026-11-09 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
WHERE d."slug" = 'ordenamiento-y-desarrollo-urbano'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-12-2', d."id", t."id", 'Revisión de requisitos repetidos', 'Ejemplo demostrativo: Revisar qué documentos ya tiene el Ayuntamiento para dejar de pedirlos de nuevo a la persona solicitante.', 'EN_REVISION'::"EstadoAccion", '2027-02-20 18:00:00'::timestamp, u."id", false, NULL, NULL, false, NULL, true, '2026-08-22 18:00:00'::timestamp, '2026-08-22 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
JOIN "Tramite" t ON t."clave" = 'HMO-00175' AND t."dependenciaId" = d."id"
WHERE d."slug" = 'ordenamiento-y-desarrollo-urbano'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-13-1', d."id", t."id", 'Revisión de requisitos repetidos', 'Ejemplo demostrativo: Revisar qué documentos ya tiene el Ayuntamiento para dejar de pedirlos de nuevo a la persona solicitante.', 'CONCLUIDA'::"EstadoAccion", '2026-11-04 18:00:00'::timestamp, u."id", true, u."id", '2026-08-06 18:00:00'::timestamp, true, '2026-08-06 18:00:00'::timestamp, true, '2026-08-02 18:00:00'::timestamp, '2026-08-02 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
JOIN "Tramite" t ON t."clave" = 'HMO-00136' AND t."dependenciaId" = d."id"
WHERE d."slug" = 'participacion-ciudadana'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-13-2', d."id", NULL, 'Atención telefónica en horario ampliado', 'Ejemplo demostrativo: Ampliar el horario de la línea telefónica y confirmar que los números publicados en el portal contestan.', 'EN_PROCESO'::"EstadoAccion", '2027-03-28 18:00:00'::timestamp, u."id", true, u."id", '2026-06-30 18:00:00'::timestamp, true, '2026-07-02 18:00:00'::timestamp, true, '2026-06-24 18:00:00'::timestamp, '2026-06-24 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
WHERE d."slug" = 'participacion-ciudadana'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-13-3', d."id", NULL, 'Turnos por mensaje para reducir filas', 'Ejemplo demostrativo: Probar un sistema de turnos que avise por mensaje cuando se acerque el turno, en la oficina con más espera.', 'EN_PROCESO'::"EstadoAccion", '2027-04-06 18:00:00'::timestamp, u."id", true, u."id", '2026-10-03 18:00:00'::timestamp, true, '2026-10-03 18:00:00'::timestamp, true, '2026-09-28 18:00:00'::timestamp, '2026-09-28 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
WHERE d."slug" = 'participacion-ciudadana'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-14-1', d."id", t."id", 'Formato único y descargable', 'Ejemplo demostrativo: Unificar el formato de solicitud y publicarlo para llenarlo antes de ir a la oficina.', 'EN_REVISION'::"EstadoAccion", '2027-01-02 18:00:00'::timestamp, u."id", true, u."id", '2026-10-30 18:00:00'::timestamp, true, '2026-10-30 18:00:00'::timestamp, true, '2026-10-24 18:00:00'::timestamp, '2026-10-24 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
JOIN "Tramite" t ON t."clave" = 'HMO-00543' AND t."dependenciaId" = d."id"
WHERE d."slug" = 'planeacion-urbana-y-movilidad'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-14-2', d."id", NULL, 'Turnos por mensaje para reducir filas', 'Ejemplo demostrativo: Probar un sistema de turnos que avise por mensaje cuando se acerque el turno, en la oficina con más espera.', 'PENDIENTE'::"EstadoAccion", '2027-01-07 18:00:00'::timestamp, u."id", false, NULL, NULL, false, NULL, true, '2026-09-27 18:00:00'::timestamp, '2026-09-27 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
WHERE d."slug" = 'planeacion-urbana-y-movilidad'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-15-1', d."id", t."id", 'Requisitos visibles en ventanilla y en línea', 'Ejemplo demostrativo: Colocar la lista de requisitos en cada ventanilla y publicar la misma lista en el portal de trámites, para reducir las visitas repetidas.', 'EN_PROCESO'::"EstadoAccion", '2027-02-13 18:00:00'::timestamp, u."id", true, u."id", '2026-10-13 18:00:00'::timestamp, true, '2026-10-13 18:00:00'::timestamp, true, '2026-10-06 18:00:00'::timestamp, '2026-10-06 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
JOIN "Tramite" t ON t."clave" = 'HMO-00358' AND t."dependenciaId" = d."id"
WHERE d."slug" = 'promotora-inmobiliaria'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-15-2', d."id", NULL, 'Horario extendido en temporada alta', 'Ejemplo demostrativo: Abrir más horas en los días y meses de mayor demanda, y avisarlo con anticipación en el portal.', 'EN_REVISION'::"EstadoAccion", '2027-03-18 18:00:00'::timestamp, u."id", true, u."id", '2026-09-10 18:00:00'::timestamp, true, '2026-09-11 18:00:00'::timestamp, true, '2026-09-02 18:00:00'::timestamp, '2026-09-02 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
WHERE d."slug" = 'promotora-inmobiliaria'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-16-1', d."id", NULL, 'Turnos por mensaje para reducir filas', 'Ejemplo demostrativo: Probar un sistema de turnos que avise por mensaje cuando se acerque el turno, en la oficina con más espera.', 'CONCLUIDA'::"EstadoAccion", '2026-12-07 18:00:00'::timestamp, u."id", true, u."id", '2026-07-21 18:00:00'::timestamp, true, '2026-07-22 18:00:00'::timestamp, true, '2026-07-17 18:00:00'::timestamp, '2026-07-17 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
WHERE d."slug" = 'secretaria-del-ayuntamiento'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-16-2', d."id", NULL, 'Capacitación en trato y atención ciudadana', 'Ejemplo demostrativo: Taller para el personal de ventanilla sobre trato respetuoso, lenguaje claro y orientación al público.', 'EN_PROCESO'::"EstadoAccion", '2027-04-13 18:00:00'::timestamp, u."id", true, u."id", '2026-10-18 18:00:00'::timestamp, true, '2026-10-19 18:00:00'::timestamp, true, '2026-10-13 18:00:00'::timestamp, '2026-10-13 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
WHERE d."slug" = 'secretaria-del-ayuntamiento'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-16-3', d."id", NULL, 'Módulo de orientación en la entrada', 'Ejemplo demostrativo: Una persona orientadora que indique a qué ventanilla ir y qué documentos llevar, para evitar que envíen a la gente de una ventanilla a otra.', 'EN_PROCESO'::"EstadoAccion", '2027-01-03 18:00:00'::timestamp, u."id", true, u."id", '2026-08-29 18:00:00'::timestamp, true, '2026-08-29 18:00:00'::timestamp, true, '2026-08-22 18:00:00'::timestamp, '2026-08-22 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
WHERE d."slug" = 'secretaria-del-ayuntamiento'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-17-1', d."id", NULL, 'Capacitación en trato y atención ciudadana', 'Ejemplo demostrativo: Taller para el personal de ventanilla sobre trato respetuoso, lenguaje claro y orientación al público.', 'EN_REVISION'::"EstadoAccion", '2026-12-31 18:00:00'::timestamp, u."id", true, u."id", '2026-11-08 18:00:00'::timestamp, true, '2026-11-09 18:00:00'::timestamp, true, '2026-11-03 18:00:00'::timestamp, '2026-11-03 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
WHERE d."slug" = 'seguridad-publica-transito'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-17-2', d."id", NULL, 'Módulo de orientación en la entrada', 'Ejemplo demostrativo: Una persona orientadora que indique a qué ventanilla ir y qué documentos llevar, para evitar que envíen a la gente de una ventanilla a otra.', 'PENDIENTE'::"EstadoAccion", '2027-01-03 18:00:00'::timestamp, u."id", false, NULL, NULL, false, NULL, true, '2026-08-27 18:00:00'::timestamp, '2026-08-27 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
WHERE d."slug" = 'seguridad-publica-transito'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-18-1', d."id", t."id", 'Aviso de que el trámite no cobra de más', 'Ejemplo demostrativo: Carteles y mensajes que indiquen el costo oficial y que ninguna persona servidora puede pedir pagos fuera de caja.', 'EN_PROCESO'::"EstadoAccion", '2026-11-26 18:00:00'::timestamp, u."id", true, u."id", '2026-10-13 18:00:00'::timestamp, true, '2026-10-13 18:00:00'::timestamp, true, '2026-10-11 18:00:00'::timestamp, '2026-10-11 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
JOIN "Tramite" t ON t."clave" = 'HMO-00124' AND t."dependenciaId" = d."id"
WHERE d."slug" = 'servicios-publicos-municipales'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-18-2', d."id", t."id", 'Formato único y descargable', 'Ejemplo demostrativo: Unificar el formato de solicitud y publicarlo para llenarlo antes de ir a la oficina.', 'EN_REVISION'::"EstadoAccion", '2027-03-06 18:00:00'::timestamp, u."id", false, NULL, NULL, false, NULL, true, '2026-07-12 18:00:00'::timestamp, '2026-07-12 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
JOIN "Tramite" t ON t."clave" = 'HMO-00124' AND t."dependenciaId" = d."id"
WHERE d."slug" = 'servicios-publicos-municipales'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-19-1', d."id", t."id", 'Revisión de requisitos repetidos', 'Ejemplo demostrativo: Revisar qué documentos ya tiene el Ayuntamiento para dejar de pedirlos de nuevo a la persona solicitante.', 'CONCLUIDA'::"EstadoAccion", '2026-11-26 18:00:00'::timestamp, u."id", true, u."id", '2026-07-09 18:00:00'::timestamp, true, '2026-07-10 18:00:00'::timestamp, true, '2026-07-04 18:00:00'::timestamp, '2026-07-04 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
JOIN "Tramite" t ON t."clave" = 'HMO-00523' AND t."dependenciaId" = d."id"
WHERE d."slug" = 'sindicatura-municipal'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-19-2', d."id", NULL, 'Turnos por mensaje para reducir filas', 'Ejemplo demostrativo: Probar un sistema de turnos que avise por mensaje cuando se acerque el turno, en la oficina con más espera.', 'EN_PROCESO'::"EstadoAccion", '2027-03-08 18:00:00'::timestamp, u."id", true, u."id", '2026-10-12 18:00:00'::timestamp, true, '2026-10-12 18:00:00'::timestamp, true, '2026-10-09 18:00:00'::timestamp, '2026-10-09 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
WHERE d."slug" = 'sindicatura-municipal'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-19-3', d."id", t."id", 'Aviso de que el trámite no cobra de más', 'Ejemplo demostrativo: Carteles y mensajes que indiquen el costo oficial y que ninguna persona servidora puede pedir pagos fuera de caja.', 'EN_PROCESO'::"EstadoAccion", '2026-11-26 18:00:00'::timestamp, u."id", true, u."id", '2026-10-15 18:00:00'::timestamp, true, '2026-10-17 18:00:00'::timestamp, true, '2026-10-08 18:00:00'::timestamp, '2026-10-08 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
JOIN "Tramite" t ON t."clave" = 'HMO-00003' AND t."dependenciaId" = d."id"
WHERE d."slug" = 'sindicatura-municipal'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-20-1', d."id", t."id", 'Formato único y descargable', 'Ejemplo demostrativo: Unificar el formato de solicitud y publicarlo para llenarlo antes de ir a la oficina.', 'EN_REVISION'::"EstadoAccion", '2027-01-07 18:00:00'::timestamp, u."id", false, NULL, NULL, false, NULL, true, '2026-09-14 18:00:00'::timestamp, '2026-09-14 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
JOIN "Tramite" t ON t."clave" = 'HMO-00483' AND t."dependenciaId" = d."id"
WHERE d."slug" = 'tesoreria-municipal'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-20-2', d."id", NULL, 'Turnos por mensaje para reducir filas', 'Ejemplo demostrativo: Probar un sistema de turnos que avise por mensaje cuando se acerque el turno, en la oficina con más espera.', 'PENDIENTE'::"EstadoAccion", '2027-03-27 18:00:00'::timestamp, u."id", false, NULL, NULL, false, NULL, true, '2026-08-24 18:00:00'::timestamp, '2026-08-24 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
WHERE d."slug" = 'tesoreria-municipal'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-21-1', d."id", NULL, 'Turnos por mensaje para reducir filas', 'Ejemplo demostrativo: Probar un sistema de turnos que avise por mensaje cuando se acerque el turno, en la oficina con más espera.', 'EN_PROCESO'::"EstadoAccion", '2027-02-28 18:00:00'::timestamp, u."id", true, u."id", '2026-06-28 18:00:00'::timestamp, true, '2026-06-30 18:00:00'::timestamp, true, '2026-06-24 18:00:00'::timestamp, '2026-06-24 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
WHERE d."slug" = 'transparencia'
ON CONFLICT DO NOTHING;

INSERT INTO "AccionMejora" ("id", "dependenciaId", "tramiteId", "titulo", "descripcion", "estado", "fechaCompromiso", "creadoPorId", "validada", "validadaPorId", "validadaEn", "publicada", "publicadaEn", "esDemo", "createdAt", "updatedAt")
SELECT 'demo-accion-21-2', d."id", t."id", 'Seguimiento del trámite con folio', 'Ejemplo demostrativo: Entregar un folio al iniciar el trámite y permitir consultar su avance por teléfono o en línea.', 'EN_REVISION'::"EstadoAccion", '2027-01-16 18:00:00'::timestamp, u."id", true, u."id", '2026-08-31 18:00:00'::timestamp, true, '2026-09-02 18:00:00'::timestamp, true, '2026-08-28 18:00:00'::timestamp, '2026-08-28 18:00:00'::timestamp
FROM "Dependencia" d
JOIN "Usuario" u ON u."email" = 'demo-sin-acceso@hteoye.example'
JOIN "Tramite" t ON t."clave" = 'HMO-00361' AND t."dependenciaId" = d."id"
WHERE d."slug" = 'transparencia'
ON CONFLICT DO NOTHING;

-- HMO-00002 · 12 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00002-001', 'DEMO-00002-001', 4, 3, 2, 3, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-06-25 16:18:05'),
('demo-00002-002', 'DEMO-00002-002', 3, 2, 2, 4, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-08-17 09:20:00'),
('demo-00002-003', 'DEMO-00002-003', 3, 3, 2, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-11-10 17:11:34'),
('demo-00002-004', 'DEMO-00002-004', 4, 4, 2, 2, 4, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-01 12:02:30'),
('demo-00002-005', 'DEMO-00002-005', 3, 4, 2, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-08-20 09:33:17'),
('demo-00002-006', 'DEMO-00002-006', 5, 3, 3, 4, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-30 16:30:55'),
('demo-00002-007', 'DEMO-00002-007', 3, 3, 3, 2, 2, 'EN_LINEA', '{PLATAFORMA_FALLA,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-04 17:47:33'),
('demo-00002-008', 'DEMO-00002-008', 4, 4, 4, 2, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-08-05 09:00:17'),
('demo-00002-009', 'DEMO-00002-009', 3, 4, 2, 2, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-19 09:54:31'),
('demo-00002-010', 'DEMO-00002-010', 4, 4, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-11-05 09:53:49'),
('demo-00002-011', 'DEMO-00002-011', 4, 3, 4, 4, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-09-11 13:38:19'),
('demo-00002-012', 'DEMO-00002-012', 3, 4, 4, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-14 10:38:44')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00002'
ON CONFLICT DO NOTHING;

-- HMO-00003 · 14 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00003-001', 'DEMO-00003-001', 4, 4, 2, 2, 3, 'EN_LINEA', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-11-10 15:36:36'),
('demo-00003-002', 'DEMO-00003-002', 4, 3, 3, 2, 3, 'EN_LINEA', '{}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-07-31 15:48:54'),
('demo-00003-003', 'DEMO-00003-003', 3, 4, 4, 4, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-11 09:58:45'),
('demo-00003-004', 'DEMO-00003-004', 3, 4, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-14 16:57:54'),
('demo-00003-005', 'DEMO-00003-005', 4, 2, 3, 3, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-07 17:07:30'),
('demo-00003-006', 'DEMO-00003-006', 3, 3, 3, 2, 4, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-08 08:52:01'),
('demo-00003-007', 'DEMO-00003-007', 3, 4, 2, 4, 4, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-23 12:29:21'),
('demo-00003-008', 'DEMO-00003-008', 5, 4, 2, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-23 15:32:28'),
('demo-00003-009', 'DEMO-00003-009', 3, 4, 3, 2, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-22 13:13:31'),
('demo-00003-010', 'DEMO-00003-010', 4, 4, 3, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-26 17:30:30'),
('demo-00003-011', 'DEMO-00003-011', 4, 2, 2, 3, 2, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-07-24 08:47:04'),
('demo-00003-012', 'DEMO-00003-012', 5, 3, 3, 4, 3, 'EN_LINEA', '{SIN_RESPUESTA}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-21 09:46:22'),
('demo-00003-013', 'DEMO-00003-013', 3, 4, 2, 4, 2, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-20 14:52:51'),
('demo-00003-014', 'DEMO-00003-014', 4, 2, 2, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-23 08:24:35')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00003'
ON CONFLICT DO NOTHING;

-- HMO-00005 · 8 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00005-001', 'DEMO-00005-001', 4, 5, 5, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-08 12:49:52'),
('demo-00005-002', 'DEMO-00005-002', 5, 3, 4, 3, 4, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-06 09:27:55'),
('demo-00005-003', 'DEMO-00005-003', 4, 2, 3, 3, 5, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-17 15:56:36'),
('demo-00005-004', 'DEMO-00005-004', 4, 3, 4, 4, 4, 'EN_LINEA', '{PLATAFORMA_FALLA}', false, NULL, 'SIN_COMENTARIO', '2026-12-15 14:45:53'),
('demo-00005-005', 'DEMO-00005-005', 3, 4, 4, 3, 5, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-08-16 14:15:16'),
('demo-00005-006', 'DEMO-00005-006', 3, 4, 4, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-10-06 12:07:14'),
('demo-00005-007', 'DEMO-00005-007', 5, 5, 4, 2, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-25 13:13:40'),
('demo-00005-008', 'DEMO-00005-008', 5, 5, 3, 3, 4, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-25 12:52:58')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00005'
ON CONFLICT DO NOTHING;

-- HMO-00006 · 7 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00006-001', 'DEMO-00006-001', 5, 3, 4, 4, 3, 'EN_LINEA', '{}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-12-14 16:02:17'),
('demo-00006-002', 'DEMO-00006-002', 5, 4, 5, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-12 12:12:27'),
('demo-00006-003', 'DEMO-00006-003', 3, 4, 4, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-05 10:13:58'),
('demo-00006-004', 'DEMO-00006-004', 4, 5, 4, 3, 5, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-06 15:29:04'),
('demo-00006-005', 'DEMO-00006-005', 4, 3, 3, 3, 5, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-31 11:38:28'),
('demo-00006-006', 'DEMO-00006-006', 5, 3, 3, 5, 4, 'EN_LINEA', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-11-24 13:00:01'),
('demo-00006-007', 'DEMO-00006-007', 4, 3, 3, 5, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-11-03 17:36:41')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00006'
ON CONFLICT DO NOTHING;

-- HMO-00007 · 2 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00007-001', 'DEMO-00007-001', 4, 3, 4, 2, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-13 13:55:41'),
('demo-00007-002', 'DEMO-00007-002', 3, 2, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-11 15:32:49')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00007'
ON CONFLICT DO NOTHING;

-- HMO-00014 · 13 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00014-001', 'DEMO-00014-001', 4, 4, 3, 4, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-05 17:18:00'),
('demo-00014-002', 'DEMO-00014-002', 4, 3, 4, 4, 5, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-08-27 08:32:48'),
('demo-00014-003', 'DEMO-00014-003', 5, 3, 4, 4, 3, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-12-04 12:19:49'),
('demo-00014-004', 'DEMO-00014-004', 3, 3, 4, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-07-26 08:51:40'),
('demo-00014-005', 'DEMO-00014-005', 3, 4, 3, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-19 10:41:57'),
('demo-00014-006', 'DEMO-00014-006', 4, 2, 3, 3, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-09 08:45:26'),
('demo-00014-007', 'DEMO-00014-007', 3, 4, 2, 4, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-22 11:36:16'),
('demo-00014-008', 'DEMO-00014-008', 5, 2, 3, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-25 09:41:08'),
('demo-00014-009', 'DEMO-00014-009', 4, 3, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-06-23 16:29:04'),
('demo-00014-010', 'DEMO-00014-010', 3, 5, 2, 3, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-11-23 15:47:02'),
('demo-00014-011', 'DEMO-00014-011', 4, 4, 3, 4, 5, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-29 11:16:30'),
('demo-00014-012', 'DEMO-00014-012', 5, 3, 3, 2, 5, 'TELEFONICO', '{}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-12-05 16:47:26'),
('demo-00014-013', 'DEMO-00014-013', 4, 4, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-14 08:07:47')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00014'
ON CONFLICT DO NOTHING;

-- HMO-00018 · 24 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00018-001', 'DEMO-00018-001', 4, 4, 2, 4, 2, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-10 14:14:15'),
('demo-00018-002', 'DEMO-00018-002', 4, 2, 3, 2, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-12 09:56:29'),
('demo-00018-003', 'DEMO-00018-003', 3, 3, 4, 2, 3, 'EN_LINEA', '{COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-09-14 11:54:21'),
('demo-00018-004', 'DEMO-00018-004', 4, 2, 2, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-15 08:50:31'),
('demo-00018-005', 'DEMO-00018-005', 4, 4, 2, 2, 4, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-10-09 08:09:08'),
('demo-00018-006', 'DEMO-00018-006', 3, 4, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-28 14:26:58'),
('demo-00018-007', 'DEMO-00018-007', 4, 3, 3, 2, 3, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-25 12:58:23'),
('demo-00018-008', 'DEMO-00018-008', 2, 4, 4, 4, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-24 15:09:28'),
('demo-00018-009', 'DEMO-00018-009', 5, 4, 3, 2, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-01 17:37:04'),
('demo-00018-010', 'DEMO-00018-010', 4, 2, 2, 2, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-08-26 12:34:02'),
('demo-00018-011', 'DEMO-00018-011', 3, 2, 3, 2, 2, 'EN_LINEA', '{}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-08-13 17:00:08'),
('demo-00018-012', 'DEMO-00018-012', 4, 2, 4, 4, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-27 17:40:08'),
('demo-00018-013', 'DEMO-00018-013', 3, 3, 2, 2, 2, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-11 11:38:04'),
('demo-00018-014', 'DEMO-00018-014', 4, 3, 3, 2, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-09-11 13:57:31'),
('demo-00018-015', 'DEMO-00018-015', 3, 4, 4, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-04 08:29:50'),
('demo-00018-016', 'DEMO-00018-016', 3, 2, 2, 3, 2, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-19 14:17:42'),
('demo-00018-017', 'DEMO-00018-017', 3, 4, 3, 3, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-07-11 17:21:55'),
('demo-00018-018', 'DEMO-00018-018', 4, 4, 2, 3, 4, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-02 14:39:43'),
('demo-00018-019', 'DEMO-00018-019', 3, 2, 2, 2, 3, 'EN_LINEA', '{SIN_RESPUESTA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-22 12:41:31'),
('demo-00018-020', 'DEMO-00018-020', 2, 3, 3, 2, 4, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-21 08:12:42'),
('demo-00018-021', 'DEMO-00018-021', 4, 3, 3, 2, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-13 13:05:14'),
('demo-00018-022', 'DEMO-00018-022', 4, 2, 4, 3, 2, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-11-08 16:01:36'),
('demo-00018-023', 'DEMO-00018-023', 2, 2, 2, 2, 2, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-24 12:14:21'),
('demo-00018-024', 'DEMO-00018-024', 3, 2, 4, 3, 4, 'EN_LINEA', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-11-21 16:39:45')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00018'
ON CONFLICT DO NOTHING;

-- HMO-00019 · 15 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00019-001', 'DEMO-00019-001', 4, 3, 3, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-10-22 14:00:10'),
('demo-00019-002', 'DEMO-00019-002', 4, 2, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-10-13 13:38:16'),
('demo-00019-003', 'DEMO-00019-003', 4, 3, 3, 3, 2, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-24 08:06:16'),
('demo-00019-004', 'DEMO-00019-004', 4, 3, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-07-10 10:53:54'),
('demo-00019-005', 'DEMO-00019-005', 4, 4, 2, 3, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-11-25 08:27:25'),
('demo-00019-006', 'DEMO-00019-006', 5, 4, 3, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-06 16:54:24'),
('demo-00019-007', 'DEMO-00019-007', 3, 3, 3, 3, 2, 'TELEFONICO', '{NO_CONTESTARON,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-13 09:27:51'),
('demo-00019-008', 'DEMO-00019-008', 4, 4, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-06 13:26:03'),
('demo-00019-009', 'DEMO-00019-009', 3, 3, 2, 4, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-10-11 11:29:09'),
('demo-00019-010', 'DEMO-00019-010', 3, 2, 4, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-07-27 16:25:32'),
('demo-00019-011', 'DEMO-00019-011', 4, 4, 2, 3, 2, 'TELEFONICO', '{NO_CONTESTARON,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-07-17 08:18:34'),
('demo-00019-012', 'DEMO-00019-012', 4, 4, 2, 2, 2, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-01 15:11:35'),
('demo-00019-013', 'DEMO-00019-013', 3, 2, 3, 2, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-11-12 13:35:19'),
('demo-00019-014', 'DEMO-00019-014', 5, 3, 3, 2, 2, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-08 11:32:01'),
('demo-00019-015', 'DEMO-00019-015', 4, 4, 3, 3, 5, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-17 16:41:08')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00019'
ON CONFLICT DO NOTHING;

-- HMO-00025 · 10 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00025-001', 'DEMO-00025-001', 4, 4, 4, 4, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-07 15:25:44'),
('demo-00025-002', 'DEMO-00025-002', 4, 4, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-23 16:42:37'),
('demo-00025-003', 'DEMO-00025-003', 4, 3, 2, 2, 3, 'EN_LINEA', '{}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-06-20 10:11:43'),
('demo-00025-004', 'DEMO-00025-004', 3, 4, 4, 4, 2, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-30 13:25:39'),
('demo-00025-005', 'DEMO-00025-005', 5, 5, 3, 3, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-20 10:36:18'),
('demo-00025-006', 'DEMO-00025-006', 5, 3, 4, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-12 13:55:04'),
('demo-00025-007', 'DEMO-00025-007', 4, 2, 3, 3, 3, 'EN_LINEA', '{}', true, NULL, 'SIN_COMENTARIO', '2026-09-28 13:01:23'),
('demo-00025-008', 'DEMO-00025-008', 5, 3, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-10-23 10:42:46'),
('demo-00025-009', 'DEMO-00025-009', 5, 3, 4, 3, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-07 08:22:03'),
('demo-00025-010', 'DEMO-00025-010', 4, 3, 3, 3, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-12 12:53:52')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00025'
ON CONFLICT DO NOTHING;

-- HMO-00026 · 7 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00026-001', 'DEMO-00026-001', 4, 5, 3, 4, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-06 15:11:13'),
('demo-00026-002', 'DEMO-00026-002', 5, 4, 4, 5, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-12 17:40:49'),
('demo-00026-003', 'DEMO-00026-003', 5, 4, 5, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-14 13:31:59'),
('demo-00026-004', 'DEMO-00026-004', 4, 5, 4, 4, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-08-02 16:17:46'),
('demo-00026-005', 'DEMO-00026-005', 5, 5, 5, 4, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-21 08:40:47'),
('demo-00026-006', 'DEMO-00026-006', 5, 5, 3, 3, 5, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-08 11:02:52'),
('demo-00026-007', 'DEMO-00026-007', 4, 5, 5, 4, 5, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-14 13:33:07')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00026'
ON CONFLICT DO NOTHING;

-- HMO-00030 · 8 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00030-001', 'DEMO-00030-001', 4, 4, 3, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-07-31 15:16:16'),
('demo-00030-002', 'DEMO-00030-002', 5, 5, 3, 4, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-10-03 14:50:15'),
('demo-00030-003', 'DEMO-00030-003', 5, 3, 4, 3, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-09-21 17:34:23'),
('demo-00030-004', 'DEMO-00030-004', 4, 4, 5, 5, 5, 'EN_LINEA', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-14 11:08:14'),
('demo-00030-005', 'DEMO-00030-005', 4, 3, 3, 4, 4, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-26 08:38:15'),
('demo-00030-006', 'DEMO-00030-006', 5, 4, 4, 4, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-19 15:49:38'),
('demo-00030-007', 'DEMO-00030-007', 5, 4, 4, 5, 5, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-12 08:26:44'),
('demo-00030-008', 'DEMO-00030-008', 4, 5, 3, 3, 5, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-15 17:22:59')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00030'
ON CONFLICT DO NOTHING;

-- HMO-00033 · 21 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00033-001', 'DEMO-00033-001', 3, 4, 2, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-07 16:14:47'),
('demo-00033-002', 'DEMO-00033-002', 4, 4, 2, 2, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-30 11:22:22'),
('demo-00033-003', 'DEMO-00033-003', 4, 3, 3, 3, 4, 'EN_LINEA', '{REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-10-30 09:38:42'),
('demo-00033-004', 'DEMO-00033-004', 3, 4, 3, 3, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-09-21 12:13:17'),
('demo-00033-005', 'DEMO-00033-005', 5, 3, 3, 2, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-10-17 12:39:20'),
('demo-00033-006', 'DEMO-00033-006', 3, 3, 2, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-29 15:09:56'),
('demo-00033-007', 'DEMO-00033-007', 5, 4, 2, 2, 3, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-02 08:33:34'),
('demo-00033-008', 'DEMO-00033-008', 5, 3, 2, 2, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-08-07 12:59:22'),
('demo-00033-009', 'DEMO-00033-009', 4, 4, 4, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-10-20 11:46:22'),
('demo-00033-010', 'DEMO-00033-010', 3, 4, 3, 3, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-22 10:50:50'),
('demo-00033-011', 'DEMO-00033-011', 4, 5, 4, 2, 5, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-05 17:03:01'),
('demo-00033-012', 'DEMO-00033-012', 4, 2, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-07-23 12:39:51'),
('demo-00033-013', 'DEMO-00033-013', 4, 3, 3, 2, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-12-10 13:13:04'),
('demo-00033-014', 'DEMO-00033-014', 4, 3, 2, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-08-26 15:02:45'),
('demo-00033-015', 'DEMO-00033-015', 3, 4, 4, 3, 5, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-09-09 14:39:44'),
('demo-00033-016', 'DEMO-00033-016', 3, 4, 4, 2, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-06 17:23:21'),
('demo-00033-017', 'DEMO-00033-017', 4, 4, 3, 2, 5, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-07-16 17:32:02'),
('demo-00033-018', 'DEMO-00033-018', 5, 4, 2, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-28 12:30:45'),
('demo-00033-019', 'DEMO-00033-019', 4, 4, 3, 3, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-20 09:03:46'),
('demo-00033-020', 'DEMO-00033-020', 3, 3, 4, 2, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-29 17:43:18'),
('demo-00033-021', 'DEMO-00033-021', 3, 4, 3, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-10-31 10:04:25')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00033'
ON CONFLICT DO NOTHING;

-- HMO-00034 · 15 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00034-001', 'DEMO-00034-001', 3, 5, 3, 4, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-07 13:14:22'),
('demo-00034-002', 'DEMO-00034-002', 4, 4, 5, 3, 5, 'PRESENCIAL', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-11-16 08:19:20'),
('demo-00034-003', 'DEMO-00034-003', 3, 2, 2, 4, 4, 'EN_LINEA', '{}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-08-15 10:07:30'),
('demo-00034-004', 'DEMO-00034-004', 3, 4, 3, 2, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR,TUVO_QUE_IR_EN_PERSONA}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-10-04 17:13:25'),
('demo-00034-005', 'DEMO-00034-005', 4, 4, 3, 4, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-29 13:12:45'),
('demo-00034-006', 'DEMO-00034-006', 3, 4, 3, 3, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-26 15:43:30'),
('demo-00034-007', 'DEMO-00034-007', 3, 4, 4, 3, 2, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-07-16 12:15:32'),
('demo-00034-008', 'DEMO-00034-008', 4, 5, 3, 2, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-10 10:56:22'),
('demo-00034-009', 'DEMO-00034-009', 4, 4, 4, 4, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-14 14:10:56'),
('demo-00034-010', 'DEMO-00034-010', 5, 3, 4, 4, 3, 'EN_LINEA', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-11-27 08:23:00'),
('demo-00034-011', 'DEMO-00034-011', 4, 4, 3, 3, 5, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-27 16:41:25'),
('demo-00034-012', 'DEMO-00034-012', 4, 3, 2, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-17 15:25:50'),
('demo-00034-013', 'DEMO-00034-013', 5, 4, 2, 4, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-10-25 14:22:04'),
('demo-00034-014', 'DEMO-00034-014', 3, 4, 4, 4, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-10-26 10:56:35'),
('demo-00034-015', 'DEMO-00034-015', 5, 3, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-08 12:21:12')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00034'
ON CONFLICT DO NOTHING;

-- HMO-00035 · 22 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00035-001', 'DEMO-00035-001', 4, 4, 3, 2, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-06-21 11:36:09'),
('demo-00035-002', 'DEMO-00035-002', 4, 3, 4, 2, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-25 15:17:23'),
('demo-00035-003', 'DEMO-00035-003', 4, 3, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-27 11:32:35'),
('demo-00035-004', 'DEMO-00035-004', 4, 4, 4, 4, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-27 17:53:49'),
('demo-00035-005', 'DEMO-00035-005', 3, 3, 3, 4, 2, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-28 11:37:11'),
('demo-00035-006', 'DEMO-00035-006', 5, 3, 3, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-08 13:07:45'),
('demo-00035-007', 'DEMO-00035-007', 4, 3, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-26 11:11:32'),
('demo-00035-008', 'DEMO-00035-008', 3, 2, 3, 2, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-08-20 10:50:11'),
('demo-00035-009', 'DEMO-00035-009', 4, 3, 2, 3, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-30 15:11:28'),
('demo-00035-010', 'DEMO-00035-010', 4, 4, 2, 3, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-07-29 14:48:54'),
('demo-00035-011', 'DEMO-00035-011', 4, 4, 2, 4, 3, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-11-05 10:08:40'),
('demo-00035-012', 'DEMO-00035-012', 5, 4, 4, 2, 3, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-23 08:22:12'),
('demo-00035-013', 'DEMO-00035-013', 4, 3, 2, 2, 2, 'TELEFONICO', '{COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-07-24 11:39:14'),
('demo-00035-014', 'DEMO-00035-014', 5, 3, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-26 10:38:12'),
('demo-00035-015', 'DEMO-00035-015', 4, 3, 3, 4, 5, 'EN_LINEA', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-12-04 11:08:27'),
('demo-00035-016', 'DEMO-00035-016', 4, 4, 3, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-02 09:08:49'),
('demo-00035-017', 'DEMO-00035-017', 4, 2, 4, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-07-03 13:54:05'),
('demo-00035-018', 'DEMO-00035-018', 3, 3, 4, 2, 5, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-11-13 13:45:56'),
('demo-00035-019', 'DEMO-00035-019', 4, 3, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-17 15:06:42'),
('demo-00035-020', 'DEMO-00035-020', 4, 3, 4, 3, 5, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-08-12 17:25:35'),
('demo-00035-021', 'DEMO-00035-021', 5, 3, 2, 4, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-19 16:16:00'),
('demo-00035-022', 'DEMO-00035-022', 5, 3, 2, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-11-17 16:44:58')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00035'
ON CONFLICT DO NOTHING;

-- HMO-00039 · 8 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00039-001', 'DEMO-00039-001', 4, 3, 5, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-03 15:45:48'),
('demo-00039-002', 'DEMO-00039-002', 4, 5, 4, 3, 5, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-09-03 14:01:24'),
('demo-00039-003', 'DEMO-00039-003', 5, 4, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-09-06 12:10:46'),
('demo-00039-004', 'DEMO-00039-004', 5, 4, 4, 2, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-10 12:23:31'),
('demo-00039-005', 'DEMO-00039-005', 5, 3, 4, 5, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-09 11:37:41'),
('demo-00039-006', 'DEMO-00039-006', 4, 4, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-07-02 09:49:56'),
('demo-00039-007', 'DEMO-00039-007', 5, 5, 4, 3, 5, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-14 13:49:19'),
('demo-00039-008', 'DEMO-00039-008', 5, 4, 3, 5, 5, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-04 16:58:12')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00039'
ON CONFLICT DO NOTHING;

-- HMO-00041 · 24 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00041-001', 'DEMO-00041-001', 4, 3, 2, 3, 2, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-08-08 09:07:28'),
('demo-00041-002', 'DEMO-00041-002', 4, 4, 3, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-07 10:48:59'),
('demo-00041-003', 'DEMO-00041-003', 4, 4, 4, 4, 4, 'EN_LINEA', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-08-30 13:20:11'),
('demo-00041-004', 'DEMO-00041-004', 3, 3, 3, 4, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-04 11:16:17'),
('demo-00041-005', 'DEMO-00041-005', 5, 3, 3, 3, 5, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-11-17 13:52:09'),
('demo-00041-006', 'DEMO-00041-006', 3, 3, 4, 2, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-06 10:16:40'),
('demo-00041-007', 'DEMO-00041-007', 3, 3, 3, 4, 4, 'EN_LINEA', '{PLATAFORMA_FALLA}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-09-11 09:08:20'),
('demo-00041-008', 'DEMO-00041-008', 5, 3, 3, 2, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-11-16 17:35:33'),
('demo-00041-009', 'DEMO-00041-009', 5, 4, 2, 3, 3, 'EN_LINEA', '{}', true, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-08-16 09:37:36'),
('demo-00041-010', 'DEMO-00041-010', 4, 4, 3, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-30 09:11:00'),
('demo-00041-011', 'DEMO-00041-011', 4, 3, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-10-11 17:11:53'),
('demo-00041-012', 'DEMO-00041-012', 5, 4, 4, 3, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-08-03 09:51:33'),
('demo-00041-013', 'DEMO-00041-013', 3, 3, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-22 14:20:54'),
('demo-00041-014', 'DEMO-00041-014', 3, 3, 3, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-06-29 10:02:24'),
('demo-00041-015', 'DEMO-00041-015', 4, 2, 3, 2, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-06 08:16:51'),
('demo-00041-016', 'DEMO-00041-016', 4, 3, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-06 08:09:42'),
('demo-00041-017', 'DEMO-00041-017', 5, 4, 4, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-07-31 12:11:05'),
('demo-00041-018', 'DEMO-00041-018', 3, 3, 3, 4, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-06-24 10:40:02'),
('demo-00041-019', 'DEMO-00041-019', 4, 4, 2, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-09-20 09:15:24'),
('demo-00041-020', 'DEMO-00041-020', 5, 3, 3, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-06-26 17:03:52'),
('demo-00041-021', 'DEMO-00041-021', 4, 4, 4, 4, 3, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-10-25 09:00:10'),
('demo-00041-022', 'DEMO-00041-022', 3, 3, 3, 3, 4, 'TELEFONICO', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-08-23 10:21:57'),
('demo-00041-023', 'DEMO-00041-023', 4, 3, 4, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-10-29 13:06:02'),
('demo-00041-024', 'DEMO-00041-024', 4, 3, 3, 2, 5, 'EN_LINEA', '{NINGUNO}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-12-10 10:21:34')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00041'
ON CONFLICT DO NOTHING;

-- HMO-00044 · 17 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00044-001', 'DEMO-00044-001', 5, 5, 3, 4, 5, 'TELEFONICO', '{NO_CONTESTARON,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-02 16:18:24'),
('demo-00044-002', 'DEMO-00044-002', 4, 4, 4, 3, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-22 15:58:24'),
('demo-00044-003', 'DEMO-00044-003', 5, 5, 2, 4, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-07 15:57:34'),
('demo-00044-004', 'DEMO-00044-004', 5, 3, 5, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-14 09:59:22'),
('demo-00044-005', 'DEMO-00044-005', 5, 4, 4, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-24 13:35:41'),
('demo-00044-006', 'DEMO-00044-006', 5, 4, 5, 2, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-06 10:52:05'),
('demo-00044-007', 'DEMO-00044-007', 4, 5, 4, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-07-11 17:53:14'),
('demo-00044-008', 'DEMO-00044-008', 4, 4, 3, 3, 4, 'TELEFONICO', '{NO_CONTESTARON}', false, NULL, 'SIN_COMENTARIO', '2026-10-31 12:46:06'),
('demo-00044-009', 'DEMO-00044-009', 4, 4, 3, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-17 11:25:36'),
('demo-00044-010', 'DEMO-00044-010', 4, 4, 3, 2, 5, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-09 14:08:42'),
('demo-00044-011', 'DEMO-00044-011', 5, 4, 2, 2, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-10 16:11:26'),
('demo-00044-012', 'DEMO-00044-012', 5, 3, 5, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-19 10:55:30'),
('demo-00044-013', 'DEMO-00044-013', 5, 4, 4, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-12-07 11:27:35'),
('demo-00044-014', 'DEMO-00044-014', 3, 3, 3, 2, 4, 'TELEFONICO', '{NO_CONTESTARON,SIN_RESPUESTA,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-07-17 08:31:59'),
('demo-00044-015', 'DEMO-00044-015', 4, 5, 4, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-18 10:00:24'),
('demo-00044-016', 'DEMO-00044-016', 4, 4, 4, 3, 3, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-12-14 09:45:42'),
('demo-00044-017', 'DEMO-00044-017', 3, 4, 3, 3, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-12 16:50:22')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00044'
ON CONFLICT DO NOTHING;

-- HMO-00045 · 13 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00045-001', 'DEMO-00045-001', 3, 3, 4, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-23 16:17:30'),
('demo-00045-002', 'DEMO-00045-002', 3, 3, 4, 4, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-09 12:42:33'),
('demo-00045-003', 'DEMO-00045-003', 3, 4, 4, 4, 4, 'EN_LINEA', '{COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-11 15:16:37'),
('demo-00045-004', 'DEMO-00045-004', 3, 3, 4, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-11-04 16:34:58'),
('demo-00045-005', 'DEMO-00045-005', 3, 3, 4, 2, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-06 10:23:40'),
('demo-00045-006', 'DEMO-00045-006', 3, 3, 4, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-08-10 13:06:11'),
('demo-00045-007', 'DEMO-00045-007', 4, 4, 4, 3, 4, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-08-22 14:21:57'),
('demo-00045-008', 'DEMO-00045-008', 5, 3, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-12 16:46:26'),
('demo-00045-009', 'DEMO-00045-009', 4, 3, 3, 3, 4, 'TELEFONICO', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-08-18 10:12:17'),
('demo-00045-010', 'DEMO-00045-010', 4, 5, 4, 2, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-21 11:48:52'),
('demo-00045-011', 'DEMO-00045-011', 4, 3, 4, 2, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-15 08:27:13'),
('demo-00045-012', 'DEMO-00045-012', 5, 3, 4, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-10 14:03:45'),
('demo-00045-013', 'DEMO-00045-013', 5, 3, 4, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-30 14:25:15')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00045'
ON CONFLICT DO NOTHING;

-- HMO-00048 · 10 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00048-001', 'DEMO-00048-001', 4, 4, 3, 2, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-10-29 16:31:50'),
('demo-00048-002', 'DEMO-00048-002', 5, 4, 3, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-09-12 10:42:30'),
('demo-00048-003', 'DEMO-00048-003', 2, 3, 4, 4, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-12 10:44:46'),
('demo-00048-004', 'DEMO-00048-004', 3, 2, 3, 3, 4, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-22 14:12:54'),
('demo-00048-005', 'DEMO-00048-005', 4, 4, 4, 3, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-25 11:08:43'),
('demo-00048-006', 'DEMO-00048-006', 3, 4, 4, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-12 11:42:18'),
('demo-00048-007', 'DEMO-00048-007', 4, 3, 4, 2, 4, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-12-12 16:38:20'),
('demo-00048-008', 'DEMO-00048-008', 3, 3, 3, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-29 15:54:55'),
('demo-00048-009', 'DEMO-00048-009', 3, 3, 4, 3, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR,TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-06-28 08:51:21'),
('demo-00048-010', 'DEMO-00048-010', 4, 4, 4, 2, 2, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-26 13:28:15')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00048'
ON CONFLICT DO NOTHING;

-- HMO-00052 · 18 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00052-001', 'DEMO-00052-001', 2, 3, 3, 3, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-14 10:54:26'),
('demo-00052-002', 'DEMO-00052-002', 4, 3, 2, 2, 4, 'TELEFONICO', '{NO_CONTESTARON,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-22 12:07:47'),
('demo-00052-003', 'DEMO-00052-003', 3, 4, 3, 3, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-18 16:09:11'),
('demo-00052-004', 'DEMO-00052-004', 4, 2, 2, 3, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-08 14:55:20'),
('demo-00052-005', 'DEMO-00052-005', 3, 3, 2, 2, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-05 08:45:14'),
('demo-00052-006', 'DEMO-00052-006', 3, 3, 2, 2, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-29 17:00:34'),
('demo-00052-007', 'DEMO-00052-007', 4, 4, 3, 2, 4, 'EN_LINEA', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-02 09:37:12'),
('demo-00052-008', 'DEMO-00052-008', 4, 4, 2, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-10-04 08:50:28'),
('demo-00052-009', 'DEMO-00052-009', 3, 2, 2, 2, 2, 'TELEFONICO', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-07-09 16:36:46'),
('demo-00052-010', 'DEMO-00052-010', 2, 3, 3, 3, 3, 'EN_LINEA', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-08-17 10:09:37'),
('demo-00052-011', 'DEMO-00052-011', 2, 2, 2, 2, 3, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-28 14:18:09'),
('demo-00052-012', 'DEMO-00052-012', 3, 2, 3, 4, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-11-04 12:26:28'),
('demo-00052-013', 'DEMO-00052-013', 3, 3, 2, 4, 4, 'EN_LINEA', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-07-16 12:31:23'),
('demo-00052-014', 'DEMO-00052-014', 4, 4, 2, 3, 4, 'TELEFONICO', '{HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-08-09 17:53:25'),
('demo-00052-015', 'DEMO-00052-015', 2, 2, 3, 3, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-11 16:17:30'),
('demo-00052-016', 'DEMO-00052-016', 4, 3, 4, 3, 4, 'TELEFONICO', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-08-23 08:50:39'),
('demo-00052-017', 'DEMO-00052-017', 4, 4, 3, 3, 2, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-02 15:36:49'),
('demo-00052-018', 'DEMO-00052-018', 4, 4, 2, 2, 2, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-20 16:53:08')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00052'
ON CONFLICT DO NOTHING;

-- HMO-00058 · 21 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00058-001', 'DEMO-00058-001', 3, 3, 4, 3, 5, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-20 10:55:28'),
('demo-00058-002', 'DEMO-00058-002', 3, 4, 3, 3, 3, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-06-20 11:09:28'),
('demo-00058-003', 'DEMO-00058-003', 5, 4, 3, 2, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-11-03 16:44:38'),
('demo-00058-004', 'DEMO-00058-004', 4, 4, 3, 2, 2, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-04 14:15:13'),
('demo-00058-005', 'DEMO-00058-005', 4, 2, 4, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-10-20 11:14:27'),
('demo-00058-006', 'DEMO-00058-006', 5, 2, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-29 09:35:31'),
('demo-00058-007', 'DEMO-00058-007', 3, 2, 4, 2, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-12-02 17:27:19'),
('demo-00058-008', 'DEMO-00058-008', 4, 2, 2, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-08 16:41:53'),
('demo-00058-009', 'DEMO-00058-009', 4, 3, 3, 3, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-15 08:01:14'),
('demo-00058-010', 'DEMO-00058-010', 3, 2, 3, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-02 08:59:58'),
('demo-00058-011', 'DEMO-00058-011', 4, 3, 2, 3, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-05 16:37:42'),
('demo-00058-012', 'DEMO-00058-012', 4, 3, 3, 3, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-11-11 08:57:47'),
('demo-00058-013', 'DEMO-00058-013', 3, 4, 4, 2, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-16 09:00:08'),
('demo-00058-014', 'DEMO-00058-014', 4, 3, 4, 4, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-25 17:49:14'),
('demo-00058-015', 'DEMO-00058-015', 5, 4, 2, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-11-29 13:55:18'),
('demo-00058-016', 'DEMO-00058-016', 4, 4, 3, 2, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-07-21 11:23:20'),
('demo-00058-017', 'DEMO-00058-017', 3, 2, 3, 4, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA}', true, NULL, 'SIN_COMENTARIO', '2026-06-26 16:50:36'),
('demo-00058-018', 'DEMO-00058-018', 3, 3, 2, 2, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-06-26 15:18:33'),
('demo-00058-019', 'DEMO-00058-019', 3, 3, 4, 4, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-11-08 08:49:54'),
('demo-00058-020', 'DEMO-00058-020', 4, 4, 3, 2, 4, 'EN_LINEA', '{SIN_RESPUESTA,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-15 10:05:06'),
('demo-00058-021', 'DEMO-00058-021', 5, 3, 2, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-12-09 12:31:10')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00058'
ON CONFLICT DO NOTHING;

-- HMO-00059 · 8 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00059-001', 'DEMO-00059-001', 4, 3, 2, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-26 17:10:26'),
('demo-00059-002', 'DEMO-00059-002', 4, 4, 4, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-08-06 15:30:32'),
('demo-00059-003', 'DEMO-00059-003', 4, 3, 2, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-08-24 17:49:38'),
('demo-00059-004', 'DEMO-00059-004', 4, 4, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-07 11:58:50'),
('demo-00059-005', 'DEMO-00059-005', 5, 3, 2, 4, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-11 08:19:11'),
('demo-00059-006', 'DEMO-00059-006', 4, 2, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-07-03 11:22:22'),
('demo-00059-007', 'DEMO-00059-007', 3, 2, 4, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-09 11:02:56'),
('demo-00059-008', 'DEMO-00059-008', 4, 2, 2, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-05 10:09:53')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00059'
ON CONFLICT DO NOTHING;

-- HMO-00060 · 13 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00060-001', 'DEMO-00060-001', 4, 4, 4, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-19 17:17:51'),
('demo-00060-002', 'DEMO-00060-002', 3, 4, 2, 2, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-12 13:00:31'),
('demo-00060-003', 'DEMO-00060-003', 4, 2, 4, 2, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-18 08:01:53'),
('demo-00060-004', 'DEMO-00060-004', 4, 2, 3, 2, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-08-09 12:49:11'),
('demo-00060-005', 'DEMO-00060-005', 4, 4, 3, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-22 13:55:58'),
('demo-00060-006', 'DEMO-00060-006', 4, 3, 2, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-06-23 12:32:47'),
('demo-00060-007', 'DEMO-00060-007', 3, 4, 2, 3, 2, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-29 13:11:57'),
('demo-00060-008', 'DEMO-00060-008', 4, 3, 2, 2, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-25 08:40:29'),
('demo-00060-009', 'DEMO-00060-009', 3, 3, 4, 3, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-30 13:50:08'),
('demo-00060-010', 'DEMO-00060-010', 3, 4, 2, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-27 15:29:02'),
('demo-00060-011', 'DEMO-00060-011', 3, 2, 4, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-14 11:25:21'),
('demo-00060-012', 'DEMO-00060-012', 3, 4, 3, 3, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-18 09:46:20'),
('demo-00060-013', 'DEMO-00060-013', 4, 4, 4, 4, 2, 'EN_LINEA', '{PLATAFORMA_FALLA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-11-10 11:05:27')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00060'
ON CONFLICT DO NOTHING;

-- HMO-00061 · 4 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00061-001', 'DEMO-00061-001', 4, 3, 4, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-10-24 12:33:07'),
('demo-00061-002', 'DEMO-00061-002', 4, 3, 3, 2, 4, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-02 17:31:34'),
('demo-00061-003', 'DEMO-00061-003', 4, 3, 2, 3, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-12 17:23:03'),
('demo-00061-004', 'DEMO-00061-004', 4, 2, 2, 2, 2, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-22 11:37:34')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00061'
ON CONFLICT DO NOTHING;

-- HMO-00106 · 9 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00106-001', 'DEMO-00106-001', 5, 3, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-11-07 15:28:56'),
('demo-00106-002', 'DEMO-00106-002', 5, 3, 4, 3, 4, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-08-16 09:38:47'),
('demo-00106-003', 'DEMO-00106-003', 4, 4, 3, 2, 4, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-27 08:36:55'),
('demo-00106-004', 'DEMO-00106-004', 4, 3, 2, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-01 15:47:54'),
('demo-00106-005', 'DEMO-00106-005', 4, 3, 3, 4, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-09-23 14:41:30'),
('demo-00106-006', 'DEMO-00106-006', 5, 3, 3, 3, 3, 'TELEFONICO', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-10-13 17:32:06'),
('demo-00106-007', 'DEMO-00106-007', 5, 5, 3, 3, 4, 'PRESENCIAL', '{}', true, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-11-09 14:11:12'),
('demo-00106-008', 'DEMO-00106-008', 3, 4, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-14 17:48:23'),
('demo-00106-009', 'DEMO-00106-009', 5, 2, 4, 3, 5, 'PRESENCIAL', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-09-06 11:43:13')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00106'
ON CONFLICT DO NOTHING;

-- HMO-00117 · 14 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00117-001', 'DEMO-00117-001', 4, 4, 2, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-10-05 13:27:39'),
('demo-00117-002', 'DEMO-00117-002', 5, 3, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-11-24 11:19:37'),
('demo-00117-003', 'DEMO-00117-003', 4, 4, 2, 4, 5, 'EN_LINEA', '{REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-07-11 16:24:04'),
('demo-00117-004', 'DEMO-00117-004', 4, 4, 2, 3, 4, 'PRESENCIAL', '{}', true, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-09-25 15:48:34'),
('demo-00117-005', 'DEMO-00117-005', 5, 5, 4, 4, 4, 'TELEFONICO', '{SIN_RESPUESTA,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-14 08:10:00'),
('demo-00117-006', 'DEMO-00117-006', 4, 5, 4, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-26 09:40:36'),
('demo-00117-007', 'DEMO-00117-007', 4, 3, 3, 3, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-25 13:37:26'),
('demo-00117-008', 'DEMO-00117-008', 4, 3, 5, 5, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-11-12 12:29:17'),
('demo-00117-009', 'DEMO-00117-009', 3, 3, 4, 3, 5, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-25 10:52:35'),
('demo-00117-010', 'DEMO-00117-010', 4, 4, 3, 3, 5, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-05 14:24:02'),
('demo-00117-011', 'DEMO-00117-011', 3, 3, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-07-31 08:14:23'),
('demo-00117-012', 'DEMO-00117-012', 5, 4, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-11-29 11:01:36'),
('demo-00117-013', 'DEMO-00117-013', 4, 5, 3, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-22 10:34:42'),
('demo-00117-014', 'DEMO-00117-014', 4, 3, 3, 2, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-29 13:02:33')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00117'
ON CONFLICT DO NOTHING;

-- HMO-00124 · 26 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00124-001', 'DEMO-00124-001', 4, 3, 4, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-09 10:35:35'),
('demo-00124-002', 'DEMO-00124-002', 5, 3, 2, 2, 4, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-08-02 10:44:14'),
('demo-00124-003', 'DEMO-00124-003', 4, 4, 3, 3, 2, 'EN_LINEA', '{SIN_RESPUESTA,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-24 12:13:03'),
('demo-00124-004', 'DEMO-00124-004', 4, 4, 2, 4, 3, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-09-29 08:39:03'),
('demo-00124-005', 'DEMO-00124-005', 5, 4, 4, 3, 5, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-26 09:00:01'),
('demo-00124-006', 'DEMO-00124-006', 5, 2, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-09-04 08:34:41'),
('demo-00124-007', 'DEMO-00124-007', 4, 4, 4, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-14 11:36:49'),
('demo-00124-008', 'DEMO-00124-008', 4, 4, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-29 12:36:32'),
('demo-00124-009', 'DEMO-00124-009', 4, 3, 3, 2, 2, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-02 16:01:26'),
('demo-00124-010', 'DEMO-00124-010', 5, 5, 4, 2, 4, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-11-18 09:12:02'),
('demo-00124-011', 'DEMO-00124-011', 4, 4, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-10 12:53:23'),
('demo-00124-012', 'DEMO-00124-012', 3, 3, 3, 2, 4, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-22 16:29:56'),
('demo-00124-013', 'DEMO-00124-013', 3, 4, 3, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-28 15:55:41'),
('demo-00124-014', 'DEMO-00124-014', 3, 2, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-19 11:11:06'),
('demo-00124-015', 'DEMO-00124-015', 4, 4, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-25 08:58:29'),
('demo-00124-016', 'DEMO-00124-016', 3, 3, 3, 4, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-09-07 10:04:27'),
('demo-00124-017', 'DEMO-00124-017', 5, 2, 3, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-07 13:10:12'),
('demo-00124-018', 'DEMO-00124-018', 3, 3, 4, 4, 2, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-24 15:07:58'),
('demo-00124-019', 'DEMO-00124-019', 3, 4, 4, 4, 4, 'EN_LINEA', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-08-13 08:30:53'),
('demo-00124-020', 'DEMO-00124-020', 4, 2, 3, 3, 2, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-23 16:20:24'),
('demo-00124-021', 'DEMO-00124-021', 5, 3, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-12-12 17:23:15'),
('demo-00124-022', 'DEMO-00124-022', 3, 4, 4, 4, 2, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-08-15 12:51:08'),
('demo-00124-023', 'DEMO-00124-023', 3, 3, 3, 3, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-01 10:56:36'),
('demo-00124-024', 'DEMO-00124-024', 5, 3, 4, 5, 4, 'EN_LINEA', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-23 09:55:36'),
('demo-00124-025', 'DEMO-00124-025', 5, 3, 4, 4, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-08-26 15:10:19'),
('demo-00124-026', 'DEMO-00124-026', 5, 3, 3, 4, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-12 14:18:31')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00124'
ON CONFLICT DO NOTHING;

-- HMO-00128 · 8 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00128-001', 'DEMO-00128-001', 4, 3, 2, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-07-10 09:23:08'),
('demo-00128-002', 'DEMO-00128-002', 5, 3, 3, 2, 3, 'TELEFONICO', '{}', true, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-10-23 12:12:46'),
('demo-00128-003', 'DEMO-00128-003', 4, 3, 2, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-20 10:28:22'),
('demo-00128-004', 'DEMO-00128-004', 4, 4, 3, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-09-20 08:42:45'),
('demo-00128-005', 'DEMO-00128-005', 4, 3, 3, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-12-14 09:32:15'),
('demo-00128-006', 'DEMO-00128-006', 4, 3, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-09-13 13:24:05'),
('demo-00128-007', 'DEMO-00128-007', 4, 3, 4, 2, 2, 'EN_LINEA', '{DIFICIL_ENCONTRAR,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-16 14:05:44'),
('demo-00128-008', 'DEMO-00128-008', 5, 3, 3, 4, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-06 13:17:07')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00128'
ON CONFLICT DO NOTHING;

-- HMO-00129 · 12 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00129-001', 'DEMO-00129-001', 2, 2, 2, 2, 2, 'TELEFONICO', '{}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-09-28 14:59:12'),
('demo-00129-002', 'DEMO-00129-002', 2, 3, 2, 1, 2, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-04 08:33:25'),
('demo-00129-003', 'DEMO-00129-003', 3, 2, 3, 3, 3, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-04 13:49:53'),
('demo-00129-004', 'DEMO-00129-004', 3, 3, 3, 2, 2, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-10-31 13:28:14'),
('demo-00129-005', 'DEMO-00129-005', 4, 3, 3, 3, 3, 'TELEFONICO', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-10-26 13:37:42'),
('demo-00129-006', 'DEMO-00129-006', 3, 4, 2, 1, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-11-22 14:34:43'),
('demo-00129-007', 'DEMO-00129-007', 4, 2, 2, 3, 4, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-24 08:02:47'),
('demo-00129-008', 'DEMO-00129-008', 2, 2, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-14 10:28:28'),
('demo-00129-009', 'DEMO-00129-009', 3, 2, 3, 2, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-09-09 17:32:39'),
('demo-00129-010', 'DEMO-00129-010', 4, 2, 3, 1, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-05 12:01:56'),
('demo-00129-011', 'DEMO-00129-011', 4, 3, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-10 13:56:34'),
('demo-00129-012', 'DEMO-00129-012', 4, 2, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-02 08:47:19')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00129'
ON CONFLICT DO NOTHING;

-- HMO-00131 · 12 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00131-001', 'DEMO-00131-001', 4, 3, 2, 1, 2, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-25 16:05:01'),
('demo-00131-002', 'DEMO-00131-002', 3, 3, 2, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-24 10:16:36'),
('demo-00131-003', 'DEMO-00131-003', 3, 2, 3, 3, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-29 15:57:23'),
('demo-00131-004', 'DEMO-00131-004', 4, 3, 3, 2, 2, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-20 10:47:42'),
('demo-00131-005', 'DEMO-00131-005', 3, 2, 3, 3, 2, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-02 14:27:34'),
('demo-00131-006', 'DEMO-00131-006', 4, 2, 3, 2, 2, 'TELEFONICO', '{NINGUNO}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-07-02 11:03:02'),
('demo-00131-007', 'DEMO-00131-007', 3, 3, 2, 1, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-11 17:41:29'),
('demo-00131-008', 'DEMO-00131-008', 4, 4, 4, 3, 2, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-23 17:57:34'),
('demo-00131-009', 'DEMO-00131-009', 4, 4, 4, 4, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-11-04 13:55:44'),
('demo-00131-010', 'DEMO-00131-010', 3, 2, 3, 3, 2, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-11-07 14:59:35'),
('demo-00131-011', 'DEMO-00131-011', 4, 2, 4, 3, 4, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-07-21 11:48:12'),
('demo-00131-012', 'DEMO-00131-012', 3, 3, 4, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-12 14:44:12')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00131'
ON CONFLICT DO NOTHING;

-- HMO-00133 · 19 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00133-001', 'DEMO-00133-001', 3, 2, 2, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-01 12:28:18'),
('demo-00133-002', 'DEMO-00133-002', 4, 4, 2, 3, 2, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-04 15:13:29'),
('demo-00133-003', 'DEMO-00133-003', 2, 3, 4, 2, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-03 15:05:08'),
('demo-00133-004', 'DEMO-00133-004', 3, 2, 3, 3, 3, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-18 11:27:30'),
('demo-00133-005', 'DEMO-00133-005', 4, 3, 2, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-09 13:37:44'),
('demo-00133-006', 'DEMO-00133-006', 3, 4, 3, 3, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-29 10:13:10'),
('demo-00133-007', 'DEMO-00133-007', 2, 3, 2, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-26 11:54:38'),
('demo-00133-008', 'DEMO-00133-008', 4, 2, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-31 16:44:54'),
('demo-00133-009', 'DEMO-00133-009', 4, 3, 3, 4, 2, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-03 12:16:45'),
('demo-00133-010', 'DEMO-00133-010', 4, 2, 4, 3, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-09 16:04:12'),
('demo-00133-011', 'DEMO-00133-011', 3, 3, 3, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-01 08:37:29'),
('demo-00133-012', 'DEMO-00133-012', 4, 2, 2, 3, 3, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-07-23 14:40:14'),
('demo-00133-013', 'DEMO-00133-013', 3, 2, 2, 2, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-13 16:21:43'),
('demo-00133-014', 'DEMO-00133-014', 4, 3, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-23 16:35:22'),
('demo-00133-015', 'DEMO-00133-015', 3, 2, 3, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-06 14:27:08'),
('demo-00133-016', 'DEMO-00133-016', 4, 2, 2, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-23 13:32:19'),
('demo-00133-017', 'DEMO-00133-017', 3, 2, 3, 3, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR,COSTOS_EXCESIVOS}', true, NULL, 'SIN_COMENTARIO', '2026-10-08 17:20:29'),
('demo-00133-018', 'DEMO-00133-018', 4, 4, 4, 1, 4, 'PRESENCIAL', '{FILAS_LARGAS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-07-23 15:26:29'),
('demo-00133-019', 'DEMO-00133-019', 4, 2, 2, 2, 4, 'PRESENCIAL', '{NINGUNO}', true, NULL, 'SIN_COMENTARIO', '2026-07-20 11:18:49')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00133'
ON CONFLICT DO NOTHING;

-- HMO-00135 · 9 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00135-001', 'DEMO-00135-001', 3, 2, 2, 2, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-01 11:23:26'),
('demo-00135-002', 'DEMO-00135-002', 3, 4, 4, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-09-21 08:02:28'),
('demo-00135-003', 'DEMO-00135-003', 4, 4, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-07-07 16:23:44'),
('demo-00135-004', 'DEMO-00135-004', 4, 2, 4, 3, 4, 'TELEFONICO', '{NINGUNO}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-06-29 08:36:09'),
('demo-00135-005', 'DEMO-00135-005', 3, 4, 4, 2, 3, 'TELEFONICO', '{NO_CONTESTARON}', false, NULL, 'SIN_COMENTARIO', '2026-08-01 08:58:14'),
('demo-00135-006', 'DEMO-00135-006', 3, 3, 3, 2, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-17 17:41:58'),
('demo-00135-007', 'DEMO-00135-007', 4, 3, 3, 4, 4, 'EN_LINEA', '{SIN_RESPUESTA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-29 12:17:41'),
('demo-00135-008', 'DEMO-00135-008', 4, 4, 4, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-19 10:45:15'),
('demo-00135-009', 'DEMO-00135-009', 5, 3, 3, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-08-26 16:43:07')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00135'
ON CONFLICT DO NOTHING;

-- HMO-00136 · 10 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00136-001', 'DEMO-00136-001', 4, 4, 2, 2, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-12-15 10:19:15'),
('demo-00136-002', 'DEMO-00136-002', 3, 2, 3, 2, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-09-10 14:57:52'),
('demo-00136-003', 'DEMO-00136-003', 3, 3, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-27 15:40:21'),
('demo-00136-004', 'DEMO-00136-004', 4, 3, 3, 3, 4, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-10-25 09:22:47'),
('demo-00136-005', 'DEMO-00136-005', 4, 2, 2, 2, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-03 15:35:07'),
('demo-00136-006', 'DEMO-00136-006', 4, 4, 2, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-31 09:57:55'),
('demo-00136-007', 'DEMO-00136-007', 3, 2, 3, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-06 08:53:47'),
('demo-00136-008', 'DEMO-00136-008', 3, 3, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-07-01 13:26:21'),
('demo-00136-009', 'DEMO-00136-009', 4, 2, 2, 3, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-02 16:52:04'),
('demo-00136-010', 'DEMO-00136-010', 4, 3, 4, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-02 08:00:37')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00136'
ON CONFLICT DO NOTHING;

-- HMO-00137 · 17 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00137-001', 'DEMO-00137-001', 2, 2, 3, 2, 2, 'TELEFONICO', '{}', true, NULL, 'SIN_COMENTARIO', '2026-07-26 16:50:33'),
('demo-00137-002', 'DEMO-00137-002', 2, 3, 2, 2, 2, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-07-19 13:47:43'),
('demo-00137-003', 'DEMO-00137-003', 3, 2, 1, 3, 2, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-28 17:09:44'),
('demo-00137-004', 'DEMO-00137-004', 2, 3, 2, 2, 4, 'EN_LINEA', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-23 14:42:52'),
('demo-00137-005', 'DEMO-00137-005', 3, 4, 1, 1, 2, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-14 10:00:46'),
('demo-00137-006', 'DEMO-00137-006', 2, 3, 3, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-02 17:39:26'),
('demo-00137-007', 'DEMO-00137-007', 2, 2, 3, 1, 1, 'PRESENCIAL', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-07-04 10:06:59'),
('demo-00137-008', 'DEMO-00137-008', 2, 4, 1, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-25 08:37:24'),
('demo-00137-009', 'DEMO-00137-009', 3, 3, 2, 1, 2, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', true, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-06-21 12:17:08'),
('demo-00137-010', 'DEMO-00137-010', 2, 3, 3, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-06 12:47:58'),
('demo-00137-011', 'DEMO-00137-011', 4, 2, 3, 1, 3, 'TELEFONICO', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-06-23 10:17:18'),
('demo-00137-012', 'DEMO-00137-012', 3, 2, 3, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-11-14 16:33:24'),
('demo-00137-013', 'DEMO-00137-013', 3, 2, 1, 1, 2, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-11-06 11:04:33'),
('demo-00137-014', 'DEMO-00137-014', 4, 3, 2, 1, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-08 10:58:31'),
('demo-00137-015', 'DEMO-00137-015', 3, 2, 3, 1, 2, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-02 11:33:51'),
('demo-00137-016', 'DEMO-00137-016', 3, 3, 3, 3, 3, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-06-27 08:31:45'),
('demo-00137-017', 'DEMO-00137-017', 4, 4, 3, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-12-06 17:26:04')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00137'
ON CONFLICT DO NOTHING;

-- HMO-00149 · 22 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00149-001', 'DEMO-00149-001', 3, 2, 2, 2, 2, 'EN_LINEA', '{DIFICIL_ENCONTRAR,SIN_RESPUESTA}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-07-02 14:22:20'),
('demo-00149-002', 'DEMO-00149-002', 3, 2, 4, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-07-10 10:36:42'),
('demo-00149-003', 'DEMO-00149-003', 3, 4, 4, 4, 3, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-11-30 09:06:28'),
('demo-00149-004', 'DEMO-00149-004', 5, 2, 2, 3, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-23 10:17:05'),
('demo-00149-005', 'DEMO-00149-005', 4, 2, 2, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-07-10 16:19:02'),
('demo-00149-006', 'DEMO-00149-006', 3, 3, 2, 4, 3, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-11-24 16:05:19'),
('demo-00149-007', 'DEMO-00149-007', 2, 2, 3, 2, 2, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-17 09:57:02'),
('demo-00149-008', 'DEMO-00149-008', 4, 2, 3, 4, 3, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-10-27 14:08:05'),
('demo-00149-009', 'DEMO-00149-009', 4, 3, 3, 4, 4, 'PRESENCIAL', '{}', true, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-12-09 11:40:48'),
('demo-00149-010', 'DEMO-00149-010', 4, 3, 2, 3, 4, 'TELEFONICO', '{NO_CONTESTARON}', false, NULL, 'SIN_COMENTARIO', '2026-11-26 10:52:37'),
('demo-00149-011', 'DEMO-00149-011', 4, 4, 2, 4, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-11 11:45:03'),
('demo-00149-012', 'DEMO-00149-012', 4, 3, 2, 4, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-09-16 10:41:06'),
('demo-00149-013', 'DEMO-00149-013', 5, 4, 4, 2, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-12 17:12:26'),
('demo-00149-014', 'DEMO-00149-014', 5, 3, 2, 3, 4, 'EN_LINEA', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-01 11:42:45'),
('demo-00149-015', 'DEMO-00149-015', 4, 4, 3, 3, 4, 'EN_LINEA', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-09 14:56:17'),
('demo-00149-016', 'DEMO-00149-016', 3, 3, 3, 4, 2, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-25 12:54:35'),
('demo-00149-017', 'DEMO-00149-017', 4, 4, 2, 2, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-07-01 11:46:29'),
('demo-00149-018', 'DEMO-00149-018', 4, 4, 4, 2, 3, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-20 16:23:25'),
('demo-00149-019', 'DEMO-00149-019', 3, 4, 4, 2, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-20 15:27:37'),
('demo-00149-020', 'DEMO-00149-020', 4, 3, 1, 2, 4, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-29 11:09:09'),
('demo-00149-021', 'DEMO-00149-021', 4, 3, 3, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-01 15:54:30'),
('demo-00149-022', 'DEMO-00149-022', 4, 2, 3, 4, 2, 'TELEFONICO', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-08-12 13:04:26')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00149'
ON CONFLICT DO NOTHING;

-- HMO-00163 · 16 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00163-001', 'DEMO-00163-001', 3, 2, 2, 3, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-07-26 14:14:18'),
('demo-00163-002', 'DEMO-00163-002', 3, 4, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-20 10:49:07'),
('demo-00163-003', 'DEMO-00163-003', 4, 3, 2, 4, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-27 14:17:57'),
('demo-00163-004', 'DEMO-00163-004', 4, 3, 2, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-06 15:14:58'),
('demo-00163-005', 'DEMO-00163-005', 4, 3, 3, 2, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-11-30 08:11:26'),
('demo-00163-006', 'DEMO-00163-006', 5, 2, 2, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-01 11:44:12'),
('demo-00163-007', 'DEMO-00163-007', 3, 3, 3, 2, 4, 'TELEFONICO', '{NO_CONTESTARON}', false, NULL, 'SIN_COMENTARIO', '2026-06-26 10:28:20'),
('demo-00163-008', 'DEMO-00163-008', 2, 2, 2, 1, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', true, NULL, 'SIN_COMENTARIO', '2026-08-19 13:45:48'),
('demo-00163-009', 'DEMO-00163-009', 4, 2, 3, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-29 11:38:24'),
('demo-00163-010', 'DEMO-00163-010', 4, 3, 4, 2, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-09 10:36:09'),
('demo-00163-011', 'DEMO-00163-011', 4, 3, 3, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-11-07 14:43:50'),
('demo-00163-012', 'DEMO-00163-012', 4, 2, 3, 3, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-17 09:05:15'),
('demo-00163-013', 'DEMO-00163-013', 4, 4, 3, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-04 15:55:59'),
('demo-00163-014', 'DEMO-00163-014', 3, 3, 2, 4, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-10-10 16:41:23'),
('demo-00163-015', 'DEMO-00163-015', 3, 2, 3, 2, 4, 'EN_LINEA', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-08-08 11:58:39'),
('demo-00163-016', 'DEMO-00163-016', 4, 3, 2, 3, 3, 'TELEFONICO', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-07-26 16:34:38')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00163'
ON CONFLICT DO NOTHING;

-- HMO-00167 · 2 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00167-001', 'DEMO-00167-001', 5, 3, 5, 4, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-10 08:26:22'),
('demo-00167-002', 'DEMO-00167-002', 5, 4, 2, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-09-19 09:04:38')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00167'
ON CONFLICT DO NOTHING;

-- HMO-00172 · 14 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00172-001', 'DEMO-00172-001', 2, 4, 2, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-21 17:15:24'),
('demo-00172-002', 'DEMO-00172-002', 4, 3, 2, 1, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-07-02 14:05:38'),
('demo-00172-003', 'DEMO-00172-003', 3, 3, 2, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-24 08:33:45'),
('demo-00172-004', 'DEMO-00172-004', 4, 4, 3, 3, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-11 17:34:48'),
('demo-00172-005', 'DEMO-00172-005', 4, 2, 2, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-02 17:55:00'),
('demo-00172-006', 'DEMO-00172-006', 3, 4, 4, 2, 2, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-27 15:43:23'),
('demo-00172-007', 'DEMO-00172-007', 3, 3, 3, 1, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-23 16:33:34'),
('demo-00172-008', 'DEMO-00172-008', 4, 2, 4, 2, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-17 16:18:45'),
('demo-00172-009', 'DEMO-00172-009', 3, 3, 2, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-06-27 09:57:57'),
('demo-00172-010', 'DEMO-00172-010', 4, 2, 3, 2, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-11-28 13:03:44'),
('demo-00172-011', 'DEMO-00172-011', 2, 3, 3, 2, 3, 'EN_LINEA', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-06-23 17:44:55'),
('demo-00172-012', 'DEMO-00172-012', 2, 4, 2, 2, 3, 'TELEFONICO', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-19 15:45:24'),
('demo-00172-013', 'DEMO-00172-013', 4, 4, 3, 3, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-09-13 17:06:02'),
('demo-00172-014', 'DEMO-00172-014', 4, 4, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-14 16:13:27')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00172'
ON CONFLICT DO NOTHING;

-- HMO-00174 · 16 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00174-001', 'DEMO-00174-001', 4, 3, 3, 4, 5, 'PRESENCIAL', '{FILAS_LARGAS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-25 11:04:45'),
('demo-00174-002', 'DEMO-00174-002', 4, 2, 4, 2, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-08-02 15:17:19'),
('demo-00174-003', 'DEMO-00174-003', 4, 4, 4, 2, 3, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-25 14:30:18'),
('demo-00174-004', 'DEMO-00174-004', 4, 2, 2, 2, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-05 09:29:10'),
('demo-00174-005', 'DEMO-00174-005', 5, 3, 3, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-09 11:31:30'),
('demo-00174-006', 'DEMO-00174-006', 4, 2, 2, 2, 5, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-13 11:10:31'),
('demo-00174-007', 'DEMO-00174-007', 3, 4, 3, 4, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-12-13 16:58:17'),
('demo-00174-008', 'DEMO-00174-008', 3, 3, 4, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-12 10:03:30'),
('demo-00174-009', 'DEMO-00174-009', 3, 4, 4, 3, 3, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-09-23 16:32:25'),
('demo-00174-010', 'DEMO-00174-010', 3, 2, 2, 4, 3, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-06 13:08:34'),
('demo-00174-011', 'DEMO-00174-011', 4, 2, 3, 3, 2, 'EN_LINEA', '{SIN_RESPUESTA}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-02 14:25:41'),
('demo-00174-012', 'DEMO-00174-012', 4, 3, 4, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-02 08:11:42'),
('demo-00174-013', 'DEMO-00174-013', 3, 2, 2, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-08-09 15:40:20'),
('demo-00174-014', 'DEMO-00174-014', 3, 4, 2, 4, 3, 'TELEFONICO', '{NO_CONTESTARON,HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-06 10:02:11'),
('demo-00174-015', 'DEMO-00174-015', 4, 3, 4, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-04 14:44:59'),
('demo-00174-016', 'DEMO-00174-016', 5, 3, 4, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-16 17:27:08')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00174'
ON CONFLICT DO NOTHING;

-- HMO-00175 · 2 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00175-001', 'DEMO-00175-001', 3, 3, 2, 3, 4, 'EN_LINEA', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-06 12:56:50'),
('demo-00175-002', 'DEMO-00175-002', 4, 4, 3, 3, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-15 10:44:06')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00175'
ON CONFLICT DO NOTHING;

-- HMO-00178 · 24 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00178-001', 'DEMO-00178-001', 4, 3, 2, 2, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-20 08:28:29'),
('demo-00178-002', 'DEMO-00178-002', 3, 3, 4, 4, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-10-08 15:48:59'),
('demo-00178-003', 'DEMO-00178-003', 3, 3, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-11 14:04:41'),
('demo-00178-004', 'DEMO-00178-004', 4, 4, 4, 4, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-09-14 16:39:06'),
('demo-00178-005', 'DEMO-00178-005', 3, 3, 2, 3, 4, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-06-23 17:29:36'),
('demo-00178-006', 'DEMO-00178-006', 5, 4, 3, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-23 09:37:51'),
('demo-00178-007', 'DEMO-00178-007', 4, 4, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-10-02 11:48:53'),
('demo-00178-008', 'DEMO-00178-008', 4, 2, 3, 2, 4, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-25 09:43:45'),
('demo-00178-009', 'DEMO-00178-009', 5, 3, 2, 3, 3, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-10-01 13:35:14'),
('demo-00178-010', 'DEMO-00178-010', 3, 3, 2, 2, 4, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-10-15 14:56:27'),
('demo-00178-011', 'DEMO-00178-011', 4, 3, 4, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-05 15:13:57'),
('demo-00178-012', 'DEMO-00178-012', 4, 4, 3, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-16 10:09:59'),
('demo-00178-013', 'DEMO-00178-013', 3, 4, 4, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-15 12:28:39'),
('demo-00178-014', 'DEMO-00178-014', 3, 3, 2, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-11-08 11:50:03'),
('demo-00178-015', 'DEMO-00178-015', 4, 3, 2, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-18 15:28:08'),
('demo-00178-016', 'DEMO-00178-016', 5, 3, 4, 3, 3, 'EN_LINEA', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-09-01 10:36:44'),
('demo-00178-017', 'DEMO-00178-017', 5, 2, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-27 15:37:22'),
('demo-00178-018', 'DEMO-00178-018', 4, 4, 2, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-04 15:52:29'),
('demo-00178-019', 'DEMO-00178-019', 4, 4, 3, 3, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR,SIN_RESPUESTA}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-09-22 17:58:43'),
('demo-00178-020', 'DEMO-00178-020', 4, 2, 2, 3, 3, 'EN_LINEA', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-07-13 13:52:16'),
('demo-00178-021', 'DEMO-00178-021', 3, 2, 2, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-10-05 13:46:41'),
('demo-00178-022', 'DEMO-00178-022', 3, 4, 2, 4, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-30 13:45:55'),
('demo-00178-023', 'DEMO-00178-023', 4, 4, 2, 4, 5, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-12-09 08:26:55'),
('demo-00178-024', 'DEMO-00178-024', 4, 4, 2, 4, 2, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-15 15:19:06')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00178'
ON CONFLICT DO NOTHING;

-- HMO-00180 · 21 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00180-001', 'DEMO-00180-001', 4, 3, 4, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-18 11:11:37'),
('demo-00180-002', 'DEMO-00180-002', 2, 3, 2, 2, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-07-10 10:14:33'),
('demo-00180-003', 'DEMO-00180-003', 3, 4, 4, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-12-14 11:55:55'),
('demo-00180-004', 'DEMO-00180-004', 4, 4, 4, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-31 17:31:57'),
('demo-00180-005', 'DEMO-00180-005', 5, 4, 4, 3, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-09 11:16:41'),
('demo-00180-006', 'DEMO-00180-006', 4, 2, 2, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-07-03 17:01:02'),
('demo-00180-007', 'DEMO-00180-007', 3, 3, 3, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-05 17:52:46'),
('demo-00180-008', 'DEMO-00180-008', 5, 2, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-08 15:52:36'),
('demo-00180-009', 'DEMO-00180-009', 4, 3, 3, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-16 08:05:31'),
('demo-00180-010', 'DEMO-00180-010', 4, 2, 2, 3, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-10-06 11:37:23'),
('demo-00180-011', 'DEMO-00180-011', 3, 2, 3, 4, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-03 09:32:03'),
('demo-00180-012', 'DEMO-00180-012', 4, 3, 3, 2, 5, 'PRESENCIAL', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-08-20 13:47:04'),
('demo-00180-013', 'DEMO-00180-013', 3, 3, 3, 3, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-15 11:58:06'),
('demo-00180-014', 'DEMO-00180-014', 3, 3, 2, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-07-21 13:33:10'),
('demo-00180-015', 'DEMO-00180-015', 3, 4, 2, 3, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-08-27 16:37:56'),
('demo-00180-016', 'DEMO-00180-016', 5, 4, 3, 3, 2, 'EN_LINEA', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-07-25 11:14:22'),
('demo-00180-017', 'DEMO-00180-017', 3, 3, 3, 3, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-27 09:17:14'),
('demo-00180-018', 'DEMO-00180-018', 4, 2, 2, 3, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-04 16:42:08'),
('demo-00180-019', 'DEMO-00180-019', 4, 3, 4, 3, 2, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-10-26 10:21:01'),
('demo-00180-020', 'DEMO-00180-020', 3, 3, 2, 2, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-01 17:21:10'),
('demo-00180-021', 'DEMO-00180-021', 3, 2, 4, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-20 10:53:48')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00180'
ON CONFLICT DO NOTHING;

-- HMO-00181 · 11 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00181-001', 'DEMO-00181-001', 4, 4, 4, 3, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-11-30 10:13:09'),
('demo-00181-002', 'DEMO-00181-002', 3, 4, 4, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-07 13:47:44'),
('demo-00181-003', 'DEMO-00181-003', 4, 2, 2, 3, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-09-17 11:16:14'),
('demo-00181-004', 'DEMO-00181-004', 5, 4, 2, 2, 4, 'TELEFONICO', '{NO_CONTESTARON,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-17 09:51:13'),
('demo-00181-005', 'DEMO-00181-005', 4, 3, 3, 3, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-09 14:16:53'),
('demo-00181-006', 'DEMO-00181-006', 5, 4, 4, 3, 4, 'EN_LINEA', '{PLATAFORMA_FALLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-03 17:58:28'),
('demo-00181-007', 'DEMO-00181-007', 3, 2, 2, 3, 4, 'EN_LINEA', '{PLATAFORMA_FALLA}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-11-16 17:26:27'),
('demo-00181-008', 'DEMO-00181-008', 3, 3, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-03 08:26:06'),
('demo-00181-009', 'DEMO-00181-009', 5, 2, 3, 4, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-09 11:43:13'),
('demo-00181-010', 'DEMO-00181-010', 3, 2, 3, 3, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-01 16:51:33'),
('demo-00181-011', 'DEMO-00181-011', 4, 4, 3, 3, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-05 08:59:32')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00181'
ON CONFLICT DO NOTHING;

-- HMO-00185 · 4 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00185-001', 'DEMO-00185-001', 4, 2, 2, 2, 2, 'EN_LINEA', '{SIN_RESPUESTA,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-09-05 15:58:07'),
('demo-00185-002', 'DEMO-00185-002', 4, 4, 3, 2, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-21 12:42:59'),
('demo-00185-003', 'DEMO-00185-003', 3, 4, 2, 3, 2, 'EN_LINEA', '{DIFICIL_ENCONTRAR,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-29 15:50:16'),
('demo-00185-004', 'DEMO-00185-004', 3, 3, 3, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-08-01 11:07:37')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00185'
ON CONFLICT DO NOTHING;

-- HMO-00186 · 18 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00186-001', 'DEMO-00186-001', 5, 4, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-11-30 09:04:30'),
('demo-00186-002', 'DEMO-00186-002', 3, 3, 3, 3, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-19 11:22:07'),
('demo-00186-003', 'DEMO-00186-003', 2, 3, 1, 2, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-07-05 16:54:01'),
('demo-00186-004', 'DEMO-00186-004', 4, 3, 1, 3, 2, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-29 15:01:20'),
('demo-00186-005', 'DEMO-00186-005', 3, 3, 3, 2, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-02 16:27:25'),
('demo-00186-006', 'DEMO-00186-006', 4, 3, 3, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-01 17:49:22'),
('demo-00186-007', 'DEMO-00186-007', 2, 2, 2, 3, 3, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-21 13:45:17'),
('demo-00186-008', 'DEMO-00186-008', 4, 3, 2, 2, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR,SIN_RESPUESTA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-27 15:17:12'),
('demo-00186-009', 'DEMO-00186-009', 4, 2, 3, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-24 14:12:39'),
('demo-00186-010', 'DEMO-00186-010', 4, 3, 3, 2, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-26 14:19:49'),
('demo-00186-011', 'DEMO-00186-011', 3, 2, 3, 2, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-02 14:35:49'),
('demo-00186-012', 'DEMO-00186-012', 4, 3, 3, 3, 2, 'TELEFONICO', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', true, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-09-18 09:02:53'),
('demo-00186-013', 'DEMO-00186-013', 3, 2, 2, 3, 4, 'TELEFONICO', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-11-07 13:13:15'),
('demo-00186-014', 'DEMO-00186-014', 5, 4, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-10-30 16:33:36'),
('demo-00186-015', 'DEMO-00186-015', 4, 4, 3, 3, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-10-20 09:55:15'),
('demo-00186-016', 'DEMO-00186-016', 2, 3, 3, 1, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-04 12:59:52'),
('demo-00186-017', 'DEMO-00186-017', 3, 3, 3, 2, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-07-03 16:43:04'),
('demo-00186-018', 'DEMO-00186-018', 4, 3, 3, 3, 4, 'EN_LINEA', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-30 08:40:14')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00186'
ON CONFLICT DO NOTHING;

-- HMO-00187 · 21 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00187-001', 'DEMO-00187-001', 5, 4, 2, 3, 2, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-26 12:12:13'),
('demo-00187-002', 'DEMO-00187-002', 4, 4, 4, 2, 2, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-06 17:38:28'),
('demo-00187-003', 'DEMO-00187-003', 3, 4, 4, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-10 10:36:48'),
('demo-00187-004', 'DEMO-00187-004', 5, 3, 2, 3, 2, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-08-08 11:47:53'),
('demo-00187-005', 'DEMO-00187-005', 3, 2, 4, 3, 2, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-24 14:44:59'),
('demo-00187-006', 'DEMO-00187-006', 4, 3, 3, 3, 4, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-09-18 10:46:31'),
('demo-00187-007', 'DEMO-00187-007', 3, 3, 3, 4, 2, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-14 16:49:14'),
('demo-00187-008', 'DEMO-00187-008', 4, 4, 3, 3, 5, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-12-15 08:51:47'),
('demo-00187-009', 'DEMO-00187-009', 4, 4, 4, 3, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-16 09:48:56'),
('demo-00187-010', 'DEMO-00187-010', 4, 4, 3, 3, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-10-06 08:37:55'),
('demo-00187-011', 'DEMO-00187-011', 5, 3, 3, 2, 2, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-15 10:17:27'),
('demo-00187-012', 'DEMO-00187-012', 3, 4, 3, 2, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-07-31 14:02:42'),
('demo-00187-013', 'DEMO-00187-013', 3, 4, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', true, NULL, 'SIN_COMENTARIO', '2026-08-05 15:50:35'),
('demo-00187-014', 'DEMO-00187-014', 4, 3, 2, 3, 3, 'TELEFONICO', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-10-18 11:51:28'),
('demo-00187-015', 'DEMO-00187-015', 4, 3, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-07-26 15:00:22'),
('demo-00187-016', 'DEMO-00187-016', 4, 3, 3, 4, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR}', true, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-09-26 09:36:14'),
('demo-00187-017', 'DEMO-00187-017', 3, 3, 4, 3, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-08-13 17:43:59'),
('demo-00187-018', 'DEMO-00187-018', 3, 4, 2, 2, 4, 'EN_LINEA', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-28 13:05:13'),
('demo-00187-019', 'DEMO-00187-019', 3, 4, 2, 3, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-09-17 10:21:15'),
('demo-00187-020', 'DEMO-00187-020', 4, 3, 2, 3, 3, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-21 09:28:23'),
('demo-00187-021', 'DEMO-00187-021', 5, 3, 2, 4, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-08-12 17:41:40')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00187'
ON CONFLICT DO NOTHING;

-- HMO-00190 · 26 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00190-001', 'DEMO-00190-001', 3, 4, 3, 4, 4, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-10-06 16:53:20'),
('demo-00190-002', 'DEMO-00190-002', 3, 4, 3, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-09-26 10:15:12'),
('demo-00190-003', 'DEMO-00190-003', 3, 4, 2, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-10-21 14:46:43'),
('demo-00190-004', 'DEMO-00190-004', 3, 3, 3, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-27 12:20:25'),
('demo-00190-005', 'DEMO-00190-005', 4, 2, 2, 3, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-06-22 14:49:49'),
('demo-00190-006', 'DEMO-00190-006', 4, 4, 3, 4, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-02 13:05:39'),
('demo-00190-007', 'DEMO-00190-007', 5, 4, 4, 4, 3, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-12-08 14:42:11'),
('demo-00190-008', 'DEMO-00190-008', 4, 4, 3, 3, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-15 15:15:07'),
('demo-00190-009', 'DEMO-00190-009', 5, 2, 4, 4, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-02 09:59:03'),
('demo-00190-010', 'DEMO-00190-010', 3, 3, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-09 09:47:16'),
('demo-00190-011', 'DEMO-00190-011', 4, 3, 2, 2, 4, 'PRESENCIAL', '{}', true, NULL, 'SIN_COMENTARIO', '2026-10-03 12:13:35'),
('demo-00190-012', 'DEMO-00190-012', 3, 4, 3, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-09 10:21:15'),
('demo-00190-013', 'DEMO-00190-013', 3, 4, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-05 13:15:28'),
('demo-00190-014', 'DEMO-00190-014', 4, 4, 2, 4, 5, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-08-16 11:20:30'),
('demo-00190-015', 'DEMO-00190-015', 4, 4, 2, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-26 09:35:59'),
('demo-00190-016', 'DEMO-00190-016', 4, 2, 4, 3, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-07-04 09:21:24'),
('demo-00190-017', 'DEMO-00190-017', 5, 3, 4, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-15 17:30:42'),
('demo-00190-018', 'DEMO-00190-018', 5, 2, 3, 2, 4, 'EN_LINEA', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-08-07 10:17:21'),
('demo-00190-019', 'DEMO-00190-019', 4, 2, 4, 4, 3, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-12 08:53:14'),
('demo-00190-020', 'DEMO-00190-020', 4, 3, 2, 2, 4, 'EN_LINEA', '{SIN_RESPUESTA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-01 09:02:08'),
('demo-00190-021', 'DEMO-00190-021', 3, 4, 4, 4, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-12 13:51:33'),
('demo-00190-022', 'DEMO-00190-022', 4, 3, 2, 3, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR}', false, NULL, 'SIN_COMENTARIO', '2026-07-07 10:23:47'),
('demo-00190-023', 'DEMO-00190-023', 3, 3, 2, 4, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-12 16:51:49'),
('demo-00190-024', 'DEMO-00190-024', 3, 2, 2, 3, 2, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-20 17:08:39'),
('demo-00190-025', 'DEMO-00190-025', 4, 3, 2, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-06 13:11:01'),
('demo-00190-026', 'DEMO-00190-026', 4, 2, 3, 3, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-14 13:08:23')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00190'
ON CONFLICT DO NOTHING;

-- HMO-00192 · 13 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00192-001', 'DEMO-00192-001', 4, 2, 2, 2, 4, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-11-24 12:31:42'),
('demo-00192-002', 'DEMO-00192-002', 4, 4, 2, 2, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-10-16 12:30:21'),
('demo-00192-003', 'DEMO-00192-003', 3, 3, 3, 3, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-12 09:09:38'),
('demo-00192-004', 'DEMO-00192-004', 4, 2, 2, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-09-17 09:23:36'),
('demo-00192-005', 'DEMO-00192-005', 4, 3, 2, 3, 2, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-11 16:22:42'),
('demo-00192-006', 'DEMO-00192-006', 3, 2, 2, 2, 2, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-08-25 15:58:47'),
('demo-00192-007', 'DEMO-00192-007', 3, 3, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-05 17:39:37'),
('demo-00192-008', 'DEMO-00192-008', 4, 3, 2, 3, 3, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-06 11:26:20'),
('demo-00192-009', 'DEMO-00192-009', 4, 4, 4, 3, 3, 'EN_LINEA', '{PLATAFORMA_FALLA}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-08-09 09:08:48'),
('demo-00192-010', 'DEMO-00192-010', 3, 3, 3, 4, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-04 12:30:51'),
('demo-00192-011', 'DEMO-00192-011', 4, 3, 2, 2, 3, 'EN_LINEA', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-06-29 08:21:11'),
('demo-00192-012', 'DEMO-00192-012', 3, 3, 3, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-18 12:49:18'),
('demo-00192-013', 'DEMO-00192-013', 3, 2, 4, 2, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-26 14:52:43')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00192'
ON CONFLICT DO NOTHING;

-- HMO-00195 · 18 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00195-001', 'DEMO-00195-001', 4, 2, 2, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-16 13:15:08'),
('demo-00195-002', 'DEMO-00195-002', 2, 3, 3, 4, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-08-18 17:44:28'),
('demo-00195-003', 'DEMO-00195-003', 3, 2, 3, 3, 2, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-07-17 08:32:33'),
('demo-00195-004', 'DEMO-00195-004', 4, 3, 3, 3, 3, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-10-07 12:49:11'),
('demo-00195-005', 'DEMO-00195-005', 3, 3, 3, 2, 2, 'PRESENCIAL', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-08-18 10:40:36'),
('demo-00195-006', 'DEMO-00195-006', 3, 3, 2, 2, 3, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-09 13:34:33'),
('demo-00195-007', 'DEMO-00195-007', 4, 4, 2, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-05 09:43:33'),
('demo-00195-008', 'DEMO-00195-008', 2, 2, 2, 1, 2, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-28 17:27:14'),
('demo-00195-009', 'DEMO-00195-009', 3, 2, 3, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-30 08:18:47'),
('demo-00195-010', 'DEMO-00195-010', 4, 3, 2, 4, 3, 'EN_LINEA', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-08-04 08:06:35'),
('demo-00195-011', 'DEMO-00195-011', 3, 2, 3, 3, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-22 14:02:37'),
('demo-00195-012', 'DEMO-00195-012', 3, 2, 2, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-14 12:35:43'),
('demo-00195-013', 'DEMO-00195-013', 4, 3, 3, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-10-31 15:22:29'),
('demo-00195-014', 'DEMO-00195-014', 5, 3, 3, 2, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-10-19 14:33:34'),
('demo-00195-015', 'DEMO-00195-015', 3, 4, 3, 4, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-08-24 12:42:36'),
('demo-00195-016', 'DEMO-00195-016', 3, 3, 2, 3, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-18 14:30:47'),
('demo-00195-017', 'DEMO-00195-017', 4, 3, 3, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-08 11:46:36'),
('demo-00195-018', 'DEMO-00195-018', 3, 4, 2, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-13 15:52:42')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00195'
ON CONFLICT DO NOTHING;

-- HMO-00196 · 12 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00196-001', 'DEMO-00196-001', 3, 3, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-28 10:14:55'),
('demo-00196-002', 'DEMO-00196-002', 5, 3, 4, 2, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-21 08:04:38'),
('demo-00196-003', 'DEMO-00196-003', 4, 3, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-01 17:43:05'),
('demo-00196-004', 'DEMO-00196-004', 3, 4, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-03 11:16:47'),
('demo-00196-005', 'DEMO-00196-005', 3, 4, 4, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-28 13:44:34'),
('demo-00196-006', 'DEMO-00196-006', 3, 3, 2, 3, 2, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-24 14:52:54'),
('demo-00196-007', 'DEMO-00196-007', 3, 3, 4, 3, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-07-07 10:29:19'),
('demo-00196-008', 'DEMO-00196-008', 3, 3, 4, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-11-13 08:43:17'),
('demo-00196-009', 'DEMO-00196-009', 3, 2, 2, 2, 4, 'TELEFONICO', '{HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-20 16:43:14'),
('demo-00196-010', 'DEMO-00196-010', 4, 3, 2, 3, 4, 'TELEFONICO', '{}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-08-14 09:46:20'),
('demo-00196-011', 'DEMO-00196-011', 4, 4, 2, 3, 4, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-24 15:02:30'),
('demo-00196-012', 'DEMO-00196-012', 3, 4, 3, 4, 4, 'TELEFONICO', '{NO_CONTESTARON}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-11-01 17:49:48')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00196'
ON CONFLICT DO NOTHING;

-- HMO-00197 · 25 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00197-001', 'DEMO-00197-001', 4, 2, 4, 3, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-27 08:38:53'),
('demo-00197-002', 'DEMO-00197-002', 3, 2, 2, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-25 17:52:35'),
('demo-00197-003', 'DEMO-00197-003', 5, 3, 3, 3, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-12 14:58:06'),
('demo-00197-004', 'DEMO-00197-004', 3, 3, 3, 3, 2, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-05 15:31:43'),
('demo-00197-005', 'DEMO-00197-005', 3, 2, 4, 2, 4, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-20 11:40:59'),
('demo-00197-006', 'DEMO-00197-006', 4, 3, 2, 3, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-16 17:37:57'),
('demo-00197-007', 'DEMO-00197-007', 4, 4, 2, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-15 14:52:27'),
('demo-00197-008', 'DEMO-00197-008', 4, 3, 2, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-25 16:19:15'),
('demo-00197-009', 'DEMO-00197-009', 4, 3, 3, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-13 15:17:23'),
('demo-00197-010', 'DEMO-00197-010', 3, 4, 3, 1, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-15 12:14:12'),
('demo-00197-011', 'DEMO-00197-011', 4, 2, 3, 2, 2, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-29 15:18:04'),
('demo-00197-012', 'DEMO-00197-012', 3, 4, 3, 3, 3, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-11-11 15:10:39'),
('demo-00197-013', 'DEMO-00197-013', 3, 3, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-10 15:11:37'),
('demo-00197-014', 'DEMO-00197-014', 4, 2, 3, 2, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-30 11:58:36'),
('demo-00197-015', 'DEMO-00197-015', 2, 4, 2, 2, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-06-21 11:59:15'),
('demo-00197-016', 'DEMO-00197-016', 3, 2, 4, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-10-26 14:38:45'),
('demo-00197-017', 'DEMO-00197-017', 3, 4, 2, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-12 17:08:55'),
('demo-00197-018', 'DEMO-00197-018', 4, 3, 1, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-01 17:56:18'),
('demo-00197-019', 'DEMO-00197-019', 4, 3, 4, 2, 2, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA,HORARIO_RESTRINGIDO}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-09-26 13:45:42'),
('demo-00197-020', 'DEMO-00197-020', 4, 3, 4, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-17 10:00:33'),
('demo-00197-021', 'DEMO-00197-021', 4, 4, 2, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-10-04 16:23:04'),
('demo-00197-022', 'DEMO-00197-022', 3, 3, 2, 2, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-09-02 16:02:51'),
('demo-00197-023', 'DEMO-00197-023', 4, 4, 4, 2, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,SIN_RESPUESTA}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-07-04 17:05:45'),
('demo-00197-024', 'DEMO-00197-024', 3, 3, 3, 3, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-20 11:41:52'),
('demo-00197-025', 'DEMO-00197-025', 4, 3, 2, 3, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-10-06 08:29:35')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00197'
ON CONFLICT DO NOTHING;

-- HMO-00199 · 16 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00199-001', 'DEMO-00199-001', 4, 5, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-07-25 14:35:53'),
('demo-00199-002', 'DEMO-00199-002', 5, 4, 2, 4, 3, 'TELEFONICO', '{SIN_RESPUESTA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-13 09:28:28'),
('demo-00199-003', 'DEMO-00199-003', 3, 5, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-18 11:11:52'),
('demo-00199-004', 'DEMO-00199-004', 3, 4, 3, 3, 3, 'EN_LINEA', '{SIN_RESPUESTA}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-11-17 08:22:10'),
('demo-00199-005', 'DEMO-00199-005', 4, 5, 4, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-14 14:31:40'),
('demo-00199-006', 'DEMO-00199-006', 4, 3, 2, 3, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-06 09:17:44'),
('demo-00199-007', 'DEMO-00199-007', 5, 5, 3, 3, 3, 'TELEFONICO', '{NO_CONTESTARON,HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA}', true, NULL, 'SIN_COMENTARIO', '2026-12-15 08:24:39'),
('demo-00199-008', 'DEMO-00199-008', 4, 4, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-20 12:06:02'),
('demo-00199-009', 'DEMO-00199-009', 3, 4, 2, 3, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-26 13:36:51'),
('demo-00199-010', 'DEMO-00199-010', 5, 4, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-05 16:08:53'),
('demo-00199-011', 'DEMO-00199-011', 5, 4, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-22 08:23:47'),
('demo-00199-012', 'DEMO-00199-012', 3, 4, 3, 4, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-03 17:11:09'),
('demo-00199-013', 'DEMO-00199-013', 5, 3, 4, 3, 5, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-11-15 11:29:02'),
('demo-00199-014', 'DEMO-00199-014', 4, 4, 2, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-29 17:26:04'),
('demo-00199-015', 'DEMO-00199-015', 4, 4, 5, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-04 13:17:56'),
('demo-00199-016', 'DEMO-00199-016', 5, 4, 4, 4, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-30 14:26:27')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00199'
ON CONFLICT DO NOTHING;

-- HMO-00200 · 26 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00200-001', 'DEMO-00200-001', 4, 2, 4, 4, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-08 16:53:46'),
('demo-00200-002', 'DEMO-00200-002', 5, 5, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', true, NULL, 'SIN_COMENTARIO', '2026-11-27 09:16:15'),
('demo-00200-003', 'DEMO-00200-003', 4, 2, 4, 2, 5, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-12-12 09:46:09'),
('demo-00200-004', 'DEMO-00200-004', 3, 3, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-10 09:49:12'),
('demo-00200-005', 'DEMO-00200-005', 4, 4, 3, 3, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-07 14:17:19'),
('demo-00200-006', 'DEMO-00200-006', 4, 3, 3, 2, 4, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-01 15:43:18'),
('demo-00200-007', 'DEMO-00200-007', 4, 3, 3, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-02 12:17:18'),
('demo-00200-008', 'DEMO-00200-008', 4, 4, 4, 2, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-17 09:19:41'),
('demo-00200-009', 'DEMO-00200-009', 3, 4, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-08-27 16:52:53'),
('demo-00200-010', 'DEMO-00200-010', 5, 4, 3, 4, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-10-13 09:10:10'),
('demo-00200-011', 'DEMO-00200-011', 4, 3, 4, 2, 5, 'PRESENCIAL', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-09-25 17:05:34'),
('demo-00200-012', 'DEMO-00200-012', 4, 3, 3, 2, 3, 'TELEFONICO', '{NO_CONTESTARON}', false, NULL, 'SIN_COMENTARIO', '2026-07-29 11:50:00'),
('demo-00200-013', 'DEMO-00200-013', 5, 3, 3, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-05 15:08:23'),
('demo-00200-014', 'DEMO-00200-014', 4, 4, 4, 3, 3, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-11 10:51:04'),
('demo-00200-015', 'DEMO-00200-015', 4, 2, 3, 4, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-06-20 10:55:28'),
('demo-00200-016', 'DEMO-00200-016', 4, 3, 3, 4, 3, 'EN_LINEA', '{}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-10-07 08:20:14'),
('demo-00200-017', 'DEMO-00200-017', 4, 4, 4, 2, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-07-06 11:23:53'),
('demo-00200-018', 'DEMO-00200-018', 4, 4, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-06 15:58:30'),
('demo-00200-019', 'DEMO-00200-019', 3, 4, 3, 2, 4, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-09-04 17:46:20'),
('demo-00200-020', 'DEMO-00200-020', 3, 4, 3, 4, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-21 17:41:40'),
('demo-00200-021', 'DEMO-00200-021', 4, 4, 2, 4, 5, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-17 15:03:35'),
('demo-00200-022', 'DEMO-00200-022', 3, 5, 3, 4, 3, 'TELEFONICO', '{}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-12-14 14:28:21'),
('demo-00200-023', 'DEMO-00200-023', 5, 3, 4, 2, 4, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-27 08:00:51'),
('demo-00200-024', 'DEMO-00200-024', 3, 2, 2, 2, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-07-15 16:34:43'),
('demo-00200-025', 'DEMO-00200-025', 5, 3, 4, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-30 17:51:08'),
('demo-00200-026', 'DEMO-00200-026', 3, 4, 4, 4, 5, 'TELEFONICO', '{NO_CONTESTARON,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-03 13:00:56')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00200'
ON CONFLICT DO NOTHING;

-- HMO-00202 · 21 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00202-001', 'DEMO-00202-001', 5, 5, 2, 4, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-22 12:24:16'),
('demo-00202-002', 'DEMO-00202-002', 5, 4, 2, 3, 3, 'TELEFONICO', '{HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-04 10:24:41'),
('demo-00202-003', 'DEMO-00202-003', 3, 4, 4, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-27 12:37:09'),
('demo-00202-004', 'DEMO-00202-004', 3, 4, 4, 4, 3, 'EN_LINEA', '{NINGUNO}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-08-08 17:17:54'),
('demo-00202-005', 'DEMO-00202-005', 4, 3, 3, 2, 2, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-27 10:50:40'),
('demo-00202-006', 'DEMO-00202-006', 4, 4, 3, 4, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-12 09:38:31'),
('demo-00202-007', 'DEMO-00202-007', 4, 3, 4, 4, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-19 11:50:47'),
('demo-00202-008', 'DEMO-00202-008', 4, 4, 3, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-10 11:35:16'),
('demo-00202-009', 'DEMO-00202-009', 3, 3, 4, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-26 14:05:05'),
('demo-00202-010', 'DEMO-00202-010', 3, 4, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-11-25 15:08:54'),
('demo-00202-011', 'DEMO-00202-011', 3, 2, 2, 4, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-25 17:52:44'),
('demo-00202-012', 'DEMO-00202-012', 4, 3, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-04 09:39:05'),
('demo-00202-013', 'DEMO-00202-013', 4, 4, 3, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-13 15:47:49'),
('demo-00202-014', 'DEMO-00202-014', 4, 3, 3, 2, 3, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-11 12:34:02'),
('demo-00202-015', 'DEMO-00202-015', 4, 2, 3, 3, 5, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-11-20 10:10:07'),
('demo-00202-016', 'DEMO-00202-016', 3, 4, 2, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-20 17:57:24'),
('demo-00202-017', 'DEMO-00202-017', 5, 4, 3, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-08-31 13:19:45'),
('demo-00202-018', 'DEMO-00202-018', 4, 3, 4, 3, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-07-12 12:03:37'),
('demo-00202-019', 'DEMO-00202-019', 5, 4, 3, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-15 15:19:32'),
('demo-00202-020', 'DEMO-00202-020', 5, 3, 2, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-31 11:14:00'),
('demo-00202-021', 'DEMO-00202-021', 5, 4, 3, 2, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-11-03 12:27:58')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00202'
ON CONFLICT DO NOTHING;

-- HMO-00203 · 2 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00203-001', 'DEMO-00203-001', 2, 3, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-10-16 08:16:50'),
('demo-00203-002', 'DEMO-00203-002', 3, 3, 3, 2, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-07 17:40:36')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00203'
ON CONFLICT DO NOTHING;

-- HMO-00204 · 16 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00204-001', 'DEMO-00204-001', 5, 2, 2, 3, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-08-08 17:44:27'),
('demo-00204-002', 'DEMO-00204-002', 4, 3, 4, 2, 3, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-25 14:39:12'),
('demo-00204-003', 'DEMO-00204-003', 3, 2, 2, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-13 17:47:48'),
('demo-00204-004', 'DEMO-00204-004', 3, 4, 3, 2, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-10 08:04:02'),
('demo-00204-005', 'DEMO-00204-005', 3, 4, 3, 2, 4, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-27 16:22:51'),
('demo-00204-006', 'DEMO-00204-006', 3, 4, 2, 4, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-15 13:05:29'),
('demo-00204-007', 'DEMO-00204-007', 4, 2, 2, 2, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-29 08:28:17'),
('demo-00204-008', 'DEMO-00204-008', 3, 2, 4, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-27 17:54:32'),
('demo-00204-009', 'DEMO-00204-009', 3, 4, 3, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-11 10:32:39'),
('demo-00204-010', 'DEMO-00204-010', 5, 4, 2, 4, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-12 08:52:13'),
('demo-00204-011', 'DEMO-00204-011', 4, 3, 3, 2, 3, 'TELEFONICO', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-06-19 11:38:47'),
('demo-00204-012', 'DEMO-00204-012', 4, 5, 2, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-14 13:31:36'),
('demo-00204-013', 'DEMO-00204-013', 3, 3, 3, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-11-12 14:27:45'),
('demo-00204-014', 'DEMO-00204-014', 4, 3, 3, 3, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-10-29 15:53:33'),
('demo-00204-015', 'DEMO-00204-015', 3, 2, 3, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-05 09:30:18'),
('demo-00204-016', 'DEMO-00204-016', 3, 4, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-18 16:18:33')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00204'
ON CONFLICT DO NOTHING;

-- HMO-00205 · 6 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00205-001', 'DEMO-00205-001', 3, 3, 3, 2, 3, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-09-28 15:08:15'),
('demo-00205-002', 'DEMO-00205-002', 4, 2, 4, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-10-14 17:09:00'),
('demo-00205-003', 'DEMO-00205-003', 4, 3, 4, 3, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-07 10:35:07'),
('demo-00205-004', 'DEMO-00205-004', 3, 3, 2, 4, 3, 'EN_LINEA', '{NINGUNO}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-09-06 08:08:13'),
('demo-00205-005', 'DEMO-00205-005', 4, 3, 2, 3, 4, 'EN_LINEA', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-10-14 16:32:24'),
('demo-00205-006', 'DEMO-00205-006', 3, 3, 4, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-09-15 15:36:35')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00205'
ON CONFLICT DO NOTHING;

-- HMO-00210 · 7 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00210-001', 'DEMO-00210-001', 3, 4, 2, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-17 09:17:11'),
('demo-00210-002', 'DEMO-00210-002', 3, 3, 2, 3, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,TUVO_QUE_IR_EN_PERSONA}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-07-01 15:14:58'),
('demo-00210-003', 'DEMO-00210-003', 4, 2, 2, 2, 4, 'TELEFONICO', '{NO_CONTESTARON}', false, NULL, 'SIN_COMENTARIO', '2026-10-22 13:48:11'),
('demo-00210-004', 'DEMO-00210-004', 4, 2, 2, 3, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-12-09 16:44:04'),
('demo-00210-005', 'DEMO-00210-005', 5, 3, 2, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-10-01 08:16:26'),
('demo-00210-006', 'DEMO-00210-006', 3, 4, 2, 2, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-15 10:17:30'),
('demo-00210-007', 'DEMO-00210-007', 2, 4, 4, 2, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-06-25 14:03:40')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00210'
ON CONFLICT DO NOTHING;

-- HMO-00211 · 6 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00211-001', 'DEMO-00211-001', 4, 3, 3, 2, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-12 16:13:03'),
('demo-00211-002', 'DEMO-00211-002', 2, 3, 3, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-05 16:41:49'),
('demo-00211-003', 'DEMO-00211-003', 4, 3, 3, 2, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-11-19 16:05:56'),
('demo-00211-004', 'DEMO-00211-004', 4, 4, 2, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-16 15:50:54'),
('demo-00211-005', 'DEMO-00211-005', 4, 4, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-13 13:08:38'),
('demo-00211-006', 'DEMO-00211-006', 4, 4, 4, 2, 2, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-08 10:12:48')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00211'
ON CONFLICT DO NOTHING;

-- HMO-00214 · 14 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00214-001', 'DEMO-00214-001', 4, 3, 3, 3, 4, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-05 10:47:54'),
('demo-00214-002', 'DEMO-00214-002', 3, 4, 2, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-28 11:10:22'),
('demo-00214-003', 'DEMO-00214-003', 3, 3, 4, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-05 10:20:22'),
('demo-00214-004', 'DEMO-00214-004', 4, 2, 3, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-23 17:04:21'),
('demo-00214-005', 'DEMO-00214-005', 4, 3, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-15 16:07:47'),
('demo-00214-006', 'DEMO-00214-006', 5, 5, 4, 4, 4, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA,TUVO_QUE_IR_EN_PERSONA}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-11-25 13:48:29'),
('demo-00214-007', 'DEMO-00214-007', 4, 4, 3, 3, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-14 17:00:32'),
('demo-00214-008', 'DEMO-00214-008', 5, 4, 3, 4, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-13 10:48:36'),
('demo-00214-009', 'DEMO-00214-009', 3, 4, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-18 09:06:20'),
('demo-00214-010', 'DEMO-00214-010', 3, 3, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-04 15:47:23'),
('demo-00214-011', 'DEMO-00214-011', 5, 3, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-08-28 17:36:30'),
('demo-00214-012', 'DEMO-00214-012', 4, 2, 2, 4, 3, 'TELEFONICO', '{}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-11-03 15:29:44'),
('demo-00214-013', 'DEMO-00214-013', 4, 4, 3, 2, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-15 17:20:59'),
('demo-00214-014', 'DEMO-00214-014', 3, 3, 2, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-07-20 11:36:06')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00214'
ON CONFLICT DO NOTHING;

-- HMO-00219 · 17 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00219-001', 'DEMO-00219-001', 4, 5, 2, 4, 3, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-09 13:57:09'),
('demo-00219-002', 'DEMO-00219-002', 4, 2, 2, 3, 4, 'EN_LINEA', '{PLATAFORMA_FALLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-21 10:24:56'),
('demo-00219-003', 'DEMO-00219-003', 5, 2, 4, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-01 09:07:24'),
('demo-00219-004', 'DEMO-00219-004', 5, 3, 3, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-11-08 09:19:46'),
('demo-00219-005', 'DEMO-00219-005', 4, 4, 2, 2, 2, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-10 13:11:08'),
('demo-00219-006', 'DEMO-00219-006', 3, 4, 3, 2, 2, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-06 08:34:04'),
('demo-00219-007', 'DEMO-00219-007', 4, 3, 3, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-03 16:50:31'),
('demo-00219-008', 'DEMO-00219-008', 5, 4, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-29 08:13:18'),
('demo-00219-009', 'DEMO-00219-009', 4, 2, 4, 4, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-11-22 16:37:49'),
('demo-00219-010', 'DEMO-00219-010', 3, 3, 2, 3, 4, 'EN_LINEA', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-09-21 09:10:38'),
('demo-00219-011', 'DEMO-00219-011', 4, 3, 3, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-11-22 13:58:52'),
('demo-00219-012', 'DEMO-00219-012', 3, 4, 3, 4, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-01 10:25:39'),
('demo-00219-013', 'DEMO-00219-013', 4, 4, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-28 16:23:24'),
('demo-00219-014', 'DEMO-00219-014', 5, 3, 2, 2, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-16 13:16:28'),
('demo-00219-015', 'DEMO-00219-015', 4, 4, 2, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-21 17:25:16'),
('demo-00219-016', 'DEMO-00219-016', 5, 3, 3, 4, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-18 14:53:58'),
('demo-00219-017', 'DEMO-00219-017', 4, 3, 3, 2, 3, 'TELEFONICO', '{NO_CONTESTARON,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-06 16:39:55')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00219'
ON CONFLICT DO NOTHING;

-- HMO-00220 · 17 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00220-001', 'DEMO-00220-001', 3, 3, 2, 3, 2, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-29 09:20:40'),
('demo-00220-002', 'DEMO-00220-002', 3, 2, 2, 2, 4, 'EN_LINEA', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-04 12:41:56'),
('demo-00220-003', 'DEMO-00220-003', 3, 2, 3, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-17 08:55:44'),
('demo-00220-004', 'DEMO-00220-004', 4, 3, 4, 2, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-27 08:35:52'),
('demo-00220-005', 'DEMO-00220-005', 4, 2, 4, 2, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-01 15:50:39'),
('demo-00220-006', 'DEMO-00220-006', 2, 3, 2, 1, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-07 13:25:58'),
('demo-00220-007', 'DEMO-00220-007', 4, 4, 3, 4, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-25 12:12:27'),
('demo-00220-008', 'DEMO-00220-008', 2, 2, 2, 2, 2, 'PRESENCIAL', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-07-08 14:17:00'),
('demo-00220-009', 'DEMO-00220-009', 3, 3, 2, 3, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-15 08:49:27'),
('demo-00220-010', 'DEMO-00220-010', 3, 4, 2, 2, 2, 'TELEFONICO', '{HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-27 11:12:15'),
('demo-00220-011', 'DEMO-00220-011', 4, 3, 3, 2, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-12-03 14:30:58'),
('demo-00220-012', 'DEMO-00220-012', 3, 3, 3, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-09-07 10:29:49'),
('demo-00220-013', 'DEMO-00220-013', 2, 2, 4, 1, 4, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-06-28 17:50:14'),
('demo-00220-014', 'DEMO-00220-014', 3, 2, 3, 3, 4, 'TELEFONICO', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-08-04 08:12:36'),
('demo-00220-015', 'DEMO-00220-015', 3, 3, 3, 4, 2, 'TELEFONICO', '{HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-12-15 15:05:30'),
('demo-00220-016', 'DEMO-00220-016', 4, 2, 2, 2, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-28 13:48:39'),
('demo-00220-017', 'DEMO-00220-017', 3, 4, 2, 3, 4, 'TELEFONICO', '{}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-11-24 12:26:07')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00220'
ON CONFLICT DO NOTHING;

-- HMO-00225 · 6 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00225-001', 'DEMO-00225-001', 3, 3, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-06 15:55:32'),
('demo-00225-002', 'DEMO-00225-002', 4, 2, 3, 3, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-20 15:46:14'),
('demo-00225-003', 'DEMO-00225-003', 3, 3, 2, 2, 2, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-11-30 10:51:15'),
('demo-00225-004', 'DEMO-00225-004', 3, 4, 2, 2, 3, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-07-16 09:33:39'),
('demo-00225-005', 'DEMO-00225-005', 2, 3, 4, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-08-10 10:51:14'),
('demo-00225-006', 'DEMO-00225-006', 5, 3, 3, 3, 3, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-29 10:43:03')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00225'
ON CONFLICT DO NOTHING;

-- HMO-00227 · 16 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00227-001', 'DEMO-00227-001', 4, 4, 2, 2, 3, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-27 14:52:33'),
('demo-00227-002', 'DEMO-00227-002', 4, 4, 2, 2, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-14 08:14:50'),
('demo-00227-003', 'DEMO-00227-003', 5, 4, 3, 4, 3, 'TELEFONICO', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-10-28 13:21:31'),
('demo-00227-004', 'DEMO-00227-004', 5, 4, 4, 2, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-06 09:10:33'),
('demo-00227-005', 'DEMO-00227-005', 3, 4, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-17 13:22:24'),
('demo-00227-006', 'DEMO-00227-006', 4, 3, 4, 4, 4, 'TELEFONICO', '{}', true, NULL, 'SIN_COMENTARIO', '2026-08-27 08:25:59'),
('demo-00227-007', 'DEMO-00227-007', 5, 4, 3, 3, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-31 17:12:25'),
('demo-00227-008', 'DEMO-00227-008', 4, 2, 4, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-27 13:58:22'),
('demo-00227-009', 'DEMO-00227-009', 4, 4, 4, 2, 4, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-11-27 08:42:05'),
('demo-00227-010', 'DEMO-00227-010', 3, 2, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', true, NULL, 'SIN_COMENTARIO', '2026-09-26 15:01:25'),
('demo-00227-011', 'DEMO-00227-011', 3, 4, 3, 3, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR,SIN_RESPUESTA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-20 14:27:03'),
('demo-00227-012', 'DEMO-00227-012', 3, 3, 3, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-25 15:03:52'),
('demo-00227-013', 'DEMO-00227-013', 3, 4, 3, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-31 10:31:30'),
('demo-00227-014', 'DEMO-00227-014', 4, 2, 4, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-21 08:37:12'),
('demo-00227-015', 'DEMO-00227-015', 5, 2, 2, 3, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-06-26 08:53:42'),
('demo-00227-016', 'DEMO-00227-016', 5, 2, 3, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-10 14:06:32')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00227'
ON CONFLICT DO NOTHING;

-- HMO-00230 · 25 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00230-001', 'DEMO-00230-001', 4, 3, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-07-08 09:59:02'),
('demo-00230-002', 'DEMO-00230-002', 4, 3, 4, 2, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-09-10 15:23:37'),
('demo-00230-003', 'DEMO-00230-003', 4, 4, 3, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-07 16:36:33'),
('demo-00230-004', 'DEMO-00230-004', 4, 4, 2, 3, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-07-25 16:58:35'),
('demo-00230-005', 'DEMO-00230-005', 3, 3, 4, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-09-12 09:03:43'),
('demo-00230-006', 'DEMO-00230-006', 3, 3, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-10-12 13:41:30'),
('demo-00230-007', 'DEMO-00230-007', 5, 3, 4, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-27 17:51:48'),
('demo-00230-008', 'DEMO-00230-008', 3, 4, 2, 4, 4, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-12 10:09:43'),
('demo-00230-009', 'DEMO-00230-009', 2, 3, 4, 2, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-25 08:06:56'),
('demo-00230-010', 'DEMO-00230-010', 3, 4, 4, 3, 5, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-20 16:22:34'),
('demo-00230-011', 'DEMO-00230-011', 3, 4, 3, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-20 11:04:28'),
('demo-00230-012', 'DEMO-00230-012', 4, 4, 4, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-23 12:41:39'),
('demo-00230-013', 'DEMO-00230-013', 3, 3, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-18 09:37:43'),
('demo-00230-014', 'DEMO-00230-014', 4, 3, 4, 2, 3, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-12-08 12:56:30'),
('demo-00230-015', 'DEMO-00230-015', 4, 4, 4, 4, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-14 09:13:46'),
('demo-00230-016', 'DEMO-00230-016', 3, 2, 2, 3, 2, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-18 17:59:42'),
('demo-00230-017', 'DEMO-00230-017', 5, 3, 2, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-14 13:15:28'),
('demo-00230-018', 'DEMO-00230-018', 3, 4, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', true, NULL, 'SIN_COMENTARIO', '2026-07-03 14:57:23'),
('demo-00230-019', 'DEMO-00230-019', 4, 4, 4, 3, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-05 08:40:36'),
('demo-00230-020', 'DEMO-00230-020', 3, 2, 3, 2, 3, 'TELEFONICO', '{NINGUNO}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-07-29 10:30:59'),
('demo-00230-021', 'DEMO-00230-021', 4, 4, 3, 2, 2, 'TELEFONICO', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-08-25 09:35:28'),
('demo-00230-022', 'DEMO-00230-022', 3, 3, 4, 4, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-10-16 10:36:36'),
('demo-00230-023', 'DEMO-00230-023', 3, 4, 2, 3, 2, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-03 16:11:00'),
('demo-00230-024', 'DEMO-00230-024', 3, 3, 4, 4, 2, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-17 09:58:14'),
('demo-00230-025', 'DEMO-00230-025', 3, 3, 3, 4, 4, 'TELEFONICO', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-10-30 17:32:41')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00230'
ON CONFLICT DO NOTHING;

-- HMO-00231 · 9 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00231-001', 'DEMO-00231-001', 2, 3, 3, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-20 16:49:10'),
('demo-00231-002', 'DEMO-00231-002', 4, 4, 4, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-25 15:29:15'),
('demo-00231-003', 'DEMO-00231-003', 4, 4, 3, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-29 16:19:15'),
('demo-00231-004', 'DEMO-00231-004', 4, 3, 2, 3, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-12 17:22:23'),
('demo-00231-005', 'DEMO-00231-005', 3, 3, 2, 2, 2, 'EN_LINEA', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-15 09:03:12'),
('demo-00231-006', 'DEMO-00231-006', 4, 4, 2, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-15 16:46:59'),
('demo-00231-007', 'DEMO-00231-007', 4, 3, 2, 3, 3, 'PRESENCIAL', '{}', true, NULL, 'SIN_COMENTARIO', '2026-09-05 12:15:02'),
('demo-00231-008', 'DEMO-00231-008', 4, 4, 2, 3, 4, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-11-23 10:38:36'),
('demo-00231-009', 'DEMO-00231-009', 3, 3, 3, 3, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-16 09:08:09')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00231'
ON CONFLICT DO NOTHING;

-- HMO-00232 · 17 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00232-001', 'DEMO-00232-001', 3, 4, 4, 3, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-11-16 13:42:25'),
('demo-00232-002', 'DEMO-00232-002', 4, 3, 2, 3, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-27 15:30:42'),
('demo-00232-003', 'DEMO-00232-003', 3, 4, 2, 1, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR,TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-09-19 11:43:15'),
('demo-00232-004', 'DEMO-00232-004', 2, 2, 2, 2, 2, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-24 10:48:47'),
('demo-00232-005', 'DEMO-00232-005', 3, 2, 3, 3, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-11 10:22:53'),
('demo-00232-006', 'DEMO-00232-006', 3, 3, 1, 2, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-23 09:19:26'),
('demo-00232-007', 'DEMO-00232-007', 3, 2, 3, 3, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-07-13 11:59:12'),
('demo-00232-008', 'DEMO-00232-008', 4, 2, 2, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-04 11:21:22'),
('demo-00232-009', 'DEMO-00232-009', 3, 3, 3, 2, 2, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-05 09:00:16'),
('demo-00232-010', 'DEMO-00232-010', 3, 4, 2, 3, 2, 'TELEFONICO', '{COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-09-03 09:15:39'),
('demo-00232-011', 'DEMO-00232-011', 4, 3, 2, 3, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-25 09:00:18'),
('demo-00232-012', 'DEMO-00232-012', 4, 3, 3, 3, 2, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-15 12:56:59'),
('demo-00232-013', 'DEMO-00232-013', 4, 3, 4, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-12 13:56:07'),
('demo-00232-014', 'DEMO-00232-014', 4, 4, 3, 3, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-21 14:21:32'),
('demo-00232-015', 'DEMO-00232-015', 3, 2, 2, 2, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-23 08:31:19'),
('demo-00232-016', 'DEMO-00232-016', 2, 2, 1, 2, 2, 'PRESENCIAL', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-07-18 13:26:32'),
('demo-00232-017', 'DEMO-00232-017', 4, 2, 3, 4, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-26 13:41:04')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00232'
ON CONFLICT DO NOTHING;

-- HMO-00250 · 22 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00250-001', 'DEMO-00250-001', 4, 3, 3, 2, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-04 11:02:54'),
('demo-00250-002', 'DEMO-00250-002', 4, 3, 2, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-15 13:35:32'),
('demo-00250-003', 'DEMO-00250-003', 4, 3, 2, 4, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-23 13:58:31'),
('demo-00250-004', 'DEMO-00250-004', 4, 3, 3, 2, 2, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-14 14:06:47'),
('demo-00250-005', 'DEMO-00250-005', 3, 2, 3, 3, 2, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-06-23 17:39:56'),
('demo-00250-006', 'DEMO-00250-006', 3, 2, 3, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-13 10:15:47'),
('demo-00250-007', 'DEMO-00250-007', 4, 3, 4, 3, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-26 14:09:17'),
('demo-00250-008', 'DEMO-00250-008', 4, 4, 4, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-12 11:29:31'),
('demo-00250-009', 'DEMO-00250-009', 4, 3, 3, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-12 16:48:48'),
('demo-00250-010', 'DEMO-00250-010', 4, 2, 2, 3, 4, 'TELEFONICO', '{NO_CONTESTARON,SIN_RESPUESTA,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-10-01 08:56:07'),
('demo-00250-011', 'DEMO-00250-011', 3, 2, 3, 4, 3, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-07-20 09:38:15'),
('demo-00250-012', 'DEMO-00250-012', 5, 4, 2, 3, 5, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-11 16:33:47'),
('demo-00250-013', 'DEMO-00250-013', 3, 4, 3, 4, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-16 14:01:43'),
('demo-00250-014', 'DEMO-00250-014', 4, 2, 3, 4, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-21 13:10:03'),
('demo-00250-015', 'DEMO-00250-015', 3, 2, 3, 3, 4, 'TELEFONICO', '{NO_CONTESTARON,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-11 08:26:41'),
('demo-00250-016', 'DEMO-00250-016', 4, 4, 4, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-09-07 15:06:52'),
('demo-00250-017', 'DEMO-00250-017', 3, 3, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-09 10:14:30'),
('demo-00250-018', 'DEMO-00250-018', 3, 3, 2, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-11-20 17:56:35'),
('demo-00250-019', 'DEMO-00250-019', 3, 3, 4, 2, 2, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-29 17:05:29'),
('demo-00250-020', 'DEMO-00250-020', 3, 3, 2, 3, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-10-26 17:00:32'),
('demo-00250-021', 'DEMO-00250-021', 3, 3, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-15 08:02:25'),
('demo-00250-022', 'DEMO-00250-022', 4, 3, 3, 2, 2, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-02 09:40:10')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00250'
ON CONFLICT DO NOTHING;

-- HMO-00252 · 10 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00252-001', 'DEMO-00252-001', 4, 2, 3, 2, 2, 'TELEFONICO', '{}', true, NULL, 'SIN_COMENTARIO', '2026-08-24 09:10:42'),
('demo-00252-002', 'DEMO-00252-002', 5, 4, 2, 3, 4, 'TELEFONICO', '{NO_CONTESTARON}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-19 08:25:44'),
('demo-00252-003', 'DEMO-00252-003', 2, 4, 3, 2, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-30 16:03:06'),
('demo-00252-004', 'DEMO-00252-004', 4, 4, 2, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-27 10:10:56'),
('demo-00252-005', 'DEMO-00252-005', 3, 2, 2, 3, 2, 'EN_LINEA', '{PLATAFORMA_FALLA}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-07-12 12:59:46'),
('demo-00252-006', 'DEMO-00252-006', 4, 4, 3, 2, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-01 13:30:55'),
('demo-00252-007', 'DEMO-00252-007', 4, 2, 4, 2, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-10-16 08:37:17'),
('demo-00252-008', 'DEMO-00252-008', 3, 4, 3, 2, 3, 'PRESENCIAL', '{}', true, NULL, 'SIN_COMENTARIO', '2026-09-08 08:05:15'),
('demo-00252-009', 'DEMO-00252-009', 3, 3, 3, 3, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,TUVO_QUE_IR_EN_PERSONA}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-09-13 08:56:04'),
('demo-00252-010', 'DEMO-00252-010', 4, 3, 2, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-07-14 11:09:30')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00252'
ON CONFLICT DO NOTHING;

-- HMO-00256 · 11 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00256-001', 'DEMO-00256-001', 4, 4, 3, 2, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-04 10:33:13'),
('demo-00256-002', 'DEMO-00256-002', 3, 3, 3, 3, 3, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-10-02 16:34:24'),
('demo-00256-003', 'DEMO-00256-003', 4, 4, 2, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-23 12:05:07'),
('demo-00256-004', 'DEMO-00256-004', 3, 4, 3, 2, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-14 15:36:16'),
('demo-00256-005', 'DEMO-00256-005', 3, 3, 3, 3, 4, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-20 16:16:13'),
('demo-00256-006', 'DEMO-00256-006', 3, 4, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-08-31 14:20:00'),
('demo-00256-007', 'DEMO-00256-007', 3, 3, 3, 3, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR}', false, NULL, 'SIN_COMENTARIO', '2026-06-28 17:10:07'),
('demo-00256-008', 'DEMO-00256-008', 3, 4, 4, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-19 14:44:00'),
('demo-00256-009', 'DEMO-00256-009', 4, 4, 4, 2, 4, 'TELEFONICO', '{}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-11-24 11:30:44'),
('demo-00256-010', 'DEMO-00256-010', 5, 4, 2, 4, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-11-22 12:33:34'),
('demo-00256-011', 'DEMO-00256-011', 3, 4, 4, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-12-09 15:12:52')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00256'
ON CONFLICT DO NOTHING;

-- HMO-00267 · 8 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00267-001', 'DEMO-00267-001', 2, 3, 3, 2, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-19 10:07:32'),
('demo-00267-002', 'DEMO-00267-002', 4, 2, 2, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-29 11:37:28'),
('demo-00267-003', 'DEMO-00267-003', 3, 3, 3, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-30 08:04:01'),
('demo-00267-004', 'DEMO-00267-004', 3, 4, 2, 2, 2, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-10-05 13:47:20'),
('demo-00267-005', 'DEMO-00267-005', 4, 4, 2, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-21 08:36:10'),
('demo-00267-006', 'DEMO-00267-006', 3, 2, 1, 3, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', true, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-10-20 13:09:36'),
('demo-00267-007', 'DEMO-00267-007', 4, 2, 2, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-06-30 13:58:11'),
('demo-00267-008', 'DEMO-00267-008', 3, 2, 1, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-07-23 14:26:17')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00267'
ON CONFLICT DO NOTHING;

-- HMO-00269 · 15 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00269-001', 'DEMO-00269-001', 5, 4, 5, 3, 5, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-24 17:11:01'),
('demo-00269-002', 'DEMO-00269-002', 5, 3, 4, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-15 10:02:01'),
('demo-00269-003', 'DEMO-00269-003', 5, 5, 5, 3, 4, 'EN_LINEA', '{PLATAFORMA_FALLA}', false, NULL, 'SIN_COMENTARIO', '2026-08-27 17:19:26'),
('demo-00269-004', 'DEMO-00269-004', 5, 4, 4, 4, 4, 'TELEFONICO', '{HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-15 12:44:53'),
('demo-00269-005', 'DEMO-00269-005', 4, 4, 3, 4, 3, 'EN_LINEA', '{}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-07-13 13:19:21'),
('demo-00269-006', 'DEMO-00269-006', 5, 4, 3, 3, 5, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-07-04 15:21:31'),
('demo-00269-007', 'DEMO-00269-007', 5, 5, 4, 5, 5, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-12-06 14:51:59'),
('demo-00269-008', 'DEMO-00269-008', 4, 4, 4, 4, 4, 'EN_LINEA', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-09-28 17:31:45'),
('demo-00269-009', 'DEMO-00269-009', 5, 5, 5, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-23 15:55:19'),
('demo-00269-010', 'DEMO-00269-010', 5, 5, 5, 5, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-22 11:44:44'),
('demo-00269-011', 'DEMO-00269-011', 5, 4, 4, 3, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-17 08:00:28'),
('demo-00269-012', 'DEMO-00269-012', 5, 4, 3, 3, 5, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-11-07 09:27:01'),
('demo-00269-013', 'DEMO-00269-013', 3, 3, 3, 3, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-19 12:39:53'),
('demo-00269-014', 'DEMO-00269-014', 5, 4, 3, 3, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-22 12:25:31'),
('demo-00269-015', 'DEMO-00269-015', 5, 4, 5, 4, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-20 17:19:40')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00269'
ON CONFLICT DO NOTHING;

-- HMO-00271 · 11 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00271-001', 'DEMO-00271-001', 3, 3, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-06-21 15:15:20'),
('demo-00271-002', 'DEMO-00271-002', 5, 3, 3, 4, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-08-22 13:40:36'),
('demo-00271-003', 'DEMO-00271-003', 5, 3, 3, 3, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-12-07 13:29:39'),
('demo-00271-004', 'DEMO-00271-004', 3, 4, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-15 14:45:54'),
('demo-00271-005', 'DEMO-00271-005', 4, 4, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-20 14:26:48'),
('demo-00271-006', 'DEMO-00271-006', 4, 4, 3, 4, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-06-27 08:46:25'),
('demo-00271-007', 'DEMO-00271-007', 4, 4, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-07-14 12:16:01'),
('demo-00271-008', 'DEMO-00271-008', 4, 4, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-24 15:57:04'),
('demo-00271-009', 'DEMO-00271-009', 5, 2, 3, 3, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-08 08:23:15'),
('demo-00271-010', 'DEMO-00271-010', 5, 3, 3, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-09-25 13:35:28'),
('demo-00271-011', 'DEMO-00271-011', 4, 3, 3, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-01 10:45:38')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00271'
ON CONFLICT DO NOTHING;

-- HMO-00272 · 11 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00272-001', 'DEMO-00272-001', 3, 3, 2, 3, 3, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-06-26 17:28:11'),
('demo-00272-002', 'DEMO-00272-002', 5, 2, 2, 2, 5, 'EN_LINEA', '{SIN_RESPUESTA}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-07-26 14:11:23'),
('demo-00272-003', 'DEMO-00272-003', 5, 5, 4, 3, 5, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-07 10:17:54'),
('demo-00272-004', 'DEMO-00272-004', 4, 4, 5, 2, 5, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-28 12:22:19'),
('demo-00272-005', 'DEMO-00272-005', 3, 4, 3, 2, 4, 'EN_LINEA', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-15 11:51:17'),
('demo-00272-006', 'DEMO-00272-006', 4, 5, 3, 3, 5, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-11-11 10:27:47'),
('demo-00272-007', 'DEMO-00272-007', 5, 3, 3, 5, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-11-12 10:18:50'),
('demo-00272-008', 'DEMO-00272-008', 3, 2, 2, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-21 14:37:38'),
('demo-00272-009', 'DEMO-00272-009', 5, 4, 3, 4, 4, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-15 09:47:22'),
('demo-00272-010', 'DEMO-00272-010', 4, 3, 2, 4, 3, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-26 17:31:51'),
('demo-00272-011', 'DEMO-00272-011', 5, 3, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-30 09:58:54')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00272'
ON CONFLICT DO NOTHING;

-- HMO-00274 · 4 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00274-001', 'DEMO-00274-001', 3, 3, 2, 4, 2, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-07-13 13:03:23'),
('demo-00274-002', 'DEMO-00274-002', 4, 3, 4, 4, 3, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-09-26 08:22:38'),
('demo-00274-003', 'DEMO-00274-003', 5, 3, 4, 5, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-14 17:43:55'),
('demo-00274-004', 'DEMO-00274-004', 3, 4, 2, 4, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-03 10:11:43')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00274'
ON CONFLICT DO NOTHING;

-- HMO-00275 · 20 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00275-001', 'DEMO-00275-001', 5, 3, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', true, NULL, 'SIN_COMENTARIO', '2026-10-19 17:28:08'),
('demo-00275-002', 'DEMO-00275-002', 4, 3, 2, 2, 5, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-07-26 15:26:45'),
('demo-00275-003', 'DEMO-00275-003', 4, 5, 4, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-05 16:02:54'),
('demo-00275-004', 'DEMO-00275-004', 3, 4, 2, 3, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-04 17:27:41'),
('demo-00275-005', 'DEMO-00275-005', 5, 3, 4, 4, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-01 08:39:09'),
('demo-00275-006', 'DEMO-00275-006', 5, 5, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-01 09:19:07'),
('demo-00275-007', 'DEMO-00275-007', 5, 4, 4, 4, 3, 'PRESENCIAL', '{}', true, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-08-18 15:46:33'),
('demo-00275-008', 'DEMO-00275-008', 5, 4, 4, 4, 3, 'EN_LINEA', '{NINGUNO}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-11-07 12:47:03'),
('demo-00275-009', 'DEMO-00275-009', 4, 3, 3, 4, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-08 12:36:15'),
('demo-00275-010', 'DEMO-00275-010', 4, 4, 3, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-12-09 16:08:39'),
('demo-00275-011', 'DEMO-00275-011', 4, 5, 3, 4, 5, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-27 11:00:48'),
('demo-00275-012', 'DEMO-00275-012', 2, 4, 3, 3, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-22 14:04:23'),
('demo-00275-013', 'DEMO-00275-013', 4, 3, 3, 4, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-03 08:24:05'),
('demo-00275-014', 'DEMO-00275-014', 4, 4, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-21 15:12:23'),
('demo-00275-015', 'DEMO-00275-015', 4, 5, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-21 16:20:26'),
('demo-00275-016', 'DEMO-00275-016', 4, 2, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-17 14:51:18'),
('demo-00275-017', 'DEMO-00275-017', 5, 5, 2, 3, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-25 12:45:31'),
('demo-00275-018', 'DEMO-00275-018', 4, 3, 2, 2, 3, 'TELEFONICO', '{NO_CONTESTARON,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-29 12:24:24'),
('demo-00275-019', 'DEMO-00275-019', 3, 3, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-21 12:05:20'),
('demo-00275-020', 'DEMO-00275-020', 5, 3, 3, 5, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-19 10:49:47')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00275'
ON CONFLICT DO NOTHING;

-- HMO-00276 · 22 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00276-001', 'DEMO-00276-001', 4, 3, 4, 4, 5, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-25 12:45:36'),
('demo-00276-002', 'DEMO-00276-002', 3, 3, 4, 3, 4, 'EN_LINEA', '{SIN_RESPUESTA,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-09 12:28:58'),
('demo-00276-003', 'DEMO-00276-003', 4, 3, 3, 3, 5, 'PRESENCIAL', '{NINGUNO}', true, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-12-05 12:03:21'),
('demo-00276-004', 'DEMO-00276-004', 4, 3, 5, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-09-27 09:43:55'),
('demo-00276-005', 'DEMO-00276-005', 5, 4, 3, 4, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-08-25 15:57:26'),
('demo-00276-006', 'DEMO-00276-006', 4, 5, 4, 4, 5, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-07-26 10:51:43'),
('demo-00276-007', 'DEMO-00276-007', 5, 3, 5, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-01 08:33:41'),
('demo-00276-008', 'DEMO-00276-008', 4, 4, 4, 3, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-03 13:16:19'),
('demo-00276-009', 'DEMO-00276-009', 5, 4, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-05 08:30:00'),
('demo-00276-010', 'DEMO-00276-010', 4, 5, 3, 4, 5, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-10-29 10:10:23'),
('demo-00276-011', 'DEMO-00276-011', 3, 4, 2, 3, 3, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-07-11 09:43:50'),
('demo-00276-012', 'DEMO-00276-012', 4, 4, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-11-27 08:39:00'),
('demo-00276-013', 'DEMO-00276-013', 4, 4, 3, 5, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-25 11:59:07'),
('demo-00276-014', 'DEMO-00276-014', 4, 4, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-09-06 16:20:42'),
('demo-00276-015', 'DEMO-00276-015', 4, 4, 4, 4, 4, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-11-02 10:34:27'),
('demo-00276-016', 'DEMO-00276-016', 4, 3, 4, 3, 5, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-29 11:40:19'),
('demo-00276-017', 'DEMO-00276-017', 4, 3, 3, 4, 5, 'EN_LINEA', '{SIN_RESPUESTA,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-21 14:30:28'),
('demo-00276-018', 'DEMO-00276-018', 5, 5, 4, 3, 5, 'EN_LINEA', '{NINGUNO}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-11-09 12:21:12'),
('demo-00276-019', 'DEMO-00276-019', 4, 5, 3, 4, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-04 11:21:13'),
('demo-00276-020', 'DEMO-00276-020', 5, 5, 4, 3, 4, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-18 09:33:56'),
('demo-00276-021', 'DEMO-00276-021', 3, 3, 4, 4, 3, 'TELEFONICO', '{NINGUNO}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-06-23 12:47:56'),
('demo-00276-022', 'DEMO-00276-022', 4, 3, 4, 3, 5, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-01 14:42:05')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00276'
ON CONFLICT DO NOTHING;

-- HMO-00277 · 25 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00277-001', 'DEMO-00277-001', 5, 4, 4, 3, 5, 'EN_LINEA', '{DIFICIL_ENCONTRAR}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-13 09:05:35'),
('demo-00277-002', 'DEMO-00277-002', 5, 3, 4, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-26 17:02:26'),
('demo-00277-003', 'DEMO-00277-003', 3, 3, 4, 4, 4, 'TELEFONICO', '{COSTOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-09-15 14:12:35'),
('demo-00277-004', 'DEMO-00277-004', 5, 4, 3, 3, 5, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-30 09:30:56'),
('demo-00277-005', 'DEMO-00277-005', 3, 4, 3, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-31 10:11:46'),
('demo-00277-006', 'DEMO-00277-006', 4, 3, 3, 3, 5, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-23 15:42:30'),
('demo-00277-007', 'DEMO-00277-007', 5, 3, 4, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-10-02 17:34:41'),
('demo-00277-008', 'DEMO-00277-008', 4, 3, 3, 4, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-23 13:17:30'),
('demo-00277-009', 'DEMO-00277-009', 3, 4, 5, 4, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-14 11:57:19'),
('demo-00277-010', 'DEMO-00277-010', 4, 5, 4, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-04 16:41:47'),
('demo-00277-011', 'DEMO-00277-011', 3, 3, 4, 3, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-24 10:34:35'),
('demo-00277-012', 'DEMO-00277-012', 3, 3, 4, 2, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-08-31 13:42:25'),
('demo-00277-013', 'DEMO-00277-013', 3, 4, 5, 3, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-16 17:06:51'),
('demo-00277-014', 'DEMO-00277-014', 5, 3, 4, 5, 5, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-10-19 17:07:13'),
('demo-00277-015', 'DEMO-00277-015', 4, 4, 4, 4, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-08-21 10:39:23'),
('demo-00277-016', 'DEMO-00277-016', 3, 4, 3, 4, 4, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-19 10:49:13'),
('demo-00277-017', 'DEMO-00277-017', 4, 3, 4, 4, 4, 'EN_LINEA', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-08-07 12:50:28'),
('demo-00277-018', 'DEMO-00277-018', 4, 3, 4, 4, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-01 17:31:12'),
('demo-00277-019', 'DEMO-00277-019', 4, 5, 3, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-10-13 08:44:35'),
('demo-00277-020', 'DEMO-00277-020', 3, 4, 4, 3, 3, 'TELEFONICO', '{NINGUNO}', true, NULL, 'SIN_COMENTARIO', '2026-08-12 14:49:04'),
('demo-00277-021', 'DEMO-00277-021', 3, 4, 2, 3, 5, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-28 09:26:12'),
('demo-00277-022', 'DEMO-00277-022', 3, 3, 4, 4, 5, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-22 16:48:08'),
('demo-00277-023', 'DEMO-00277-023', 5, 4, 4, 4, 4, 'EN_LINEA', '{REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-08-24 09:25:59'),
('demo-00277-024', 'DEMO-00277-024', 3, 4, 3, 3, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-19 09:56:31'),
('demo-00277-025', 'DEMO-00277-025', 5, 4, 2, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-25 11:51:39')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00277'
ON CONFLICT DO NOTHING;

-- HMO-00280 · 14 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00280-001', 'DEMO-00280-001', 5, 3, 4, 3, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-09-04 15:41:22'),
('demo-00280-002', 'DEMO-00280-002', 3, 4, 4, 4, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-26 13:56:12'),
('demo-00280-003', 'DEMO-00280-003', 4, 3, 5, 5, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-07-10 14:32:20'),
('demo-00280-004', 'DEMO-00280-004', 4, 5, 5, 3, 5, 'PRESENCIAL', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-10-17 17:27:12'),
('demo-00280-005', 'DEMO-00280-005', 5, 3, 4, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-29 08:48:02'),
('demo-00280-006', 'DEMO-00280-006', 5, 4, 3, 5, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-04 17:22:04'),
('demo-00280-007', 'DEMO-00280-007', 4, 5, 4, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-24 17:00:31'),
('demo-00280-008', 'DEMO-00280-008', 5, 5, 4, 5, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-18 16:40:28'),
('demo-00280-009', 'DEMO-00280-009', 4, 4, 3, 3, 5, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-11-07 09:16:55'),
('demo-00280-010', 'DEMO-00280-010', 4, 4, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-05 14:59:57'),
('demo-00280-011', 'DEMO-00280-011', 5, 5, 3, 3, 4, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-08 13:44:23'),
('demo-00280-012', 'DEMO-00280-012', 5, 4, 5, 5, 5, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-09 13:16:11'),
('demo-00280-013', 'DEMO-00280-013', 5, 4, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-02 14:12:54'),
('demo-00280-014', 'DEMO-00280-014', 5, 3, 4, 3, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-09-29 08:53:39')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00280'
ON CONFLICT DO NOTHING;

-- HMO-00283 · 22 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00283-001', 'DEMO-00283-001', 5, 3, 4, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-30 11:59:42'),
('demo-00283-002', 'DEMO-00283-002', 4, 3, 3, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-10 10:32:55'),
('demo-00283-003', 'DEMO-00283-003', 4, 4, 3, 5, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-11-11 11:05:55'),
('demo-00283-004', 'DEMO-00283-004', 4, 4, 3, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-11-06 17:00:21'),
('demo-00283-005', 'DEMO-00283-005', 3, 3, 3, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-12 15:39:28'),
('demo-00283-006', 'DEMO-00283-006', 4, 4, 4, 3, 3, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-06-29 12:21:41'),
('demo-00283-007', 'DEMO-00283-007', 5, 5, 3, 3, 4, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-13 15:20:21'),
('demo-00283-008', 'DEMO-00283-008', 5, 5, 4, 4, 4, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-07-24 15:39:44'),
('demo-00283-009', 'DEMO-00283-009', 5, 4, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-07-05 09:53:39'),
('demo-00283-010', 'DEMO-00283-010', 3, 4, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-31 14:54:56'),
('demo-00283-011', 'DEMO-00283-011', 4, 4, 3, 3, 4, 'PRESENCIAL', '{}', true, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-06-21 10:34:22'),
('demo-00283-012', 'DEMO-00283-012', 3, 3, 3, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-08-02 09:01:51'),
('demo-00283-013', 'DEMO-00283-013', 4, 4, 4, 2, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-17 15:26:34'),
('demo-00283-014', 'DEMO-00283-014', 4, 4, 3, 4, 5, 'TELEFONICO', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-10-25 13:40:18'),
('demo-00283-015', 'DEMO-00283-015', 4, 4, 3, 3, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-03 09:33:29'),
('demo-00283-016', 'DEMO-00283-016', 4, 4, 3, 3, 5, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-16 14:30:40'),
('demo-00283-017', 'DEMO-00283-017', 4, 4, 3, 4, 5, 'EN_LINEA', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-10-21 12:22:28'),
('demo-00283-018', 'DEMO-00283-018', 3, 4, 4, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-30 10:52:03'),
('demo-00283-019', 'DEMO-00283-019', 5, 3, 2, 3, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', true, NULL, 'SIN_COMENTARIO', '2026-09-27 09:50:35'),
('demo-00283-020', 'DEMO-00283-020', 5, 5, 2, 3, 5, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-27 09:02:05'),
('demo-00283-021', 'DEMO-00283-021', 5, 5, 3, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-04 10:56:49'),
('demo-00283-022', 'DEMO-00283-022', 5, 3, 4, 3, 3, 'TELEFONICO', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-07-06 16:41:43')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00283'
ON CONFLICT DO NOTHING;

-- HMO-00286 · 8 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00286-001', 'DEMO-00286-001', 5, 5, 4, 5, 5, 'EN_LINEA', '{NINGUNO}', true, NULL, 'SIN_COMENTARIO', '2026-11-14 14:27:14'),
('demo-00286-002', 'DEMO-00286-002', 5, 3, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-07-31 10:08:00'),
('demo-00286-003', 'DEMO-00286-003', 5, 3, 4, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-08-08 15:46:16'),
('demo-00286-004', 'DEMO-00286-004', 5, 5, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-03 16:41:37'),
('demo-00286-005', 'DEMO-00286-005', 4, 3, 4, 4, 4, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-15 08:04:40'),
('demo-00286-006', 'DEMO-00286-006', 5, 5, 4, 3, 5, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-15 11:58:56'),
('demo-00286-007', 'DEMO-00286-007', 5, 4, 5, 5, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-12-14 09:05:14'),
('demo-00286-008', 'DEMO-00286-008', 4, 3, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-03 08:19:17')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00286'
ON CONFLICT DO NOTHING;

-- HMO-00292 · 22 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00292-001', 'DEMO-00292-001', 5, 5, 5, 4, 5, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-11-05 15:20:17'),
('demo-00292-002', 'DEMO-00292-002', 5, 3, 3, 3, 3, 'TELEFONICO', '{NO_CONTESTARON,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-07-07 15:15:14'),
('demo-00292-003', 'DEMO-00292-003', 4, 5, 4, 3, 5, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-10-15 14:58:49'),
('demo-00292-004', 'DEMO-00292-004', 3, 4, 4, 2, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-28 15:36:59'),
('demo-00292-005', 'DEMO-00292-005', 3, 5, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-12 09:31:03'),
('demo-00292-006', 'DEMO-00292-006', 5, 4, 3, 3, 4, 'TELEFONICO', '{NINGUNO}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-11-18 11:02:35'),
('demo-00292-007', 'DEMO-00292-007', 4, 3, 3, 5, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-08-16 12:43:24'),
('demo-00292-008', 'DEMO-00292-008', 4, 4, 5, 3, 5, 'PRESENCIAL', '{NINGUNO}', true, NULL, 'SIN_COMENTARIO', '2026-10-08 17:10:43'),
('demo-00292-009', 'DEMO-00292-009', 4, 3, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-18 17:37:56'),
('demo-00292-010', 'DEMO-00292-010', 4, 4, 3, 4, 5, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-08 14:13:08'),
('demo-00292-011', 'DEMO-00292-011', 5, 3, 4, 4, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-09 14:26:10'),
('demo-00292-012', 'DEMO-00292-012', 4, 5, 4, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-20 17:35:29'),
('demo-00292-013', 'DEMO-00292-013', 3, 5, 5, 3, 5, 'PRESENCIAL', '{NINGUNO}', true, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-09-25 10:57:06'),
('demo-00292-014', 'DEMO-00292-014', 5, 4, 3, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-21 11:17:31'),
('demo-00292-015', 'DEMO-00292-015', 5, 4, 5, 4, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-09 15:31:23'),
('demo-00292-016', 'DEMO-00292-016', 4, 4, 4, 5, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-24 10:48:38'),
('demo-00292-017', 'DEMO-00292-017', 5, 4, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-09-18 11:14:41'),
('demo-00292-018', 'DEMO-00292-018', 3, 3, 4, 4, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-09-14 08:02:45'),
('demo-00292-019', 'DEMO-00292-019', 5, 3, 5, 4, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-30 15:31:53'),
('demo-00292-020', 'DEMO-00292-020', 4, 4, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-06-28 08:31:06'),
('demo-00292-021', 'DEMO-00292-021', 4, 4, 5, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-10-10 16:21:06'),
('demo-00292-022', 'DEMO-00292-022', 5, 5, 4, 4, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-11 14:29:09')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00292'
ON CONFLICT DO NOTHING;

-- HMO-00300 · 21 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00300-001', 'DEMO-00300-001', 3, 3, 3, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-09-26 12:48:29'),
('demo-00300-002', 'DEMO-00300-002', 4, 4, 3, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-05 11:16:39'),
('demo-00300-003', 'DEMO-00300-003', 5, 4, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-29 12:32:07'),
('demo-00300-004', 'DEMO-00300-004', 3, 2, 2, 3, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-11-30 13:27:01'),
('demo-00300-005', 'DEMO-00300-005', 4, 3, 2, 3, 3, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-31 14:25:15'),
('demo-00300-006', 'DEMO-00300-006', 4, 3, 3, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-10-26 12:26:19'),
('demo-00300-007', 'DEMO-00300-007', 4, 3, 3, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-29 08:58:10'),
('demo-00300-008', 'DEMO-00300-008', 5, 2, 2, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-01 12:44:03'),
('demo-00300-009', 'DEMO-00300-009', 4, 2, 2, 4, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-07-14 10:48:44'),
('demo-00300-010', 'DEMO-00300-010', 4, 2, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-08 17:22:43'),
('demo-00300-011', 'DEMO-00300-011', 4, 2, 3, 3, 3, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-09-13 09:40:18'),
('demo-00300-012', 'DEMO-00300-012', 4, 2, 2, 2, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-28 13:07:37'),
('demo-00300-013', 'DEMO-00300-013', 3, 4, 3, 3, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-10 14:41:28'),
('demo-00300-014', 'DEMO-00300-014', 3, 4, 4, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-09-24 14:38:02'),
('demo-00300-015', 'DEMO-00300-015', 4, 2, 3, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-23 10:07:28'),
('demo-00300-016', 'DEMO-00300-016', 2, 2, 3, 2, 2, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-26 16:20:26'),
('demo-00300-017', 'DEMO-00300-017', 2, 2, 3, 2, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-08-29 09:53:57'),
('demo-00300-018', 'DEMO-00300-018', 4, 2, 2, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-11 12:18:42'),
('demo-00300-019', 'DEMO-00300-019', 3, 2, 4, 2, 2, 'TELEFONICO', '{HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-12-07 16:26:34'),
('demo-00300-020', 'DEMO-00300-020', 4, 3, 4, 3, 3, 'TELEFONICO', '{}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-09-01 16:55:14'),
('demo-00300-021', 'DEMO-00300-021', 2, 4, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-06 16:13:37')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00300'
ON CONFLICT DO NOTHING;

-- HMO-00314 · 14 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00314-001', 'DEMO-00314-001', 4, 2, 2, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-11-07 12:57:58'),
('demo-00314-002', 'DEMO-00314-002', 3, 4, 2, 1, 3, 'EN_LINEA', '{}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-07-10 17:04:58'),
('demo-00314-003', 'DEMO-00314-003', 4, 2, 3, 2, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-08-02 17:30:18'),
('demo-00314-004', 'DEMO-00314-004', 4, 3, 3, 3, 2, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-08-11 17:49:32'),
('demo-00314-005', 'DEMO-00314-005', 3, 3, 2, 1, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-07 14:36:56'),
('demo-00314-006', 'DEMO-00314-006', 2, 3, 2, 2, 2, 'EN_LINEA', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-05 16:54:47'),
('demo-00314-007', 'DEMO-00314-007', 4, 2, 3, 2, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-31 16:02:39'),
('demo-00314-008', 'DEMO-00314-008', 2, 3, 1, 3, 3, 'TELEFONICO', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-21 16:30:04'),
('demo-00314-009', 'DEMO-00314-009', 4, 2, 4, 3, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-02 10:09:38'),
('demo-00314-010', 'DEMO-00314-010', 3, 2, 4, 2, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-14 16:51:54'),
('demo-00314-011', 'DEMO-00314-011', 3, 3, 2, 3, 2, 'TELEFONICO', '{NO_CONTESTARON,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-21 15:07:11'),
('demo-00314-012', 'DEMO-00314-012', 4, 2, 1, 2, 2, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-18 15:54:11'),
('demo-00314-013', 'DEMO-00314-013', 2, 4, 1, 4, 2, 'TELEFONICO', '{NO_CONTESTARON,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-08-20 14:50:55'),
('demo-00314-014', 'DEMO-00314-014', 4, 3, 3, 2, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-15 16:41:53')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00314'
ON CONFLICT DO NOTHING;

-- HMO-00316 · 8 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00316-001', 'DEMO-00316-001', 2, 2, 2, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-03 16:33:16'),
('demo-00316-002', 'DEMO-00316-002', 3, 2, 2, 3, 2, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-18 10:54:06'),
('demo-00316-003', 'DEMO-00316-003', 4, 3, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-29 10:39:40'),
('demo-00316-004', 'DEMO-00316-004', 4, 3, 2, 3, 3, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-14 12:42:49'),
('demo-00316-005', 'DEMO-00316-005', 2, 3, 4, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-10 14:24:25'),
('demo-00316-006', 'DEMO-00316-006', 3, 4, 3, 1, 2, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-10-07 11:30:06'),
('demo-00316-007', 'DEMO-00316-007', 2, 3, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-24 16:58:47'),
('demo-00316-008', 'DEMO-00316-008', 3, 4, 4, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-24 09:44:43')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00316'
ON CONFLICT DO NOTHING;

-- HMO-00318 · 14 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00318-001', 'DEMO-00318-001', 3, 5, 4, 3, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-27 14:25:55'),
('demo-00318-002', 'DEMO-00318-002', 4, 3, 3, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-25 17:42:52'),
('demo-00318-003', 'DEMO-00318-003', 4, 3, 3, 3, 4, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-09-03 12:44:48'),
('demo-00318-004', 'DEMO-00318-004', 5, 3, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-09-04 08:43:02'),
('demo-00318-005', 'DEMO-00318-005', 4, 2, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-10-16 15:47:41'),
('demo-00318-006', 'DEMO-00318-006', 4, 5, 3, 2, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-09 12:48:43'),
('demo-00318-007', 'DEMO-00318-007', 5, 3, 4, 4, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,SIN_RESPUESTA}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-27 15:28:33'),
('demo-00318-008', 'DEMO-00318-008', 5, 4, 3, 3, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-08 16:44:48'),
('demo-00318-009', 'DEMO-00318-009', 5, 4, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-01 14:46:56'),
('demo-00318-010', 'DEMO-00318-010', 3, 4, 3, 3, 5, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-08 13:02:12'),
('demo-00318-011', 'DEMO-00318-011', 4, 4, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-08 12:04:27'),
('demo-00318-012', 'DEMO-00318-012', 4, 4, 3, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-30 17:23:07'),
('demo-00318-013', 'DEMO-00318-013', 5, 4, 2, 3, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-07-08 08:47:18'),
('demo-00318-014', 'DEMO-00318-014', 4, 4, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-03 13:06:50')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00318'
ON CONFLICT DO NOTHING;

-- HMO-00327 · 24 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00327-001', 'DEMO-00327-001', 4, 4, 4, 3, 5, 'PRESENCIAL', '{}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-10-09 15:29:58'),
('demo-00327-002', 'DEMO-00327-002', 5, 4, 3, 2, 3, 'TELEFONICO', '{NO_CONTESTARON,HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-06-19 12:09:13'),
('demo-00327-003', 'DEMO-00327-003', 5, 2, 3, 3, 4, 'EN_LINEA', '{COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-12 12:05:08'),
('demo-00327-004', 'DEMO-00327-004', 4, 3, 4, 4, 3, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-05 11:38:57'),
('demo-00327-005', 'DEMO-00327-005', 4, 3, 3, 4, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-11 17:24:55'),
('demo-00327-006', 'DEMO-00327-006', 5, 4, 2, 3, 5, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-09-01 14:54:08'),
('demo-00327-007', 'DEMO-00327-007', 4, 4, 3, 3, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-20 11:52:07'),
('demo-00327-008', 'DEMO-00327-008', 5, 4, 4, 3, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-31 12:54:20'),
('demo-00327-009', 'DEMO-00327-009', 4, 4, 4, 3, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-16 15:13:16'),
('demo-00327-010', 'DEMO-00327-010', 5, 2, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-08-31 13:06:45'),
('demo-00327-011', 'DEMO-00327-011', 5, 4, 3, 3, 3, 'EN_LINEA', '{PLATAFORMA_FALLA}', false, NULL, 'SIN_COMENTARIO', '2026-08-26 14:35:00'),
('demo-00327-012', 'DEMO-00327-012', 3, 4, 3, 4, 5, 'EN_LINEA', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-07 13:18:53'),
('demo-00327-013', 'DEMO-00327-013', 3, 4, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-11 09:15:39'),
('demo-00327-014', 'DEMO-00327-014', 4, 3, 4, 3, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-17 09:52:28'),
('demo-00327-015', 'DEMO-00327-015', 4, 4, 2, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-09-15 17:43:04'),
('demo-00327-016', 'DEMO-00327-016', 4, 3, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-07-18 11:40:52'),
('demo-00327-017', 'DEMO-00327-017', 4, 4, 3, 4, 2, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-07-29 13:18:12'),
('demo-00327-018', 'DEMO-00327-018', 3, 5, 4, 4, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-08-25 11:25:05'),
('demo-00327-019', 'DEMO-00327-019', 3, 3, 4, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-22 13:26:15'),
('demo-00327-020', 'DEMO-00327-020', 3, 4, 4, 2, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-11-20 11:38:49'),
('demo-00327-021', 'DEMO-00327-021', 4, 2, 3, 4, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR,SIN_RESPUESTA}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-08-18 16:42:24'),
('demo-00327-022', 'DEMO-00327-022', 4, 4, 4, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-12 16:05:03'),
('demo-00327-023', 'DEMO-00327-023', 4, 5, 4, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-27 11:46:40'),
('demo-00327-024', 'DEMO-00327-024', 5, 3, 3, 3, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-13 09:20:03')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00327'
ON CONFLICT DO NOTHING;

-- HMO-00329 · 2 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00329-001', 'DEMO-00329-001', 3, 2, 3, 4, 4, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-04 14:43:44'),
('demo-00329-002', 'DEMO-00329-002', 4, 2, 3, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-04 15:29:18')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00329'
ON CONFLICT DO NOTHING;

-- HMO-00330 · 22 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00330-001', 'DEMO-00330-001', 4, 3, 3, 3, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-26 13:04:25'),
('demo-00330-002', 'DEMO-00330-002', 5, 3, 2, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-02 11:08:10'),
('demo-00330-003', 'DEMO-00330-003', 4, 2, 4, 3, 3, 'TELEFONICO', '{NO_CONTESTARON}', false, NULL, 'SIN_COMENTARIO', '2026-10-24 11:57:08'),
('demo-00330-004', 'DEMO-00330-004', 4, 3, 2, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-11 10:08:06'),
('demo-00330-005', 'DEMO-00330-005', 3, 4, 2, 2, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-15 14:37:02'),
('demo-00330-006', 'DEMO-00330-006', 4, 3, 4, 2, 2, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-11-07 17:21:47'),
('demo-00330-007', 'DEMO-00330-007', 5, 4, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-20 10:44:55'),
('demo-00330-008', 'DEMO-00330-008', 5, 4, 3, 2, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-11 10:19:52'),
('demo-00330-009', 'DEMO-00330-009', 3, 4, 4, 3, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-08-23 13:29:24'),
('demo-00330-010', 'DEMO-00330-010', 3, 4, 3, 2, 2, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-19 11:34:05'),
('demo-00330-011', 'DEMO-00330-011', 3, 4, 3, 4, 4, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-23 15:44:06'),
('demo-00330-012', 'DEMO-00330-012', 4, 3, 4, 4, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-20 17:14:20'),
('demo-00330-013', 'DEMO-00330-013', 3, 4, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-15 17:46:18'),
('demo-00330-014', 'DEMO-00330-014', 4, 2, 2, 3, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-08-18 12:57:44'),
('demo-00330-015', 'DEMO-00330-015', 3, 2, 3, 3, 2, 'EN_LINEA', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-07-08 15:02:02'),
('demo-00330-016', 'DEMO-00330-016', 4, 3, 2, 3, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-15 09:29:07'),
('demo-00330-017', 'DEMO-00330-017', 5, 4, 3, 2, 3, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-31 13:08:28'),
('demo-00330-018', 'DEMO-00330-018', 4, 4, 4, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-11-14 16:27:25'),
('demo-00330-019', 'DEMO-00330-019', 3, 2, 4, 2, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-07-20 10:05:19'),
('demo-00330-020', 'DEMO-00330-020', 4, 4, 4, 4, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-11-22 09:32:39'),
('demo-00330-021', 'DEMO-00330-021', 3, 3, 4, 2, 5, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-15 14:12:22'),
('demo-00330-022', 'DEMO-00330-022', 5, 3, 2, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-08-25 12:59:46')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00330'
ON CONFLICT DO NOTHING;

-- HMO-00338 · 12 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00338-001', 'DEMO-00338-001', 2, 3, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-05 12:13:19'),
('demo-00338-002', 'DEMO-00338-002', 3, 2, 2, 3, 4, 'EN_LINEA', '{}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-12-07 13:46:28'),
('demo-00338-003', 'DEMO-00338-003', 4, 4, 2, 3, 2, 'TELEFONICO', '{NO_CONTESTARON,HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-08-06 14:16:11'),
('demo-00338-004', 'DEMO-00338-004', 5, 3, 2, 2, 3, 'TELEFONICO', '{NO_CONTESTARON}', false, NULL, 'SIN_COMENTARIO', '2026-09-21 15:16:19'),
('demo-00338-005', 'DEMO-00338-005', 4, 3, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-09-14 12:26:16'),
('demo-00338-006', 'DEMO-00338-006', 4, 3, 3, 2, 2, 'TELEFONICO', '{}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-08-12 15:57:53'),
('demo-00338-007', 'DEMO-00338-007', 4, 3, 3, 4, 2, 'TELEFONICO', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-28 09:18:37'),
('demo-00338-008', 'DEMO-00338-008', 4, 4, 2, 2, 4, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-10-15 14:50:09'),
('demo-00338-009', 'DEMO-00338-009', 3, 2, 3, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-23 08:25:19'),
('demo-00338-010', 'DEMO-00338-010', 4, 2, 3, 2, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-08-06 08:10:08'),
('demo-00338-011', 'DEMO-00338-011', 3, 2, 2, 3, 2, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-09 11:19:02'),
('demo-00338-012', 'DEMO-00338-012', 3, 2, 3, 2, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-10-11 10:39:16')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00338'
ON CONFLICT DO NOTHING;

-- HMO-00339 · 4 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00339-001', 'DEMO-00339-001', 3, 4, 3, 4, 5, 'PRESENCIAL', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-10-12 15:59:38'),
('demo-00339-002', 'DEMO-00339-002', 3, 4, 4, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-10-18 17:07:23'),
('demo-00339-003', 'DEMO-00339-003', 3, 2, 4, 2, 3, 'EN_LINEA', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-28 16:53:39'),
('demo-00339-004', 'DEMO-00339-004', 4, 3, 4, 3, 3, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-07-16 11:45:59')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00339'
ON CONFLICT DO NOTHING;

-- HMO-00349 · 20 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00349-001', 'DEMO-00349-001', 3, 3, 2, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-14 10:13:46'),
('demo-00349-002', 'DEMO-00349-002', 3, 3, 3, 4, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-22 17:18:10'),
('demo-00349-003', 'DEMO-00349-003', 4, 4, 2, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-18 13:53:52'),
('demo-00349-004', 'DEMO-00349-004', 4, 3, 4, 3, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-07 09:34:28'),
('demo-00349-005', 'DEMO-00349-005', 3, 3, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-11-03 15:49:36'),
('demo-00349-006', 'DEMO-00349-006', 5, 2, 4, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-11-17 15:18:08'),
('demo-00349-007', 'DEMO-00349-007', 3, 2, 3, 3, 2, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-27 16:33:26'),
('demo-00349-008', 'DEMO-00349-008', 2, 3, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-14 09:09:50'),
('demo-00349-009', 'DEMO-00349-009', 4, 2, 2, 3, 3, 'TELEFONICO', '{NO_CONTESTARON,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-09-16 11:27:12'),
('demo-00349-010', 'DEMO-00349-010', 4, 3, 2, 4, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-07 11:48:16'),
('demo-00349-011', 'DEMO-00349-011', 3, 3, 3, 4, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-09-09 09:00:11'),
('demo-00349-012', 'DEMO-00349-012', 4, 3, 2, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-07-30 12:43:21'),
('demo-00349-013', 'DEMO-00349-013', 4, 4, 3, 4, 4, 'TELEFONICO', '{NO_CONTESTARON,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-21 10:14:13'),
('demo-00349-014', 'DEMO-00349-014', 5, 4, 2, 2, 3, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-11 16:18:03'),
('demo-00349-015', 'DEMO-00349-015', 3, 3, 2, 4, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-04 15:09:37'),
('demo-00349-016', 'DEMO-00349-016', 3, 3, 2, 4, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-12-10 16:14:39'),
('demo-00349-017', 'DEMO-00349-017', 4, 3, 2, 4, 2, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-21 16:56:55'),
('demo-00349-018', 'DEMO-00349-018', 4, 2, 2, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-16 16:37:53'),
('demo-00349-019', 'DEMO-00349-019', 3, 2, 3, 2, 3, 'EN_LINEA', '{COSTOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-08-17 09:05:24'),
('demo-00349-020', 'DEMO-00349-020', 4, 2, 2, 4, 4, 'EN_LINEA', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-11-24 17:07:29')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00349'
ON CONFLICT DO NOTHING;

-- HMO-00351 · 11 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00351-001', 'DEMO-00351-001', 4, 4, 4, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-09 09:17:01'),
('demo-00351-002', 'DEMO-00351-002', 5, 5, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-10-25 09:06:02'),
('demo-00351-003', 'DEMO-00351-003', 4, 4, 3, 3, 4, 'EN_LINEA', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-08-16 09:14:42'),
('demo-00351-004', 'DEMO-00351-004', 4, 4, 4, 3, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-06-19 16:11:29'),
('demo-00351-005', 'DEMO-00351-005', 4, 4, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-27 08:41:35'),
('demo-00351-006', 'DEMO-00351-006', 4, 2, 2, 2, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-07-13 11:17:21'),
('demo-00351-007', 'DEMO-00351-007', 4, 4, 4, 4, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-18 10:31:13'),
('demo-00351-008', 'DEMO-00351-008', 4, 4, 3, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-11-13 15:18:10'),
('demo-00351-009', 'DEMO-00351-009', 3, 4, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-18 16:10:40'),
('demo-00351-010', 'DEMO-00351-010', 3, 2, 4, 2, 2, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-12 15:48:09'),
('demo-00351-011', 'DEMO-00351-011', 5, 4, 3, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-16 13:32:32')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00351'
ON CONFLICT DO NOTHING;

-- HMO-00352 · 10 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00352-001', 'DEMO-00352-001', 5, 4, 3, 2, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-31 15:44:09'),
('demo-00352-002', 'DEMO-00352-002', 5, 4, 3, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-28 14:03:10'),
('demo-00352-003', 'DEMO-00352-003', 5, 4, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-05 16:02:05'),
('demo-00352-004', 'DEMO-00352-004', 4, 5, 3, 4, 5, 'TELEFONICO', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-10-22 11:18:38'),
('demo-00352-005', 'DEMO-00352-005', 4, 4, 3, 4, 5, 'TELEFONICO', '{HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-11-18 10:12:02'),
('demo-00352-006', 'DEMO-00352-006', 4, 3, 3, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-10 13:28:01'),
('demo-00352-007', 'DEMO-00352-007', 4, 5, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-14 16:56:50'),
('demo-00352-008', 'DEMO-00352-008', 4, 3, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-06-27 08:28:44'),
('demo-00352-009', 'DEMO-00352-009', 3, 4, 4, 4, 3, 'TELEFONICO', '{}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-06-24 16:02:21'),
('demo-00352-010', 'DEMO-00352-010', 3, 5, 5, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-07-29 15:44:51')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00352'
ON CONFLICT DO NOTHING;

-- HMO-00357 · 13 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00357-001', 'DEMO-00357-001', 4, 2, 3, 2, 4, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-12-07 08:12:46'),
('demo-00357-002', 'DEMO-00357-002', 5, 4, 4, 2, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-18 09:30:59'),
('demo-00357-003', 'DEMO-00357-003', 3, 2, 3, 4, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-03 16:12:13'),
('demo-00357-004', 'DEMO-00357-004', 5, 3, 4, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-03 15:05:36'),
('demo-00357-005', 'DEMO-00357-005', 3, 4, 2, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-08-17 12:23:47'),
('demo-00357-006', 'DEMO-00357-006', 4, 4, 2, 3, 3, 'TELEFONICO', '{SIN_RESPUESTA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-19 16:02:50'),
('demo-00357-007', 'DEMO-00357-007', 3, 4, 3, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-11-12 09:59:34'),
('demo-00357-008', 'DEMO-00357-008', 4, 2, 4, 3, 3, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-23 10:47:07'),
('demo-00357-009', 'DEMO-00357-009', 3, 2, 3, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-20 09:14:46'),
('demo-00357-010', 'DEMO-00357-010', 4, 4, 3, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-17 14:17:24'),
('demo-00357-011', 'DEMO-00357-011', 3, 4, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-10-05 14:30:16'),
('demo-00357-012', 'DEMO-00357-012', 3, 3, 3, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-07-23 13:39:52'),
('demo-00357-013', 'DEMO-00357-013', 4, 3, 2, 4, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-25 12:09:49')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00357'
ON CONFLICT DO NOTHING;

-- HMO-00358 · 17 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00358-001', 'DEMO-00358-001', 4, 3, 4, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-17 15:58:37'),
('demo-00358-002', 'DEMO-00358-002', 3, 3, 3, 2, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-09 15:24:26'),
('demo-00358-003', 'DEMO-00358-003', 3, 4, 4, 3, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-28 13:37:11'),
('demo-00358-004', 'DEMO-00358-004', 4, 4, 3, 3, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-13 12:54:27'),
('demo-00358-005', 'DEMO-00358-005', 2, 3, 3, 4, 2, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-29 09:48:24'),
('demo-00358-006', 'DEMO-00358-006', 3, 3, 2, 2, 2, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-07-19 11:24:40'),
('demo-00358-007', 'DEMO-00358-007', 4, 4, 4, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-15 11:21:10'),
('demo-00358-008', 'DEMO-00358-008', 4, 4, 4, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-12-10 16:07:32'),
('demo-00358-009', 'DEMO-00358-009', 4, 4, 2, 2, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-09-19 16:16:36'),
('demo-00358-010', 'DEMO-00358-010', 4, 3, 4, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-10 17:25:54'),
('demo-00358-011', 'DEMO-00358-011', 4, 3, 4, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-18 08:30:03'),
('demo-00358-012', 'DEMO-00358-012', 3, 3, 3, 4, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-19 14:32:25'),
('demo-00358-013', 'DEMO-00358-013', 4, 3, 2, 3, 2, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-20 17:22:19'),
('demo-00358-014', 'DEMO-00358-014', 3, 3, 3, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-08-28 08:50:10'),
('demo-00358-015', 'DEMO-00358-015', 3, 3, 4, 3, 3, 'EN_LINEA', '{COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-07-01 09:01:51'),
('demo-00358-016', 'DEMO-00358-016', 4, 4, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-21 16:02:59'),
('demo-00358-017', 'DEMO-00358-017', 3, 4, 2, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-01 08:55:02')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00358'
ON CONFLICT DO NOTHING;

-- HMO-00359 · 12 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00359-001', 'DEMO-00359-001', 5, 3, 4, 4, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-11-24 10:42:56'),
('demo-00359-002', 'DEMO-00359-002', 5, 4, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-18 13:49:32'),
('demo-00359-003', 'DEMO-00359-003', 4, 4, 3, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-07-31 14:18:46'),
('demo-00359-004', 'DEMO-00359-004', 5, 3, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-13 15:53:24'),
('demo-00359-005', 'DEMO-00359-005', 5, 4, 4, 3, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-04 13:38:06'),
('demo-00359-006', 'DEMO-00359-006', 4, 3, 4, 3, 5, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-26 15:11:58'),
('demo-00359-007', 'DEMO-00359-007', 3, 4, 3, 4, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-13 13:23:40'),
('demo-00359-008', 'DEMO-00359-008', 4, 3, 3, 2, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-13 14:34:30'),
('demo-00359-009', 'DEMO-00359-009', 5, 4, 3, 4, 5, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-15 13:33:51'),
('demo-00359-010', 'DEMO-00359-010', 3, 3, 3, 4, 4, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-10-26 14:13:06'),
('demo-00359-011', 'DEMO-00359-011', 4, 4, 4, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-08-25 12:46:59'),
('demo-00359-012', 'DEMO-00359-012', 4, 4, 3, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-21 13:42:28')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00359'
ON CONFLICT DO NOTHING;

-- HMO-00361 · 23 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00361-001', 'DEMO-00361-001', 5, 3, 3, 3, 3, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-10-31 13:59:29'),
('demo-00361-002', 'DEMO-00361-002', 5, 3, 4, 2, 4, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-10-18 15:54:50'),
('demo-00361-003', 'DEMO-00361-003', 5, 4, 3, 4, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-29 13:59:08'),
('demo-00361-004', 'DEMO-00361-004', 5, 5, 4, 4, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-05 11:45:56'),
('demo-00361-005', 'DEMO-00361-005', 3, 4, 2, 4, 4, 'PRESENCIAL', '{NINGUNO}', true, NULL, 'SIN_COMENTARIO', '2026-09-09 10:52:59'),
('demo-00361-006', 'DEMO-00361-006', 4, 3, 3, 2, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-03 09:25:00'),
('demo-00361-007', 'DEMO-00361-007', 3, 3, 4, 3, 3, 'TELEFONICO', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-17 10:43:29'),
('demo-00361-008', 'DEMO-00361-008', 5, 4, 3, 3, 5, 'TELEFONICO', '{NO_CONTESTARON,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-18 17:44:09'),
('demo-00361-009', 'DEMO-00361-009', 4, 5, 3, 4, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-30 14:32:58'),
('demo-00361-010', 'DEMO-00361-010', 3, 4, 4, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-11-08 12:59:56'),
('demo-00361-011', 'DEMO-00361-011', 4, 3, 3, 4, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-08-16 16:13:39'),
('demo-00361-012', 'DEMO-00361-012', 4, 3, 4, 4, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-01 13:13:19'),
('demo-00361-013', 'DEMO-00361-013', 4, 3, 3, 2, 4, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-30 16:23:22'),
('demo-00361-014', 'DEMO-00361-014', 3, 3, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-03 17:25:17'),
('demo-00361-015', 'DEMO-00361-015', 5, 3, 4, 4, 3, 'PRESENCIAL', '{}', true, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-08-05 08:07:45'),
('demo-00361-016', 'DEMO-00361-016', 4, 3, 3, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-14 12:47:08'),
('demo-00361-017', 'DEMO-00361-017', 4, 3, 3, 3, 5, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-01 09:50:08'),
('demo-00361-018', 'DEMO-00361-018', 5, 4, 3, 4, 5, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-12-12 10:18:42'),
('demo-00361-019', 'DEMO-00361-019', 4, 5, 3, 3, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-23 16:37:25'),
('demo-00361-020', 'DEMO-00361-020', 5, 3, 4, 4, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-11-19 11:34:35'),
('demo-00361-021', 'DEMO-00361-021', 4, 4, 3, 2, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-07 13:09:00'),
('demo-00361-022', 'DEMO-00361-022', 4, 3, 3, 3, 4, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-30 15:46:07'),
('demo-00361-023', 'DEMO-00361-023', 5, 3, 4, 4, 4, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-10 13:20:49')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00361'
ON CONFLICT DO NOTHING;

-- HMO-00364 · 13 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00364-001', 'DEMO-00364-001', 4, 3, 3, 3, 2, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-09-04 14:16:41'),
('demo-00364-002', 'DEMO-00364-002', 4, 2, 2, 2, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-18 14:47:56'),
('demo-00364-003', 'DEMO-00364-003', 3, 2, 3, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-12-08 10:15:49'),
('demo-00364-004', 'DEMO-00364-004', 3, 3, 3, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-09 11:49:51'),
('demo-00364-005', 'DEMO-00364-005', 3, 3, 2, 2, 2, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-28 11:37:22'),
('demo-00364-006', 'DEMO-00364-006', 3, 2, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-11-30 09:00:29'),
('demo-00364-007', 'DEMO-00364-007', 3, 3, 3, 2, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-07-08 12:39:29'),
('demo-00364-008', 'DEMO-00364-008', 4, 3, 3, 2, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-07-23 17:48:01'),
('demo-00364-009', 'DEMO-00364-009', 3, 2, 3, 3, 2, 'PRESENCIAL', '{FILAS_LARGAS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-17 13:49:20'),
('demo-00364-010', 'DEMO-00364-010', 3, 3, 4, 2, 4, 'TELEFONICO', '{NO_CONTESTARON,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-19 14:18:11'),
('demo-00364-011', 'DEMO-00364-011', 2, 2, 3, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-14 12:57:15'),
('demo-00364-012', 'DEMO-00364-012', 4, 2, 2, 3, 4, 'EN_LINEA', '{NINGUNO}', true, NULL, 'SIN_COMENTARIO', '2026-08-15 11:22:44'),
('demo-00364-013', 'DEMO-00364-013', 4, 3, 1, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-07-19 13:11:12')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00364'
ON CONFLICT DO NOTHING;

-- HMO-00366 · 10 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00366-001', 'DEMO-00366-001', 3, 2, 2, 2, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-09 09:48:47'),
('demo-00366-002', 'DEMO-00366-002', 3, 2, 3, 4, 2, 'EN_LINEA', '{DIFICIL_ENCONTRAR,SIN_RESPUESTA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-04 10:17:01'),
('demo-00366-003', 'DEMO-00366-003', 3, 4, 3, 4, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-22 14:42:45'),
('demo-00366-004', 'DEMO-00366-004', 3, 3, 3, 2, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-28 09:01:10'),
('demo-00366-005', 'DEMO-00366-005', 2, 2, 3, 3, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-28 11:15:22'),
('demo-00366-006', 'DEMO-00366-006', 2, 3, 2, 3, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-19 10:22:31'),
('demo-00366-007', 'DEMO-00366-007', 3, 4, 3, 3, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-22 15:46:42'),
('demo-00366-008', 'DEMO-00366-008', 4, 2, 4, 3, 2, 'PRESENCIAL', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-07-08 10:54:38'),
('demo-00366-009', 'DEMO-00366-009', 3, 4, 3, 3, 3, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-09 15:01:42'),
('demo-00366-010', 'DEMO-00366-010', 4, 4, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-21 17:02:36')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00366'
ON CONFLICT DO NOTHING;

-- HMO-00380 · 7 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00380-001', 'DEMO-00380-001', 2, 3, 4, 3, 2, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-07-02 09:31:29'),
('demo-00380-002', 'DEMO-00380-002', 4, 2, 4, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-16 17:41:17'),
('demo-00380-003', 'DEMO-00380-003', 4, 3, 3, 2, 4, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-12 08:22:53'),
('demo-00380-004', 'DEMO-00380-004', 4, 4, 2, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-12-11 10:45:20'),
('demo-00380-005', 'DEMO-00380-005', 4, 4, 4, 2, 3, 'EN_LINEA', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-26 13:05:06'),
('demo-00380-006', 'DEMO-00380-006', 3, 2, 3, 4, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-21 10:23:36'),
('demo-00380-007', 'DEMO-00380-007', 4, 4, 4, 3, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR,SIN_RESPUESTA}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-07-01 14:19:37')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00380'
ON CONFLICT DO NOTHING;

-- HMO-00381 · 4 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00381-001', 'DEMO-00381-001', 3, 2, 2, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-30 10:43:42'),
('demo-00381-002', 'DEMO-00381-002', 3, 2, 1, 3, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', true, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-06-28 09:31:56'),
('demo-00381-003', 'DEMO-00381-003', 4, 2, 3, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-04 12:25:22'),
('demo-00381-004', 'DEMO-00381-004', 3, 2, 3, 2, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-27 14:37:20')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00381'
ON CONFLICT DO NOTHING;

-- HMO-00382 · 19 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00382-001', 'DEMO-00382-001', 5, 4, 2, 4, 3, 'EN_LINEA', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-05 12:37:59'),
('demo-00382-002', 'DEMO-00382-002', 4, 4, 2, 3, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-06-27 10:14:19'),
('demo-00382-003', 'DEMO-00382-003', 3, 3, 3, 3, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-25 16:32:23'),
('demo-00382-004', 'DEMO-00382-004', 4, 4, 3, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-18 09:14:47'),
('demo-00382-005', 'DEMO-00382-005', 4, 3, 3, 2, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-13 13:54:18'),
('demo-00382-006', 'DEMO-00382-006', 3, 4, 2, 2, 2, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-04 12:54:28'),
('demo-00382-007', 'DEMO-00382-007', 5, 3, 3, 4, 3, 'EN_LINEA', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-11-09 08:02:10'),
('demo-00382-008', 'DEMO-00382-008', 4, 3, 2, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-11 11:50:28'),
('demo-00382-009', 'DEMO-00382-009', 5, 2, 3, 3, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-08-29 17:59:48'),
('demo-00382-010', 'DEMO-00382-010', 4, 3, 2, 3, 2, 'TELEFONICO', '{SIN_RESPUESTA,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-30 08:18:46'),
('demo-00382-011', 'DEMO-00382-011', 5, 3, 2, 2, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-08-06 15:22:54'),
('demo-00382-012', 'DEMO-00382-012', 3, 3, 3, 3, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-18 11:21:49'),
('demo-00382-013', 'DEMO-00382-013', 3, 4, 4, 4, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-13 09:01:13'),
('demo-00382-014', 'DEMO-00382-014', 3, 3, 3, 2, 2, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-09-06 09:56:22'),
('demo-00382-015', 'DEMO-00382-015', 3, 4, 2, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-03 14:57:23'),
('demo-00382-016', 'DEMO-00382-016', 3, 4, 2, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-12-12 17:10:28'),
('demo-00382-017', 'DEMO-00382-017', 4, 4, 4, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-30 14:04:17'),
('demo-00382-018', 'DEMO-00382-018', 3, 2, 4, 3, 3, 'EN_LINEA', '{}', true, NULL, 'SIN_COMENTARIO', '2026-12-05 09:57:09'),
('demo-00382-019', 'DEMO-00382-019', 4, 2, 2, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-24 10:57:30')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00382'
ON CONFLICT DO NOTHING;

-- HMO-00399 · 13 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00399-001', 'DEMO-00399-001', 5, 4, 4, 5, 5, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-02 11:43:31'),
('demo-00399-002', 'DEMO-00399-002', 4, 5, 5, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-16 11:29:54'),
('demo-00399-003', 'DEMO-00399-003', 3, 3, 3, 4, 4, 'TELEFONICO', '{}', true, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-06-21 11:59:50'),
('demo-00399-004', 'DEMO-00399-004', 5, 5, 4, 2, 5, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-04 09:51:30'),
('demo-00399-005', 'DEMO-00399-005', 5, 5, 3, 4, 5, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-30 09:25:47'),
('demo-00399-006', 'DEMO-00399-006', 4, 3, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-30 14:58:50'),
('demo-00399-007', 'DEMO-00399-007', 4, 4, 5, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-03 11:06:01'),
('demo-00399-008', 'DEMO-00399-008', 5, 4, 4, 2, 5, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-28 15:43:05'),
('demo-00399-009', 'DEMO-00399-009', 4, 5, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-24 16:48:45'),
('demo-00399-010', 'DEMO-00399-010', 5, 3, 5, 3, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-29 17:10:16'),
('demo-00399-011', 'DEMO-00399-011', 4, 4, 4, 4, 5, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-10 15:31:03'),
('demo-00399-012', 'DEMO-00399-012', 4, 3, 3, 3, 5, 'EN_LINEA', '{SIN_RESPUESTA,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-10-06 08:36:52'),
('demo-00399-013', 'DEMO-00399-013', 3, 4, 4, 3, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-20 16:30:06')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00399'
ON CONFLICT DO NOTHING;

-- HMO-00400 · 22 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00400-001', 'DEMO-00400-001', 5, 3, 4, 2, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-07-15 12:26:27'),
('demo-00400-002', 'DEMO-00400-002', 5, 3, 4, 4, 3, 'EN_LINEA', '{PLATAFORMA_FALLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-19 12:03:50'),
('demo-00400-003', 'DEMO-00400-003', 5, 3, 3, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-07-17 10:41:29'),
('demo-00400-004', 'DEMO-00400-004', 4, 5, 5, 3, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-09-08 08:31:23'),
('demo-00400-005', 'DEMO-00400-005', 5, 4, 4, 4, 5, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-26 12:12:33'),
('demo-00400-006', 'DEMO-00400-006', 4, 5, 3, 3, 5, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-10-25 12:18:33'),
('demo-00400-007', 'DEMO-00400-007', 5, 5, 5, 3, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-19 12:59:27'),
('demo-00400-008', 'DEMO-00400-008', 4, 4, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-05 11:51:20'),
('demo-00400-009', 'DEMO-00400-009', 4, 4, 4, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-11 17:43:07'),
('demo-00400-010', 'DEMO-00400-010', 4, 3, 4, 4, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-06-29 09:15:37'),
('demo-00400-011', 'DEMO-00400-011', 4, 3, 4, 3, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-05 12:27:06'),
('demo-00400-012', 'DEMO-00400-012', 5, 5, 3, 4, 5, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-06 09:00:45'),
('demo-00400-013', 'DEMO-00400-013', 3, 3, 4, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-07-22 08:06:19'),
('demo-00400-014', 'DEMO-00400-014', 4, 4, 5, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-04 15:54:31'),
('demo-00400-015', 'DEMO-00400-015', 4, 4, 3, 4, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-09-27 09:38:45'),
('demo-00400-016', 'DEMO-00400-016', 5, 3, 3, 3, 4, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-08-18 08:15:06'),
('demo-00400-017', 'DEMO-00400-017', 4, 4, 5, 4, 5, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-14 15:23:25'),
('demo-00400-018', 'DEMO-00400-018', 4, 3, 3, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-07-16 11:24:08'),
('demo-00400-019', 'DEMO-00400-019', 4, 4, 5, 3, 5, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-25 11:23:06'),
('demo-00400-020', 'DEMO-00400-020', 4, 4, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-05 17:08:19'),
('demo-00400-021', 'DEMO-00400-021', 5, 4, 3, 4, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-13 11:40:11'),
('demo-00400-022', 'DEMO-00400-022', 5, 3, 3, 4, 5, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-20 15:35:16')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00400'
ON CONFLICT DO NOTHING;

-- HMO-00402 · 17 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00402-001', 'DEMO-00402-001', 5, 4, 3, 5, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-04 12:49:24'),
('demo-00402-002', 'DEMO-00402-002', 3, 3, 4, 5, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-25 11:57:17'),
('demo-00402-003', 'DEMO-00402-003', 5, 4, 3, 4, 3, 'EN_LINEA', '{SIN_RESPUESTA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-10-13 08:10:36'),
('demo-00402-004', 'DEMO-00402-004', 3, 5, 3, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-25 10:59:14'),
('demo-00402-005', 'DEMO-00402-005', 4, 3, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-11-25 16:20:17'),
('demo-00402-006', 'DEMO-00402-006', 3, 4, 4, 5, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-27 10:55:28'),
('demo-00402-007', 'DEMO-00402-007', 5, 5, 4, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-11-01 09:17:55'),
('demo-00402-008', 'DEMO-00402-008', 5, 2, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-06-25 08:36:53'),
('demo-00402-009', 'DEMO-00402-009', 5, 4, 4, 5, 5, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-15 17:05:19'),
('demo-00402-010', 'DEMO-00402-010', 5, 4, 4, 3, 4, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-09-30 14:36:49'),
('demo-00402-011', 'DEMO-00402-011', 5, 5, 3, 5, 5, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-09-02 12:46:32'),
('demo-00402-012', 'DEMO-00402-012', 4, 5, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-12 10:08:05'),
('demo-00402-013', 'DEMO-00402-013', 5, 5, 5, 5, 5, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-11-11 14:00:21'),
('demo-00402-014', 'DEMO-00402-014', 5, 4, 3, 3, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-26 12:56:31'),
('demo-00402-015', 'DEMO-00402-015', 4, 3, 3, 4, 4, 'EN_LINEA', '{}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-09-13 11:48:18'),
('demo-00402-016', 'DEMO-00402-016', 5, 3, 3, 5, 4, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-17 15:48:07'),
('demo-00402-017', 'DEMO-00402-017', 4, 3, 4, 4, 3, 'EN_LINEA', '{}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-08-20 14:24:43')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00402'
ON CONFLICT DO NOTHING;

-- HMO-00403 · 26 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00403-001', 'DEMO-00403-001', 4, 5, 3, 5, 5, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-23 17:23:10'),
('demo-00403-002', 'DEMO-00403-002', 4, 3, 3, 4, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-09-25 11:52:47'),
('demo-00403-003', 'DEMO-00403-003', 5, 4, 5, 3, 5, 'PRESENCIAL', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-09-23 16:54:12'),
('demo-00403-004', 'DEMO-00403-004', 5, 3, 4, 3, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-24 13:27:23'),
('demo-00403-005', 'DEMO-00403-005', 3, 5, 4, 2, 5, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-23 15:25:45'),
('demo-00403-006', 'DEMO-00403-006', 4, 4, 3, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-11-05 14:13:13'),
('demo-00403-007', 'DEMO-00403-007', 5, 3, 5, 4, 5, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-24 14:13:43'),
('demo-00403-008', 'DEMO-00403-008', 4, 4, 3, 4, 4, 'TELEFONICO', '{NO_CONTESTARON}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-07-02 16:53:05'),
('demo-00403-009', 'DEMO-00403-009', 5, 4, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-09-08 12:15:18'),
('demo-00403-010', 'DEMO-00403-010', 5, 5, 3, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-14 10:38:50'),
('demo-00403-011', 'DEMO-00403-011', 5, 4, 5, 4, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-11-09 16:10:13'),
('demo-00403-012', 'DEMO-00403-012', 5, 4, 3, 4, 5, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-30 10:56:08'),
('demo-00403-013', 'DEMO-00403-013', 5, 4, 3, 5, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-20 17:12:12'),
('demo-00403-014', 'DEMO-00403-014', 5, 5, 3, 4, 4, 'TELEFONICO', '{SIN_RESPUESTA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-08 13:43:57'),
('demo-00403-015', 'DEMO-00403-015', 4, 4, 3, 4, 5, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-12 13:59:09'),
('demo-00403-016', 'DEMO-00403-016', 4, 3, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-07 13:24:35'),
('demo-00403-017', 'DEMO-00403-017', 5, 3, 5, 3, 5, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-28 11:14:50'),
('demo-00403-018', 'DEMO-00403-018', 5, 4, 5, 4, 5, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-01 15:52:50'),
('demo-00403-019', 'DEMO-00403-019', 5, 4, 4, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-07-07 15:14:50'),
('demo-00403-020', 'DEMO-00403-020', 5, 3, 5, 3, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-12-05 16:04:39'),
('demo-00403-021', 'DEMO-00403-021', 3, 4, 4, 5, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-31 16:59:10'),
('demo-00403-022', 'DEMO-00403-022', 3, 4, 5, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-26 12:27:13'),
('demo-00403-023', 'DEMO-00403-023', 4, 4, 5, 3, 5, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-02 09:39:54'),
('demo-00403-024', 'DEMO-00403-024', 5, 3, 3, 5, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-14 11:29:47'),
('demo-00403-025', 'DEMO-00403-025', 3, 3, 3, 2, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-04 10:17:36'),
('demo-00403-026', 'DEMO-00403-026', 3, 5, 3, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-26 08:55:17')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00403'
ON CONFLICT DO NOTHING;

-- HMO-00411 · 17 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00411-001', 'DEMO-00411-001', 5, 3, 4, 4, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-19 10:05:04'),
('demo-00411-002', 'DEMO-00411-002', 4, 3, 2, 2, 2, 'EN_LINEA', '{PLATAFORMA_FALLA,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-06-19 17:36:41'),
('demo-00411-003', 'DEMO-00411-003', 5, 3, 4, 4, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR,SIN_RESPUESTA,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-22 14:07:59'),
('demo-00411-004', 'DEMO-00411-004', 5, 3, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-09-21 14:12:38'),
('demo-00411-005', 'DEMO-00411-005', 5, 3, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-24 17:04:09'),
('demo-00411-006', 'DEMO-00411-006', 5, 4, 4, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-02 14:36:40'),
('demo-00411-007', 'DEMO-00411-007', 3, 5, 3, 3, 5, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-12-04 13:03:30'),
('demo-00411-008', 'DEMO-00411-008', 5, 4, 5, 3, 4, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-09-06 11:32:30'),
('demo-00411-009', 'DEMO-00411-009', 5, 4, 3, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-12-09 17:33:39'),
('demo-00411-010', 'DEMO-00411-010', 3, 3, 3, 3, 5, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-25 15:08:14'),
('demo-00411-011', 'DEMO-00411-011', 3, 3, 4, 4, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-22 12:07:47'),
('demo-00411-012', 'DEMO-00411-012', 3, 4, 4, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-08-14 08:59:47'),
('demo-00411-013', 'DEMO-00411-013', 4, 2, 3, 3, 3, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-08 15:50:25'),
('demo-00411-014', 'DEMO-00411-014', 4, 4, 4, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-09-17 16:05:49'),
('demo-00411-015', 'DEMO-00411-015', 4, 4, 3, 3, 5, 'TELEFONICO', '{HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-08-16 17:06:03'),
('demo-00411-016', 'DEMO-00411-016', 4, 4, 3, 3, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-10-05 17:44:08'),
('demo-00411-017', 'DEMO-00411-017', 4, 4, 4, 5, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-21 08:01:50')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00411'
ON CONFLICT DO NOTHING;

-- HMO-00412 · 11 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00412-001', 'DEMO-00412-001', 4, 4, 3, 4, 5, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-11-25 14:35:18'),
('demo-00412-002', 'DEMO-00412-002', 4, 3, 5, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-11-26 13:00:44'),
('demo-00412-003', 'DEMO-00412-003', 5, 5, 4, 3, 5, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-19 12:19:56'),
('demo-00412-004', 'DEMO-00412-004', 5, 3, 3, 3, 3, 'EN_LINEA', '{}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-07-02 09:14:20'),
('demo-00412-005', 'DEMO-00412-005', 4, 3, 4, 2, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-09 11:18:44'),
('demo-00412-006', 'DEMO-00412-006', 5, 3, 4, 4, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-15 16:10:15'),
('demo-00412-007', 'DEMO-00412-007', 5, 4, 4, 4, 5, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-04 15:44:07'),
('demo-00412-008', 'DEMO-00412-008', 4, 4, 4, 3, 3, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-07-11 16:45:05'),
('demo-00412-009', 'DEMO-00412-009', 5, 4, 4, 4, 4, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-24 15:03:32'),
('demo-00412-010', 'DEMO-00412-010', 5, 4, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-11 12:49:13'),
('demo-00412-011', 'DEMO-00412-011', 5, 5, 4, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-11-11 12:33:33')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00412'
ON CONFLICT DO NOTHING;

-- HMO-00413 · 25 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00413-001', 'DEMO-00413-001', 5, 3, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-24 11:03:36'),
('demo-00413-002', 'DEMO-00413-002', 4, 3, 2, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-08-30 12:18:25'),
('demo-00413-003', 'DEMO-00413-003', 5, 3, 4, 3, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-05 08:06:04'),
('demo-00413-004', 'DEMO-00413-004', 4, 3, 3, 2, 3, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-06-25 16:41:50'),
('demo-00413-005', 'DEMO-00413-005', 4, 3, 4, 4, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-06 14:20:23'),
('demo-00413-006', 'DEMO-00413-006', 3, 4, 3, 3, 4, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-28 08:39:27'),
('demo-00413-007', 'DEMO-00413-007', 4, 3, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-09 16:39:09'),
('demo-00413-008', 'DEMO-00413-008', 4, 4, 3, 3, 4, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-07-24 12:13:00'),
('demo-00413-009', 'DEMO-00413-009', 5, 4, 4, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-07-02 09:37:20'),
('demo-00413-010', 'DEMO-00413-010', 4, 3, 4, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-09-14 13:11:57'),
('demo-00413-011', 'DEMO-00413-011', 5, 3, 5, 3, 5, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-26 08:47:53'),
('demo-00413-012', 'DEMO-00413-012', 4, 4, 5, 4, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-07 13:30:53'),
('demo-00413-013', 'DEMO-00413-013', 4, 4, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-25 10:59:22'),
('demo-00413-014', 'DEMO-00413-014', 4, 4, 3, 3, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-17 10:17:02'),
('demo-00413-015', 'DEMO-00413-015', 4, 3, 2, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-24 09:10:31'),
('demo-00413-016', 'DEMO-00413-016', 4, 4, 4, 3, 4, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-21 16:58:05'),
('demo-00413-017', 'DEMO-00413-017', 4, 4, 5, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-22 14:54:19'),
('demo-00413-018', 'DEMO-00413-018', 3, 3, 4, 3, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR,SIN_RESPUESTA,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-24 09:31:21'),
('demo-00413-019', 'DEMO-00413-019', 3, 5, 5, 5, 4, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-26 14:16:56'),
('demo-00413-020', 'DEMO-00413-020', 5, 5, 3, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-06 14:11:18'),
('demo-00413-021', 'DEMO-00413-021', 4, 4, 3, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-19 17:46:23'),
('demo-00413-022', 'DEMO-00413-022', 4, 4, 2, 3, 3, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-24 15:21:30'),
('demo-00413-023', 'DEMO-00413-023', 3, 2, 3, 4, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-23 15:05:51'),
('demo-00413-024', 'DEMO-00413-024', 5, 4, 4, 3, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-12-08 17:51:51'),
('demo-00413-025', 'DEMO-00413-025', 5, 4, 3, 5, 5, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-21 08:52:03')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00413'
ON CONFLICT DO NOTHING;

-- HMO-00420 · 18 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00420-001', 'DEMO-00420-001', 3, 4, 3, 3, 2, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-05 16:29:46'),
('demo-00420-002', 'DEMO-00420-002', 5, 2, 3, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-11-03 08:48:45'),
('demo-00420-003', 'DEMO-00420-003', 4, 4, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-10-13 12:52:05'),
('demo-00420-004', 'DEMO-00420-004', 2, 2, 4, 2, 4, 'EN_LINEA', '{SIN_RESPUESTA}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-09-24 09:36:12'),
('demo-00420-005', 'DEMO-00420-005', 3, 4, 4, 3, 2, 'EN_LINEA', '{PLATAFORMA_FALLA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-30 08:29:07'),
('demo-00420-006', 'DEMO-00420-006', 4, 3, 3, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-09-20 11:34:15'),
('demo-00420-007', 'DEMO-00420-007', 4, 2, 3, 2, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-12 17:14:01'),
('demo-00420-008', 'DEMO-00420-008', 3, 3, 2, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-17 13:47:56'),
('demo-00420-009', 'DEMO-00420-009', 3, 2, 2, 3, 3, 'EN_LINEA', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-06-24 15:51:06'),
('demo-00420-010', 'DEMO-00420-010', 2, 4, 2, 4, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-25 13:38:51'),
('demo-00420-011', 'DEMO-00420-011', 3, 2, 3, 3, 3, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-08-08 15:53:23'),
('demo-00420-012', 'DEMO-00420-012', 3, 4, 3, 4, 2, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-02 17:46:15'),
('demo-00420-013', 'DEMO-00420-013', 4, 2, 2, 3, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-07-17 08:28:59'),
('demo-00420-014', 'DEMO-00420-014', 4, 4, 4, 2, 4, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-24 14:24:18'),
('demo-00420-015', 'DEMO-00420-015', 4, 2, 2, 3, 3, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-06 16:55:09'),
('demo-00420-016', 'DEMO-00420-016', 3, 4, 4, 3, 4, 'TELEFONICO', '{NINGUNO}', true, NULL, 'SIN_COMENTARIO', '2026-11-22 09:46:22'),
('demo-00420-017', 'DEMO-00420-017', 4, 2, 4, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-20 13:25:36'),
('demo-00420-018', 'DEMO-00420-018', 4, 2, 3, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-07-08 13:43:23')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00420'
ON CONFLICT DO NOTHING;

-- HMO-00424 · 4 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00424-001', 'DEMO-00424-001', 5, 5, 2, 4, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-31 14:10:33'),
('demo-00424-002', 'DEMO-00424-002', 3, 4, 4, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-09-27 10:00:20'),
('demo-00424-003', 'DEMO-00424-003', 4, 4, 5, 4, 4, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-03 13:31:06'),
('demo-00424-004', 'DEMO-00424-004', 4, 5, 3, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-12-01 16:49:17')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00424'
ON CONFLICT DO NOTHING;

-- HMO-00433 · 12 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00433-001', 'DEMO-00433-001', 5, 4, 4, 3, 5, 'PRESENCIAL', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-08-24 09:15:53'),
('demo-00433-002', 'DEMO-00433-002', 4, 3, 3, 4, 4, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-26 17:32:36'),
('demo-00433-003', 'DEMO-00433-003', 4, 3, 2, 3, 3, 'TELEFONICO', '{NINGUNO}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-08-03 10:11:49'),
('demo-00433-004', 'DEMO-00433-004', 4, 4, 2, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-14 14:19:38'),
('demo-00433-005', 'DEMO-00433-005', 5, 4, 3, 3, 5, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-14 11:47:22'),
('demo-00433-006', 'DEMO-00433-006', 4, 3, 4, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-10 12:17:58'),
('demo-00433-007', 'DEMO-00433-007', 5, 4, 3, 5, 5, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-11-29 15:01:34'),
('demo-00433-008', 'DEMO-00433-008', 4, 5, 4, 4, 5, 'TELEFONICO', '{NO_CONTESTARON,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-13 09:40:46'),
('demo-00433-009', 'DEMO-00433-009', 3, 3, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-02 10:17:44'),
('demo-00433-010', 'DEMO-00433-010', 4, 5, 5, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-29 10:14:38'),
('demo-00433-011', 'DEMO-00433-011', 3, 3, 2, 2, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-05 09:41:07'),
('demo-00433-012', 'DEMO-00433-012', 5, 3, 4, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-05 14:56:16')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00433'
ON CONFLICT DO NOTHING;

-- HMO-00436 · 24 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00436-001', 'DEMO-00436-001', 4, 3, 2, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-13 17:52:56'),
('demo-00436-002', 'DEMO-00436-002', 4, 2, 4, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-24 12:36:26'),
('demo-00436-003', 'DEMO-00436-003', 4, 3, 3, 3, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-27 08:52:59'),
('demo-00436-004', 'DEMO-00436-004', 4, 3, 4, 3, 4, 'TELEFONICO', '{SIN_RESPUESTA}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-06-28 14:04:17'),
('demo-00436-005', 'DEMO-00436-005', 4, 3, 2, 4, 4, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-11-12 12:54:34'),
('demo-00436-006', 'DEMO-00436-006', 4, 4, 4, 3, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,TUVO_QUE_IR_EN_PERSONA}', true, NULL, 'SIN_COMENTARIO', '2026-10-07 17:06:19'),
('demo-00436-007', 'DEMO-00436-007', 4, 4, 2, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-02 09:38:16'),
('demo-00436-008', 'DEMO-00436-008', 4, 3, 4, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-13 11:29:10'),
('demo-00436-009', 'DEMO-00436-009', 3, 4, 4, 2, 3, 'EN_LINEA', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-09-13 13:10:21'),
('demo-00436-010', 'DEMO-00436-010', 3, 3, 3, 3, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-24 08:43:39'),
('demo-00436-011', 'DEMO-00436-011', 4, 3, 4, 2, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-18 09:27:58'),
('demo-00436-012', 'DEMO-00436-012', 3, 4, 2, 2, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-08-28 13:28:13'),
('demo-00436-013', 'DEMO-00436-013', 3, 3, 3, 3, 3, 'EN_LINEA', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-11-06 13:40:30'),
('demo-00436-014', 'DEMO-00436-014', 3, 4, 2, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-10-03 12:17:02'),
('demo-00436-015', 'DEMO-00436-015', 3, 4, 2, 3, 2, 'TELEFONICO', '{NO_CONTESTARON,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-06-19 12:58:43'),
('demo-00436-016', 'DEMO-00436-016', 3, 3, 4, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-07 12:24:54'),
('demo-00436-017', 'DEMO-00436-017', 3, 3, 2, 2, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-07 15:14:49'),
('demo-00436-018', 'DEMO-00436-018', 3, 2, 2, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-08-28 12:51:04'),
('demo-00436-019', 'DEMO-00436-019', 3, 4, 2, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-28 12:22:59'),
('demo-00436-020', 'DEMO-00436-020', 3, 3, 2, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-08-30 13:47:15'),
('demo-00436-021', 'DEMO-00436-021', 3, 2, 4, 3, 4, 'EN_LINEA', '{PLATAFORMA_FALLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-21 14:36:04'),
('demo-00436-022', 'DEMO-00436-022', 4, 4, 4, 3, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-07-06 17:17:25'),
('demo-00436-023', 'DEMO-00436-023', 4, 4, 3, 2, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-30 09:23:51'),
('demo-00436-024', 'DEMO-00436-024', 5, 3, 3, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-15 09:17:11')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00436'
ON CONFLICT DO NOTHING;

-- HMO-00438 · 26 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00438-001', 'DEMO-00438-001', 4, 3, 4, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-08-19 11:13:03'),
('demo-00438-002', 'DEMO-00438-002', 4, 3, 3, 2, 2, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-29 09:10:53'),
('demo-00438-003', 'DEMO-00438-003', 4, 2, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-06-29 12:37:14'),
('demo-00438-004', 'DEMO-00438-004', 5, 4, 2, 3, 4, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-09-16 09:56:47'),
('demo-00438-005', 'DEMO-00438-005', 5, 4, 3, 2, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR,SIN_RESPUESTA,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-03 14:50:09'),
('demo-00438-006', 'DEMO-00438-006', 3, 4, 4, 2, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-03 12:37:26'),
('demo-00438-007', 'DEMO-00438-007', 3, 2, 2, 3, 4, 'TELEFONICO', '{NO_CONTESTARON}', false, NULL, 'SIN_COMENTARIO', '2026-07-22 13:09:32'),
('demo-00438-008', 'DEMO-00438-008', 3, 4, 3, 2, 3, 'TELEFONICO', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-19 15:01:56'),
('demo-00438-009', 'DEMO-00438-009', 3, 4, 3, 4, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-17 14:48:30'),
('demo-00438-010', 'DEMO-00438-010', 5, 3, 4, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-11-29 09:43:49'),
('demo-00438-011', 'DEMO-00438-011', 4, 4, 2, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-25 12:59:28'),
('demo-00438-012', 'DEMO-00438-012', 3, 4, 2, 4, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-05 10:57:42'),
('demo-00438-013', 'DEMO-00438-013', 3, 4, 4, 3, 4, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-11-08 14:05:15'),
('demo-00438-014', 'DEMO-00438-014', 3, 3, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-30 10:11:32'),
('demo-00438-015', 'DEMO-00438-015', 5, 4, 3, 4, 4, 'TELEFONICO', '{NINGUNO}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-11-25 09:00:21'),
('demo-00438-016', 'DEMO-00438-016', 5, 3, 4, 4, 2, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-10-21 10:28:47'),
('demo-00438-017', 'DEMO-00438-017', 3, 2, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-24 10:58:02'),
('demo-00438-018', 'DEMO-00438-018', 3, 4, 2, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-23 10:52:24'),
('demo-00438-019', 'DEMO-00438-019', 5, 4, 2, 2, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-01 16:42:48'),
('demo-00438-020', 'DEMO-00438-020', 5, 3, 2, 3, 4, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-11-14 13:47:36'),
('demo-00438-021', 'DEMO-00438-021', 3, 2, 2, 2, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-11 10:02:37'),
('demo-00438-022', 'DEMO-00438-022', 4, 3, 3, 4, 5, 'PRESENCIAL', '{FILAS_LARGAS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-12-02 14:59:31'),
('demo-00438-023', 'DEMO-00438-023', 4, 4, 2, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-05 09:01:43'),
('demo-00438-024', 'DEMO-00438-024', 4, 2, 3, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-26 09:29:38'),
('demo-00438-025', 'DEMO-00438-025', 4, 2, 4, 2, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-29 09:26:25'),
('demo-00438-026', 'DEMO-00438-026', 4, 4, 3, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-12-09 08:31:48')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00438'
ON CONFLICT DO NOTHING;

-- HMO-00439 · 24 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00439-001', 'DEMO-00439-001', 3, 3, 3, 3, 3, 'EN_LINEA', '{SIN_RESPUESTA}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-03 16:34:18'),
('demo-00439-002', 'DEMO-00439-002', 4, 4, 4, 3, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-11-28 11:51:43'),
('demo-00439-003', 'DEMO-00439-003', 4, 3, 4, 4, 4, 'TELEFONICO', '{NO_CONTESTARON,TUVO_QUE_IR_EN_PERSONA}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-11-25 16:11:18'),
('demo-00439-004', 'DEMO-00439-004', 3, 2, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-19 10:29:34'),
('demo-00439-005', 'DEMO-00439-005', 4, 4, 4, 4, 3, 'TELEFONICO', '{}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-10-30 08:45:42'),
('demo-00439-006', 'DEMO-00439-006', 4, 4, 2, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-16 14:43:31'),
('demo-00439-007', 'DEMO-00439-007', 4, 4, 4, 3, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-10-15 13:50:06'),
('demo-00439-008', 'DEMO-00439-008', 4, 3, 4, 2, 4, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-13 12:18:21'),
('demo-00439-009', 'DEMO-00439-009', 4, 3, 3, 2, 2, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-05 15:34:31'),
('demo-00439-010', 'DEMO-00439-010', 4, 4, 4, 4, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-09 12:46:32'),
('demo-00439-011', 'DEMO-00439-011', 5, 4, 3, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-10-07 13:02:03'),
('demo-00439-012', 'DEMO-00439-012', 3, 3, 3, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-08 16:26:51'),
('demo-00439-013', 'DEMO-00439-013', 4, 4, 3, 4, 5, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-18 09:39:30'),
('demo-00439-014', 'DEMO-00439-014', 4, 4, 2, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-21 12:12:56'),
('demo-00439-015', 'DEMO-00439-015', 4, 4, 2, 4, 3, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-24 13:37:49'),
('demo-00439-016', 'DEMO-00439-016', 4, 2, 4, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-07 11:32:19'),
('demo-00439-017', 'DEMO-00439-017', 5, 3, 3, 2, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-11-06 08:08:00'),
('demo-00439-018', 'DEMO-00439-018', 5, 2, 3, 4, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-19 10:22:11'),
('demo-00439-019', 'DEMO-00439-019', 3, 2, 2, 4, 2, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-19 10:28:37'),
('demo-00439-020', 'DEMO-00439-020', 5, 4, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', true, NULL, 'SIN_COMENTARIO', '2026-10-11 10:51:58'),
('demo-00439-021', 'DEMO-00439-021', 5, 4, 4, 3, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-10-18 10:05:44'),
('demo-00439-022', 'DEMO-00439-022', 3, 2, 3, 3, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-09-01 09:33:40'),
('demo-00439-023', 'DEMO-00439-023', 3, 3, 2, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-07-24 09:07:22'),
('demo-00439-024', 'DEMO-00439-024', 5, 4, 4, 2, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-31 08:09:58')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00439'
ON CONFLICT DO NOTHING;

-- HMO-00440 · 14 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00440-001', 'DEMO-00440-001', 5, 3, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-30 09:52:18'),
('demo-00440-002', 'DEMO-00440-002', 4, 3, 2, 2, 2, 'TELEFONICO', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-07-11 10:10:03'),
('demo-00440-003', 'DEMO-00440-003', 3, 3, 3, 2, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-03 09:22:46'),
('demo-00440-004', 'DEMO-00440-004', 3, 3, 2, 2, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-18 15:55:14'),
('demo-00440-005', 'DEMO-00440-005', 5, 4, 2, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-22 14:07:35'),
('demo-00440-006', 'DEMO-00440-006', 4, 4, 3, 3, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-02 10:13:59'),
('demo-00440-007', 'DEMO-00440-007', 4, 2, 3, 2, 3, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-08-24 09:58:05'),
('demo-00440-008', 'DEMO-00440-008', 4, 4, 3, 4, 2, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-09 09:02:22'),
('demo-00440-009', 'DEMO-00440-009', 3, 3, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-24 10:22:13'),
('demo-00440-010', 'DEMO-00440-010', 3, 3, 3, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-18 13:20:11'),
('demo-00440-011', 'DEMO-00440-011', 4, 3, 4, 3, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-28 13:54:40'),
('demo-00440-012', 'DEMO-00440-012', 2, 2, 3, 3, 3, 'EN_LINEA', '{PLATAFORMA_FALLA}', false, NULL, 'SIN_COMENTARIO', '2026-08-12 10:57:20'),
('demo-00440-013', 'DEMO-00440-013', 4, 2, 2, 4, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-02 12:29:32'),
('demo-00440-014', 'DEMO-00440-014', 4, 3, 2, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-08-05 08:42:06')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00440'
ON CONFLICT DO NOTHING;

-- HMO-00443 · 23 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00443-001', 'DEMO-00443-001', 4, 3, 3, 3, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-04 09:12:00'),
('demo-00443-002', 'DEMO-00443-002', 4, 4, 2, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-10-05 17:32:08'),
('demo-00443-003', 'DEMO-00443-003', 3, 4, 4, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-11 10:00:34'),
('demo-00443-004', 'DEMO-00443-004', 4, 4, 4, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-17 09:26:28'),
('demo-00443-005', 'DEMO-00443-005', 3, 4, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-08 15:17:15'),
('demo-00443-006', 'DEMO-00443-006', 5, 4, 2, 3, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-11-21 15:17:38'),
('demo-00443-007', 'DEMO-00443-007', 3, 5, 4, 4, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-23 16:12:47'),
('demo-00443-008', 'DEMO-00443-008', 3, 3, 3, 2, 2, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-23 12:17:41'),
('demo-00443-009', 'DEMO-00443-009', 3, 3, 4, 4, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-01 12:27:48'),
('demo-00443-010', 'DEMO-00443-010', 5, 3, 4, 2, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-09-20 13:49:18'),
('demo-00443-011', 'DEMO-00443-011', 5, 3, 3, 4, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-06-29 11:40:00'),
('demo-00443-012', 'DEMO-00443-012', 3, 4, 3, 3, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-02 12:57:41'),
('demo-00443-013', 'DEMO-00443-013', 5, 3, 2, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-07-31 11:31:08'),
('demo-00443-014', 'DEMO-00443-014', 3, 3, 4, 3, 2, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-31 11:56:51'),
('demo-00443-015', 'DEMO-00443-015', 3, 2, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-07-16 09:52:11'),
('demo-00443-016', 'DEMO-00443-016', 5, 3, 4, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-14 12:14:34'),
('demo-00443-017', 'DEMO-00443-017', 4, 3, 2, 2, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-22 09:40:51'),
('demo-00443-018', 'DEMO-00443-018', 4, 3, 4, 3, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-12-11 12:13:37'),
('demo-00443-019', 'DEMO-00443-019', 3, 3, 2, 3, 3, 'EN_LINEA', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-08-18 11:14:23'),
('demo-00443-020', 'DEMO-00443-020', 4, 4, 3, 3, 5, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-10-19 14:11:21'),
('demo-00443-021', 'DEMO-00443-021', 3, 3, 3, 3, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-14 17:46:36'),
('demo-00443-022', 'DEMO-00443-022', 5, 4, 4, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-14 16:28:05'),
('demo-00443-023', 'DEMO-00443-023', 5, 3, 3, 4, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-10-16 17:36:08')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00443'
ON CONFLICT DO NOTHING;

-- HMO-00444 · 17 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00444-001', 'DEMO-00444-001', 3, 3, 3, 2, 2, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-20 13:32:18'),
('demo-00444-002', 'DEMO-00444-002', 4, 3, 2, 3, 2, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-08-22 15:24:50'),
('demo-00444-003', 'DEMO-00444-003', 3, 2, 3, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-18 16:01:30'),
('demo-00444-004', 'DEMO-00444-004', 2, 4, 3, 2, 3, 'TELEFONICO', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-16 11:05:43'),
('demo-00444-005', 'DEMO-00444-005', 2, 3, 4, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-30 17:45:48'),
('demo-00444-006', 'DEMO-00444-006', 3, 4, 2, 4, 4, 'TELEFONICO', '{NO_CONTESTARON}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-09-22 12:14:02'),
('demo-00444-007', 'DEMO-00444-007', 4, 2, 3, 3, 4, 'EN_LINEA', '{SIN_RESPUESTA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-18 11:46:39'),
('demo-00444-008', 'DEMO-00444-008', 2, 3, 3, 2, 2, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-25 09:25:39'),
('demo-00444-009', 'DEMO-00444-009', 3, 3, 3, 4, 2, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-30 08:54:07'),
('demo-00444-010', 'DEMO-00444-010', 4, 3, 4, 4, 2, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-19 13:11:48'),
('demo-00444-011', 'DEMO-00444-011', 4, 2, 3, 3, 2, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-02 17:51:58'),
('demo-00444-012', 'DEMO-00444-012', 3, 3, 4, 3, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-19 11:03:32'),
('demo-00444-013', 'DEMO-00444-013', 4, 4, 2, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-16 11:05:14'),
('demo-00444-014', 'DEMO-00444-014', 4, 2, 2, 3, 2, 'EN_LINEA', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-08-01 09:36:47'),
('demo-00444-015', 'DEMO-00444-015', 4, 3, 3, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-21 09:03:27'),
('demo-00444-016', 'DEMO-00444-016', 2, 3, 4, 3, 2, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-27 10:42:47'),
('demo-00444-017', 'DEMO-00444-017', 2, 2, 3, 2, 3, 'TELEFONICO', '{}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-08-18 16:56:31')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00444'
ON CONFLICT DO NOTHING;

-- HMO-00446 · 3 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00446-001', 'DEMO-00446-001', 4, 2, 1, 1, 4, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-11-11 15:57:29'),
('demo-00446-002', 'DEMO-00446-002', 4, 3, 2, 1, 2, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-10 17:51:58'),
('demo-00446-003', 'DEMO-00446-003', 4, 3, 2, 2, 2, 'TELEFONICO', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-16 15:04:21')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00446'
ON CONFLICT DO NOTHING;

-- HMO-00447 · 2 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00447-001', 'DEMO-00447-001', 3, 4, 2, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-11-08 11:49:51'),
('demo-00447-002', 'DEMO-00447-002', 4, 3, 3, 4, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR,TUVO_QUE_IR_EN_PERSONA}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-10-05 11:09:31')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00447'
ON CONFLICT DO NOTHING;

-- HMO-00448 · 12 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00448-001', 'DEMO-00448-001', 4, 2, 3, 2, 2, 'EN_LINEA', '{SIN_RESPUESTA,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-21 13:02:45'),
('demo-00448-002', 'DEMO-00448-002', 2, 2, 2, 3, 3, 'TELEFONICO', '{NO_CONTESTARON,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-11-08 09:41:48'),
('demo-00448-003', 'DEMO-00448-003', 4, 3, 2, 2, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-06 12:46:40'),
('demo-00448-004', 'DEMO-00448-004', 3, 2, 4, 1, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-10 09:19:36'),
('demo-00448-005', 'DEMO-00448-005', 3, 2, 3, 1, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-10 17:15:51'),
('demo-00448-006', 'DEMO-00448-006', 3, 3, 2, 3, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-26 17:20:40'),
('demo-00448-007', 'DEMO-00448-007', 2, 3, 3, 3, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-11 09:36:02'),
('demo-00448-008', 'DEMO-00448-008', 4, 3, 3, 3, 3, 'EN_LINEA', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-08 11:26:14'),
('demo-00448-009', 'DEMO-00448-009', 3, 2, 2, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-24 10:58:21'),
('demo-00448-010', 'DEMO-00448-010', 4, 2, 1, 4, 2, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-09 09:36:56'),
('demo-00448-011', 'DEMO-00448-011', 4, 4, 1, 3, 4, 'EN_LINEA', '{NINGUNO}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-08-26 15:38:50'),
('demo-00448-012', 'DEMO-00448-012', 4, 2, 4, 2, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-10-08 17:40:28')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00448'
ON CONFLICT DO NOTHING;

-- HMO-00449 · 11 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00449-001', 'DEMO-00449-001', 3, 3, 4, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-10-24 11:55:23'),
('demo-00449-002', 'DEMO-00449-002', 5, 3, 2, 3, 4, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-12-05 15:06:10'),
('demo-00449-003', 'DEMO-00449-003', 4, 2, 3, 3, 2, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-28 15:21:53'),
('demo-00449-004', 'DEMO-00449-004', 3, 2, 2, 4, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-26 11:57:30'),
('demo-00449-005', 'DEMO-00449-005', 3, 4, 2, 2, 4, 'TELEFONICO', '{NO_CONTESTARON,SIN_RESPUESTA,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-05 12:06:01'),
('demo-00449-006', 'DEMO-00449-006', 3, 4, 4, 3, 4, 'TELEFONICO', '{SIN_RESPUESTA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-12-02 13:24:33'),
('demo-00449-007', 'DEMO-00449-007', 3, 3, 3, 3, 2, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-11-26 15:41:24'),
('demo-00449-008', 'DEMO-00449-008', 4, 3, 2, 2, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-06 17:38:35'),
('demo-00449-009', 'DEMO-00449-009', 3, 2, 2, 3, 3, 'PRESENCIAL', '{}', true, NULL, 'SIN_COMENTARIO', '2026-10-27 14:01:03'),
('demo-00449-010', 'DEMO-00449-010', 3, 3, 2, 3, 2, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-08-12 12:57:47'),
('demo-00449-011', 'DEMO-00449-011', 3, 2, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-10-11 12:38:12')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00449'
ON CONFLICT DO NOTHING;

-- HMO-00450 · 17 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00450-001', 'DEMO-00450-001', 5, 3, 2, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-11-10 08:07:48'),
('demo-00450-002', 'DEMO-00450-002', 3, 3, 4, 2, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-11 16:55:44'),
('demo-00450-003', 'DEMO-00450-003', 5, 4, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-14 08:45:10'),
('demo-00450-004', 'DEMO-00450-004', 5, 4, 2, 2, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-13 11:21:17'),
('demo-00450-005', 'DEMO-00450-005', 4, 4, 2, 2, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-02 10:47:05'),
('demo-00450-006', 'DEMO-00450-006', 3, 3, 3, 2, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-16 09:04:04'),
('demo-00450-007', 'DEMO-00450-007', 3, 4, 3, 3, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-02 15:49:27'),
('demo-00450-008', 'DEMO-00450-008', 3, 3, 2, 4, 3, 'EN_LINEA', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-09-11 13:07:27'),
('demo-00450-009', 'DEMO-00450-009', 3, 2, 3, 4, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-10 16:14:54'),
('demo-00450-010', 'DEMO-00450-010', 4, 3, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-21 09:43:16'),
('demo-00450-011', 'DEMO-00450-011', 4, 3, 3, 2, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-01 13:00:39'),
('demo-00450-012', 'DEMO-00450-012', 5, 4, 3, 2, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-26 14:48:41'),
('demo-00450-013', 'DEMO-00450-013', 4, 4, 3, 3, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', true, NULL, 'SIN_COMENTARIO', '2026-09-23 15:18:21'),
('demo-00450-014', 'DEMO-00450-014', 3, 3, 2, 3, 3, 'TELEFONICO', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-01 17:50:20'),
('demo-00450-015', 'DEMO-00450-015', 4, 3, 4, 3, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-31 13:49:06'),
('demo-00450-016', 'DEMO-00450-016', 4, 4, 3, 4, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-28 10:35:34'),
('demo-00450-017', 'DEMO-00450-017', 3, 3, 3, 4, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-11-16 15:28:30')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00450'
ON CONFLICT DO NOTHING;

-- HMO-00455 · 14 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00455-001', 'DEMO-00455-001', 3, 3, 2, 1, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-20 15:30:05'),
('demo-00455-002', 'DEMO-00455-002', 4, 1, 1, 2, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-07-17 12:27:39'),
('demo-00455-003', 'DEMO-00455-003', 3, 3, 2, 3, 4, 'TELEFONICO', '{NO_CONTESTARON,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-08-23 14:27:29'),
('demo-00455-004', 'DEMO-00455-004', 2, 2, 2, 2, 2, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-08-21 16:56:33'),
('demo-00455-005', 'DEMO-00455-005', 2, 3, 2, 3, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-19 09:17:20'),
('demo-00455-006', 'DEMO-00455-006', 2, 2, 1, 3, 2, 'TELEFONICO', '{NO_CONTESTARON,SIN_RESPUESTA}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-07-18 10:17:19'),
('demo-00455-007', 'DEMO-00455-007', 2, 2, 4, 3, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-24 17:57:44'),
('demo-00455-008', 'DEMO-00455-008', 2, 1, 3, 3, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-09 11:19:59'),
('demo-00455-009', 'DEMO-00455-009', 3, 1, 3, 1, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-07-18 16:49:35'),
('demo-00455-010', 'DEMO-00455-010', 2, 3, 1, 1, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-21 17:15:57'),
('demo-00455-011', 'DEMO-00455-011', 4, 2, 2, 2, 2, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-28 16:34:39'),
('demo-00455-012', 'DEMO-00455-012', 3, 3, 3, 3, 3, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-11-27 14:16:16'),
('demo-00455-013', 'DEMO-00455-013', 4, 2, 2, 3, 2, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-10 15:59:37'),
('demo-00455-014', 'DEMO-00455-014', 4, 3, 2, 3, 2, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR}', false, NULL, 'SIN_COMENTARIO', '2026-07-27 11:47:40')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00455'
ON CONFLICT DO NOTHING;

-- HMO-00456 · 22 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00456-001', 'DEMO-00456-001', 3, 3, 2, 3, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-08-11 15:40:43'),
('demo-00456-002', 'DEMO-00456-002', 4, 3, 2, 2, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-23 16:14:09'),
('demo-00456-003', 'DEMO-00456-003', 3, 3, 2, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-11 14:33:46'),
('demo-00456-004', 'DEMO-00456-004', 3, 1, 3, 3, 3, 'TELEFONICO', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', true, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-09-19 08:40:29'),
('demo-00456-005', 'DEMO-00456-005', 2, 2, 3, 2, 2, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-02 08:53:30'),
('demo-00456-006', 'DEMO-00456-006', 4, 3, 2, 2, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', true, NULL, 'SIN_COMENTARIO', '2026-12-10 13:29:52'),
('demo-00456-007', 'DEMO-00456-007', 2, 3, 3, 2, 2, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-22 12:10:21'),
('demo-00456-008', 'DEMO-00456-008', 3, 2, 1, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-09 12:29:18'),
('demo-00456-009', 'DEMO-00456-009', 3, 2, 1, 2, 3, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-07-18 10:17:43'),
('demo-00456-010', 'DEMO-00456-010', 2, 3, 2, 2, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-14 11:09:15'),
('demo-00456-011', 'DEMO-00456-011', 3, 1, 3, 3, 4, 'TELEFONICO', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-08-25 08:31:20'),
('demo-00456-012', 'DEMO-00456-012', 3, 2, 2, 3, 3, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-09-10 16:02:58'),
('demo-00456-013', 'DEMO-00456-013', 4, 3, 3, 3, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-09-19 16:55:35'),
('demo-00456-014', 'DEMO-00456-014', 2, 3, 3, 1, 2, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-09 15:22:51'),
('demo-00456-015', 'DEMO-00456-015', 2, 3, 3, 2, 2, 'PRESENCIAL', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-08-16 16:53:04'),
('demo-00456-016', 'DEMO-00456-016', 2, 2, 3, 2, 2, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-31 15:08:04'),
('demo-00456-017', 'DEMO-00456-017', 2, 2, 2, 1, 3, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-29 17:22:12'),
('demo-00456-018', 'DEMO-00456-018', 3, 3, 1, 1, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-07-06 15:41:25'),
('demo-00456-019', 'DEMO-00456-019', 3, 2, 1, 1, 2, 'PRESENCIAL', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-06-25 08:32:28'),
('demo-00456-020', 'DEMO-00456-020', 3, 4, 2, 3, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-07 09:36:52'),
('demo-00456-021', 'DEMO-00456-021', 2, 3, 3, 1, 2, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-15 08:08:18'),
('demo-00456-022', 'DEMO-00456-022', 4, 2, 1, 1, 3, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-08-06 11:02:29')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00456'
ON CONFLICT DO NOTHING;

-- HMO-00458 · 16 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00458-001', 'DEMO-00458-001', 3, 3, 3, 2, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-26 09:54:19'),
('demo-00458-002', 'DEMO-00458-002', 4, 4, 4, 2, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-06-24 11:25:59'),
('demo-00458-003', 'DEMO-00458-003', 3, 4, 3, 2, 3, 'EN_LINEA', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-22 08:24:00'),
('demo-00458-004', 'DEMO-00458-004', 3, 3, 3, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-05 17:10:56'),
('demo-00458-005', 'DEMO-00458-005', 4, 2, 2, 4, 4, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-07-20 13:19:27'),
('demo-00458-006', 'DEMO-00458-006', 3, 3, 3, 3, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR,SIN_RESPUESTA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-03 13:45:16'),
('demo-00458-007', 'DEMO-00458-007', 4, 2, 3, 3, 3, 'EN_LINEA', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-07-31 17:46:51'),
('demo-00458-008', 'DEMO-00458-008', 4, 2, 2, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-05 16:18:51'),
('demo-00458-009', 'DEMO-00458-009', 4, 4, 3, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', true, NULL, 'SIN_COMENTARIO', '2026-11-29 08:37:20'),
('demo-00458-010', 'DEMO-00458-010', 4, 3, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-10 17:11:20'),
('demo-00458-011', 'DEMO-00458-011', 3, 3, 4, 3, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-21 12:44:54'),
('demo-00458-012', 'DEMO-00458-012', 3, 3, 3, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-19 08:10:21'),
('demo-00458-013', 'DEMO-00458-013', 5, 2, 3, 4, 3, 'EN_LINEA', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-27 15:01:12'),
('demo-00458-014', 'DEMO-00458-014', 3, 3, 4, 2, 3, 'TELEFONICO', '{HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-09 08:39:08'),
('demo-00458-015', 'DEMO-00458-015', 5, 3, 2, 2, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-09 17:15:08'),
('demo-00458-016', 'DEMO-00458-016', 3, 3, 2, 4, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-09-27 09:59:43')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00458'
ON CONFLICT DO NOTHING;

-- HMO-00460 · 11 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00460-001', 'DEMO-00460-001', 4, 4, 3, 4, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-17 15:12:00'),
('demo-00460-002', 'DEMO-00460-002', 4, 4, 2, 2, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-04 15:23:16'),
('demo-00460-003', 'DEMO-00460-003', 4, 3, 5, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-27 16:04:04'),
('demo-00460-004', 'DEMO-00460-004', 3, 2, 3, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-13 17:06:01'),
('demo-00460-005', 'DEMO-00460-005', 3, 2, 2, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-06-30 14:37:30'),
('demo-00460-006', 'DEMO-00460-006', 5, 3, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-11-29 09:46:21'),
('demo-00460-007', 'DEMO-00460-007', 3, 4, 4, 2, 5, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-16 13:43:50'),
('demo-00460-008', 'DEMO-00460-008', 5, 4, 3, 2, 5, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-06 13:15:38'),
('demo-00460-009', 'DEMO-00460-009', 4, 3, 4, 4, 4, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-11-29 09:45:10'),
('demo-00460-010', 'DEMO-00460-010', 4, 3, 2, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-11-14 13:45:48'),
('demo-00460-011', 'DEMO-00460-011', 4, 4, 4, 3, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-10-17 13:57:12')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00460'
ON CONFLICT DO NOTHING;

-- HMO-00464 · 17 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00464-001', 'DEMO-00464-001', 3, 3, 4, 4, 3, 'TELEFONICO', '{}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-08-04 14:01:59'),
('demo-00464-002', 'DEMO-00464-002', 3, 4, 5, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-02 16:38:32'),
('demo-00464-003', 'DEMO-00464-003', 5, 4, 2, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-17 15:18:50'),
('demo-00464-004', 'DEMO-00464-004', 4, 4, 5, 5, 5, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-18 15:40:37'),
('demo-00464-005', 'DEMO-00464-005', 4, 5, 5, 3, 5, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-11 12:41:13'),
('demo-00464-006', 'DEMO-00464-006', 3, 4, 4, 3, 5, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-07-16 10:41:21'),
('demo-00464-007', 'DEMO-00464-007', 4, 5, 5, 3, 5, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-27 14:38:59'),
('demo-00464-008', 'DEMO-00464-008', 5, 3, 4, 4, 5, 'EN_LINEA', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-11-19 09:40:16'),
('demo-00464-009', 'DEMO-00464-009', 3, 4, 5, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-30 10:50:47'),
('demo-00464-010', 'DEMO-00464-010', 5, 4, 2, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-17 16:42:27'),
('demo-00464-011', 'DEMO-00464-011', 5, 5, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-09-04 16:24:08'),
('demo-00464-012', 'DEMO-00464-012', 4, 3, 4, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-12 17:58:51'),
('demo-00464-013', 'DEMO-00464-013', 5, 4, 5, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-05 17:09:17'),
('demo-00464-014', 'DEMO-00464-014', 5, 3, 3, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-24 17:33:43'),
('demo-00464-015', 'DEMO-00464-015', 5, 3, 4, 4, 5, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-06 11:38:09'),
('demo-00464-016', 'DEMO-00464-016', 5, 3, 5, 3, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-08-18 11:18:02'),
('demo-00464-017', 'DEMO-00464-017', 5, 5, 4, 3, 5, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-24 12:16:19')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00464'
ON CONFLICT DO NOTHING;

-- HMO-00465 · 8 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00465-001', 'DEMO-00465-001', 4, 3, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-01 09:42:30'),
('demo-00465-002', 'DEMO-00465-002', 4, 4, 4, 4, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-23 08:38:25'),
('demo-00465-003', 'DEMO-00465-003', 4, 3, 5, 4, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-14 16:02:07'),
('demo-00465-004', 'DEMO-00465-004', 4, 3, 3, 4, 5, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-10 12:34:05'),
('demo-00465-005', 'DEMO-00465-005', 5, 4, 4, 4, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-03 10:01:20'),
('demo-00465-006', 'DEMO-00465-006', 5, 3, 3, 3, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-03 09:16:34'),
('demo-00465-007', 'DEMO-00465-007', 4, 4, 5, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-10-06 12:33:59'),
('demo-00465-008', 'DEMO-00465-008', 3, 4, 3, 5, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-13 13:37:50')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00465'
ON CONFLICT DO NOTHING;

-- HMO-00466 · 6 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00466-001', 'DEMO-00466-001', 4, 4, 4, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-08-22 13:43:44'),
('demo-00466-002', 'DEMO-00466-002', 5, 5, 4, 4, 5, 'EN_LINEA', '{PLATAFORMA_FALLA,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-17 13:42:22'),
('demo-00466-003', 'DEMO-00466-003', 4, 5, 4, 4, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-18 10:39:38'),
('demo-00466-004', 'DEMO-00466-004', 5, 3, 4, 2, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-15 11:34:59'),
('demo-00466-005', 'DEMO-00466-005', 4, 4, 2, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-21 17:55:56'),
('demo-00466-006', 'DEMO-00466-006', 5, 4, 5, 4, 4, 'PRESENCIAL', '{NINGUNO}', true, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-06-27 15:59:33')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00466'
ON CONFLICT DO NOTHING;

-- HMO-00468 · 18 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00468-001', 'DEMO-00468-001', 4, 3, 4, 5, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-28 16:49:32'),
('demo-00468-002', 'DEMO-00468-002', 5, 3, 3, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-09-11 08:06:30'),
('demo-00468-003', 'DEMO-00468-003', 3, 5, 3, 4, 4, 'EN_LINEA', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-09-01 12:19:49'),
('demo-00468-004', 'DEMO-00468-004', 5, 5, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-06-28 12:29:39'),
('demo-00468-005', 'DEMO-00468-005', 5, 4, 5, 3, 5, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-24 12:52:11'),
('demo-00468-006', 'DEMO-00468-006', 5, 5, 3, 5, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-27 08:11:06'),
('demo-00468-007', 'DEMO-00468-007', 5, 3, 3, 5, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-09-06 16:59:53'),
('demo-00468-008', 'DEMO-00468-008', 4, 3, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-16 14:41:18'),
('demo-00468-009', 'DEMO-00468-009', 5, 3, 5, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-14 11:04:32'),
('demo-00468-010', 'DEMO-00468-010', 4, 4, 3, 5, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-15 12:39:16'),
('demo-00468-011', 'DEMO-00468-011', 4, 3, 4, 3, 5, 'EN_LINEA', '{NINGUNO}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-08-16 12:41:19'),
('demo-00468-012', 'DEMO-00468-012', 3, 3, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-30 15:36:36'),
('demo-00468-013', 'DEMO-00468-013', 5, 3, 4, 4, 4, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-09-26 08:38:19'),
('demo-00468-014', 'DEMO-00468-014', 5, 5, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-28 10:23:48'),
('demo-00468-015', 'DEMO-00468-015', 5, 4, 3, 3, 4, 'TELEFONICO', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-08-29 08:40:26'),
('demo-00468-016', 'DEMO-00468-016', 3, 3, 5, 3, 5, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-05 09:11:37'),
('demo-00468-017', 'DEMO-00468-017', 5, 4, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-06 08:21:52'),
('demo-00468-018', 'DEMO-00468-018', 3, 4, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-27 08:50:19')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00468'
ON CONFLICT DO NOTHING;

-- HMO-00469 · 19 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00469-001', 'DEMO-00469-001', 4, 3, 3, 4, 3, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-08-10 08:48:31'),
('demo-00469-002', 'DEMO-00469-002', 4, 5, 5, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-09-13 08:39:28'),
('demo-00469-003', 'DEMO-00469-003', 5, 4, 5, 4, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-19 13:25:42'),
('demo-00469-004', 'DEMO-00469-004', 4, 4, 4, 3, 4, 'EN_LINEA', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-07-22 10:12:35'),
('demo-00469-005', 'DEMO-00469-005', 4, 5, 4, 4, 4, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-27 11:48:51'),
('demo-00469-006', 'DEMO-00469-006', 4, 4, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-13 12:49:45'),
('demo-00469-007', 'DEMO-00469-007', 5, 5, 5, 5, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-30 12:49:54'),
('demo-00469-008', 'DEMO-00469-008', 5, 4, 3, 3, 5, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-15 08:48:40'),
('demo-00469-009', 'DEMO-00469-009', 5, 3, 5, 4, 3, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-08-05 17:04:42'),
('demo-00469-010', 'DEMO-00469-010', 4, 4, 4, 4, 4, 'TELEFONICO', '{SIN_RESPUESTA,HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-12-03 14:03:53'),
('demo-00469-011', 'DEMO-00469-011', 4, 5, 4, 4, 5, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-09 12:47:55'),
('demo-00469-012', 'DEMO-00469-012', 5, 4, 5, 3, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-08-17 10:19:33'),
('demo-00469-013', 'DEMO-00469-013', 5, 5, 3, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-17 10:24:48'),
('demo-00469-014', 'DEMO-00469-014', 5, 3, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-03 12:50:21'),
('demo-00469-015', 'DEMO-00469-015', 4, 4, 5, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-11 15:18:16'),
('demo-00469-016', 'DEMO-00469-016', 4, 5, 4, 4, 5, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-12-12 13:10:33'),
('demo-00469-017', 'DEMO-00469-017', 5, 4, 5, 4, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-12-09 10:06:45'),
('demo-00469-018', 'DEMO-00469-018', 4, 4, 4, 3, 5, 'TELEFONICO', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-29 16:57:52'),
('demo-00469-019', 'DEMO-00469-019', 5, 4, 4, 5, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-08-28 11:54:43')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00469'
ON CONFLICT DO NOTHING;

-- HMO-00470 · 24 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00470-001', 'DEMO-00470-001', 4, 4, 3, 3, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-20 14:26:22'),
('demo-00470-002', 'DEMO-00470-002', 3, 5, 4, 4, 4, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-30 12:09:49'),
('demo-00470-003', 'DEMO-00470-003', 5, 4, 3, 4, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-14 08:58:58'),
('demo-00470-004', 'DEMO-00470-004', 3, 3, 3, 4, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-13 11:14:04'),
('demo-00470-005', 'DEMO-00470-005', 5, 4, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-16 17:39:51'),
('demo-00470-006', 'DEMO-00470-006', 4, 4, 4, 4, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-25 08:44:02'),
('demo-00470-007', 'DEMO-00470-007', 5, 3, 2, 3, 4, 'EN_LINEA', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-08-09 08:49:37'),
('demo-00470-008', 'DEMO-00470-008', 5, 5, 4, 3, 5, 'TELEFONICO', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-11-10 09:21:11'),
('demo-00470-009', 'DEMO-00470-009', 4, 4, 2, 4, 5, 'EN_LINEA', '{DIFICIL_ENCONTRAR,TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-04 09:27:51'),
('demo-00470-010', 'DEMO-00470-010', 4, 4, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-07-28 13:24:09'),
('demo-00470-011', 'DEMO-00470-011', 3, 4, 3, 4, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-08 12:55:54'),
('demo-00470-012', 'DEMO-00470-012', 5, 3, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-21 13:49:12'),
('demo-00470-013', 'DEMO-00470-013', 4, 3, 4, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-07-19 17:52:01'),
('demo-00470-014', 'DEMO-00470-014', 4, 4, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-07-13 09:57:55'),
('demo-00470-015', 'DEMO-00470-015', 5, 3, 3, 3, 4, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-03 17:32:09'),
('demo-00470-016', 'DEMO-00470-016', 5, 5, 5, 5, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-21 17:13:08'),
('demo-00470-017', 'DEMO-00470-017', 5, 4, 4, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-10-08 15:54:45'),
('demo-00470-018', 'DEMO-00470-018', 5, 5, 4, 3, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-01 12:40:41'),
('demo-00470-019', 'DEMO-00470-019', 5, 5, 3, 5, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-09 10:46:01'),
('demo-00470-020', 'DEMO-00470-020', 5, 4, 3, 3, 4, 'EN_LINEA', '{NINGUNO}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-09-12 10:26:41'),
('demo-00470-021', 'DEMO-00470-021', 4, 5, 4, 4, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-08-06 09:04:09'),
('demo-00470-022', 'DEMO-00470-022', 5, 3, 4, 3, 5, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-23 12:36:32'),
('demo-00470-023', 'DEMO-00470-023', 4, 4, 4, 5, 5, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-28 08:30:33'),
('demo-00470-024', 'DEMO-00470-024', 5, 3, 4, 4, 5, 'PRESENCIAL', '{FILAS_LARGAS,COSTOS_EXCESIVOS}', true, NULL, 'SIN_COMENTARIO', '2026-11-29 09:39:32')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00470'
ON CONFLICT DO NOTHING;

-- HMO-00471 · 22 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00471-001', 'DEMO-00471-001', 4, 3, 4, 2, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-07-03 13:21:46'),
('demo-00471-002', 'DEMO-00471-002', 4, 5, 5, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-11-26 08:54:44'),
('demo-00471-003', 'DEMO-00471-003', 5, 4, 5, 3, 5, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-09 12:26:49'),
('demo-00471-004', 'DEMO-00471-004', 3, 3, 4, 4, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-29 13:00:08'),
('demo-00471-005', 'DEMO-00471-005', 5, 3, 3, 4, 5, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-25 15:01:02'),
('demo-00471-006', 'DEMO-00471-006', 4, 4, 2, 3, 3, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-02 10:33:36'),
('demo-00471-007', 'DEMO-00471-007', 5, 2, 3, 3, 5, 'TELEFONICO', '{COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-21 08:59:26'),
('demo-00471-008', 'DEMO-00471-008', 3, 5, 2, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-01 10:59:59'),
('demo-00471-009', 'DEMO-00471-009', 4, 3, 4, 5, 3, 'EN_LINEA', '{NINGUNO}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-11-03 08:17:58'),
('demo-00471-010', 'DEMO-00471-010', 3, 3, 2, 2, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-08-03 17:56:48'),
('demo-00471-011', 'DEMO-00471-011', 4, 3, 5, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-28 09:43:33'),
('demo-00471-012', 'DEMO-00471-012', 4, 5, 3, 3, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-29 16:08:58'),
('demo-00471-013', 'DEMO-00471-013', 4, 4, 3, 4, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-28 14:49:47'),
('demo-00471-014', 'DEMO-00471-014', 5, 3, 4, 3, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-04 16:34:35'),
('demo-00471-015', 'DEMO-00471-015', 5, 4, 4, 4, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-11 11:34:32'),
('demo-00471-016', 'DEMO-00471-016', 4, 5, 4, 4, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-08-28 17:23:42'),
('demo-00471-017', 'DEMO-00471-017', 5, 3, 4, 4, 4, 'EN_LINEA', '{PLATAFORMA_FALLA}', false, NULL, 'SIN_COMENTARIO', '2026-08-22 11:19:21'),
('demo-00471-018', 'DEMO-00471-018', 4, 4, 5, 3, 5, 'EN_LINEA', '{SIN_RESPUESTA}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-11-18 08:53:11'),
('demo-00471-019', 'DEMO-00471-019', 5, 5, 5, 5, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-19 16:47:32'),
('demo-00471-020', 'DEMO-00471-020', 3, 5, 3, 4, 4, 'TELEFONICO', '{}', true, NULL, 'SIN_COMENTARIO', '2026-10-07 15:34:08'),
('demo-00471-021', 'DEMO-00471-021', 4, 3, 3, 3, 5, 'PRESENCIAL', '{}', true, NULL, 'SIN_COMENTARIO', '2026-11-05 13:13:34'),
('demo-00471-022', 'DEMO-00471-022', 5, 4, 3, 2, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-16 15:12:00')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00471'
ON CONFLICT DO NOTHING;

-- HMO-00474 · 9 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00474-001', 'DEMO-00474-001', 3, 3, 3, 3, 3, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-28 15:38:27'),
('demo-00474-002', 'DEMO-00474-002', 4, 5, 3, 3, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-02 14:09:47'),
('demo-00474-003', 'DEMO-00474-003', 4, 3, 4, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-21 11:34:57'),
('demo-00474-004', 'DEMO-00474-004', 4, 3, 3, 3, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-24 08:01:32'),
('demo-00474-005', 'DEMO-00474-005', 5, 3, 4, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-02 14:48:19'),
('demo-00474-006', 'DEMO-00474-006', 5, 4, 4, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-11 09:39:26'),
('demo-00474-007', 'DEMO-00474-007', 4, 3, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-07-25 11:10:05'),
('demo-00474-008', 'DEMO-00474-008', 5, 4, 3, 3, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-10-05 17:51:56'),
('demo-00474-009', 'DEMO-00474-009', 5, 4, 3, 4, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-20 11:40:42')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00474'
ON CONFLICT DO NOTHING;

-- HMO-00475 · 4 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00475-001', 'DEMO-00475-001', 4, 4, 4, 4, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-19 12:35:38'),
('demo-00475-002', 'DEMO-00475-002', 4, 4, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-13 13:57:14'),
('demo-00475-003', 'DEMO-00475-003', 5, 5, 4, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-11-24 15:01:17'),
('demo-00475-004', 'DEMO-00475-004', 4, 4, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-06-20 17:27:40')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00475'
ON CONFLICT DO NOTHING;

-- HMO-00476 · 6 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00476-001', 'DEMO-00476-001', 4, 5, 3, 2, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-16 11:47:59'),
('demo-00476-002', 'DEMO-00476-002', 5, 3, 5, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-13 11:36:29'),
('demo-00476-003', 'DEMO-00476-003', 3, 4, 4, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-07-20 12:05:12'),
('demo-00476-004', 'DEMO-00476-004', 5, 5, 3, 4, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-02 14:07:44'),
('demo-00476-005', 'DEMO-00476-005', 3, 3, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-18 08:51:03'),
('demo-00476-006', 'DEMO-00476-006', 4, 2, 3, 3, 2, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,SIN_RESPUESTA}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-08-08 16:56:11')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00476'
ON CONFLICT DO NOTHING;

-- HMO-00477 · 19 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00477-001', 'DEMO-00477-001', 5, 5, 4, 3, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-07 17:14:56'),
('demo-00477-002', 'DEMO-00477-002', 5, 3, 5, 4, 4, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-03 08:59:03'),
('demo-00477-003', 'DEMO-00477-003', 4, 4, 5, 5, 4, 'EN_LINEA', '{PLATAFORMA_FALLA}', false, NULL, 'SIN_COMENTARIO', '2026-11-07 14:03:22'),
('demo-00477-004', 'DEMO-00477-004', 4, 4, 4, 4, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-12 08:47:08'),
('demo-00477-005', 'DEMO-00477-005', 4, 5, 4, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-23 15:07:27'),
('demo-00477-006', 'DEMO-00477-006', 5, 3, 5, 5, 4, 'EN_LINEA', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-10-23 17:45:47'),
('demo-00477-007', 'DEMO-00477-007', 4, 4, 4, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-11 14:47:06'),
('demo-00477-008', 'DEMO-00477-008', 4, 5, 4, 4, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-15 12:52:21'),
('demo-00477-009', 'DEMO-00477-009', 3, 3, 3, 2, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-02 08:01:48'),
('demo-00477-010', 'DEMO-00477-010', 3, 2, 3, 4, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-30 12:13:17'),
('demo-00477-011', 'DEMO-00477-011', 5, 3, 4, 4, 5, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-31 15:48:38'),
('demo-00477-012', 'DEMO-00477-012', 5, 5, 3, 3, 5, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-12 17:42:52'),
('demo-00477-013', 'DEMO-00477-013', 4, 3, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-22 11:19:31'),
('demo-00477-014', 'DEMO-00477-014', 5, 4, 4, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-08-17 13:04:42'),
('demo-00477-015', 'DEMO-00477-015', 5, 4, 3, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-13 09:00:24'),
('demo-00477-016', 'DEMO-00477-016', 5, 4, 5, 4, 4, 'EN_LINEA', '{NINGUNO}', true, NULL, 'SIN_COMENTARIO', '2026-07-29 10:37:51'),
('demo-00477-017', 'DEMO-00477-017', 5, 3, 5, 3, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-09 11:22:32'),
('demo-00477-018', 'DEMO-00477-018', 5, 4, 4, 5, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-12 11:49:17'),
('demo-00477-019', 'DEMO-00477-019', 5, 3, 3, 3, 5, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-21 09:41:00')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00477'
ON CONFLICT DO NOTHING;

-- HMO-00478 · 2 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00478-001', 'DEMO-00478-001', 3, 4, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-29 17:27:31'),
('demo-00478-002', 'DEMO-00478-002', 3, 4, 2, 2, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-17 09:57:22')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00478'
ON CONFLICT DO NOTHING;

-- HMO-00479 · 21 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00479-001', 'DEMO-00479-001', 5, 4, 3, 2, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-11-25 17:36:45'),
('demo-00479-002', 'DEMO-00479-002', 4, 3, 4, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-04 10:18:10'),
('demo-00479-003', 'DEMO-00479-003', 3, 4, 4, 4, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-08-02 12:07:08'),
('demo-00479-004', 'DEMO-00479-004', 3, 4, 3, 2, 3, 'EN_LINEA', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-24 17:06:41'),
('demo-00479-005', 'DEMO-00479-005', 4, 4, 2, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-29 08:57:32'),
('demo-00479-006', 'DEMO-00479-006', 4, 4, 4, 3, 3, 'TELEFONICO', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-02 10:34:48'),
('demo-00479-007', 'DEMO-00479-007', 5, 4, 2, 3, 4, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-09-21 17:49:11'),
('demo-00479-008', 'DEMO-00479-008', 5, 4, 4, 3, 3, 'EN_LINEA', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-06 15:35:58'),
('demo-00479-009', 'DEMO-00479-009', 4, 3, 5, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-10-27 16:33:26'),
('demo-00479-010', 'DEMO-00479-010', 3, 4, 4, 2, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-23 15:27:56'),
('demo-00479-011', 'DEMO-00479-011', 5, 4, 3, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-04 08:17:23'),
('demo-00479-012', 'DEMO-00479-012', 3, 3, 3, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-25 16:24:13'),
('demo-00479-013', 'DEMO-00479-013', 4, 3, 4, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-08 11:31:26'),
('demo-00479-014', 'DEMO-00479-014', 5, 4, 4, 3, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-09-28 15:06:41'),
('demo-00479-015', 'DEMO-00479-015', 3, 4, 3, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-04 17:28:51'),
('demo-00479-016', 'DEMO-00479-016', 3, 4, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-08 12:04:30'),
('demo-00479-017', 'DEMO-00479-017', 4, 3, 2, 4, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-25 17:43:12'),
('demo-00479-018', 'DEMO-00479-018', 4, 3, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-18 08:19:39'),
('demo-00479-019', 'DEMO-00479-019', 5, 2, 3, 3, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-01 15:17:41'),
('demo-00479-020', 'DEMO-00479-020', 3, 4, 3, 4, 5, 'EN_LINEA', '{PLATAFORMA_FALLA,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-11-20 17:26:34'),
('demo-00479-021', 'DEMO-00479-021', 4, 4, 3, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-09-02 12:15:07')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00479'
ON CONFLICT DO NOTHING;

-- HMO-00481 · 18 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00481-001', 'DEMO-00481-001', 4, 3, 2, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-30 17:17:48'),
('demo-00481-002', 'DEMO-00481-002', 3, 3, 2, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-17 16:57:36'),
('demo-00481-003', 'DEMO-00481-003', 3, 3, 3, 2, 4, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-21 12:54:51'),
('demo-00481-004', 'DEMO-00481-004', 3, 4, 4, 4, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-11-19 16:59:32'),
('demo-00481-005', 'DEMO-00481-005', 3, 2, 2, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-06-29 14:03:15'),
('demo-00481-006', 'DEMO-00481-006', 3, 3, 2, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-26 15:57:53'),
('demo-00481-007', 'DEMO-00481-007', 3, 2, 3, 1, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-22 09:58:53'),
('demo-00481-008', 'DEMO-00481-008', 3, 4, 3, 4, 4, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-16 09:24:46'),
('demo-00481-009', 'DEMO-00481-009', 3, 3, 3, 2, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-12 12:05:31'),
('demo-00481-010', 'DEMO-00481-010', 4, 2, 2, 2, 4, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-07 12:52:23'),
('demo-00481-011', 'DEMO-00481-011', 3, 3, 4, 3, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-15 11:13:54'),
('demo-00481-012', 'DEMO-00481-012', 3, 3, 3, 2, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR,TUVO_QUE_IR_EN_PERSONA}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-12-10 14:22:24'),
('demo-00481-013', 'DEMO-00481-013', 4, 3, 2, 3, 4, 'TELEFONICO', '{COSTOS_EXCESIVOS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-07-28 17:47:28'),
('demo-00481-014', 'DEMO-00481-014', 4, 4, 3, 3, 3, 'TELEFONICO', '{HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-31 10:58:05'),
('demo-00481-015', 'DEMO-00481-015', 5, 4, 4, 4, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-29 17:36:18'),
('demo-00481-016', 'DEMO-00481-016', 3, 2, 2, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-02 08:31:40'),
('demo-00481-017', 'DEMO-00481-017', 4, 4, 2, 4, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-14 13:32:28'),
('demo-00481-018', 'DEMO-00481-018', 3, 2, 4, 3, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-18 11:04:58')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00481'
ON CONFLICT DO NOTHING;

-- HMO-00482 · 17 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00482-001', 'DEMO-00482-001', 4, 4, 3, 2, 4, 'EN_LINEA', '{SIN_RESPUESTA,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-23 14:31:44'),
('demo-00482-002', 'DEMO-00482-002', 2, 3, 3, 3, 2, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-09-09 11:40:33'),
('demo-00482-003', 'DEMO-00482-003', 4, 3, 3, 3, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-08 10:14:35'),
('demo-00482-004', 'DEMO-00482-004', 4, 3, 4, 2, 3, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-09-24 11:01:35'),
('demo-00482-005', 'DEMO-00482-005', 4, 4, 3, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-20 12:43:37'),
('demo-00482-006', 'DEMO-00482-006', 3, 3, 3, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-07 15:45:37'),
('demo-00482-007', 'DEMO-00482-007', 4, 4, 3, 2, 2, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-11-12 11:37:38'),
('demo-00482-008', 'DEMO-00482-008', 5, 3, 4, 3, 3, 'TELEFONICO', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-10-21 17:01:14'),
('demo-00482-009', 'DEMO-00482-009', 3, 2, 3, 2, 3, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-09-23 13:18:01'),
('demo-00482-010', 'DEMO-00482-010', 4, 4, 2, 3, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-25 14:08:27'),
('demo-00482-011', 'DEMO-00482-011', 4, 3, 3, 2, 2, 'EN_LINEA', '{DIFICIL_ENCONTRAR}', false, NULL, 'SIN_COMENTARIO', '2026-06-19 16:42:43'),
('demo-00482-012', 'DEMO-00482-012', 3, 3, 2, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-27 14:12:08'),
('demo-00482-013', 'DEMO-00482-013', 2, 2, 4, 2, 3, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA}', true, NULL, 'SIN_COMENTARIO', '2026-09-29 12:56:36'),
('demo-00482-014', 'DEMO-00482-014', 4, 4, 2, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-28 17:31:42'),
('demo-00482-015', 'DEMO-00482-015', 4, 3, 3, 4, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-10-01 10:26:46'),
('demo-00482-016', 'DEMO-00482-016', 4, 4, 3, 4, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-10-14 11:27:08'),
('demo-00482-017', 'DEMO-00482-017', 5, 2, 4, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-12-15 12:49:58')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00482'
ON CONFLICT DO NOTHING;

-- HMO-00483 · 16 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00483-001', 'DEMO-00483-001', 4, 3, 4, 3, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-20 16:57:05'),
('demo-00483-002', 'DEMO-00483-002', 4, 4, 3, 2, 5, 'PRESENCIAL', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-11-13 11:41:44'),
('demo-00483-003', 'DEMO-00483-003', 5, 3, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-09-10 17:47:54'),
('demo-00483-004', 'DEMO-00483-004', 5, 3, 3, 5, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-15 17:40:55'),
('demo-00483-005', 'DEMO-00483-005', 5, 4, 4, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-28 15:00:04'),
('demo-00483-006', 'DEMO-00483-006', 4, 3, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-08-29 09:07:50'),
('demo-00483-007', 'DEMO-00483-007', 4, 3, 2, 4, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-07-12 15:51:31'),
('demo-00483-008', 'DEMO-00483-008', 3, 4, 2, 4, 5, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-10-17 17:02:49'),
('demo-00483-009', 'DEMO-00483-009', 4, 3, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-07-28 09:01:26'),
('demo-00483-010', 'DEMO-00483-010', 4, 5, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-27 10:52:27'),
('demo-00483-011', 'DEMO-00483-011', 4, 4, 3, 3, 4, 'TELEFONICO', '{NO_CONTESTARON,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-10-24 13:38:08'),
('demo-00483-012', 'DEMO-00483-012', 4, 3, 4, 4, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-19 14:29:32'),
('demo-00483-013', 'DEMO-00483-013', 4, 3, 3, 3, 5, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-09-05 15:18:26'),
('demo-00483-014', 'DEMO-00483-014', 4, 3, 3, 2, 3, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-17 17:38:04'),
('demo-00483-015', 'DEMO-00483-015', 3, 4, 2, 4, 5, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-14 15:04:34'),
('demo-00483-016', 'DEMO-00483-016', 4, 3, 2, 4, 5, 'PRESENCIAL', '{NINGUNO}', true, NULL, 'SIN_COMENTARIO', '2026-11-08 15:51:36')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00483'
ON CONFLICT DO NOTHING;

-- HMO-00484 · 21 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00484-001', 'DEMO-00484-001', 3, 5, 3, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-19 11:37:16'),
('demo-00484-002', 'DEMO-00484-002', 4, 3, 4, 2, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-21 13:12:48'),
('demo-00484-003', 'DEMO-00484-003', 5, 3, 4, 4, 4, 'EN_LINEA', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-11-07 12:18:49'),
('demo-00484-004', 'DEMO-00484-004', 4, 3, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-08 13:18:37'),
('demo-00484-005', 'DEMO-00484-005', 4, 4, 3, 3, 4, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-03 17:59:59'),
('demo-00484-006', 'DEMO-00484-006', 5, 5, 3, 3, 4, 'EN_LINEA', '{}', true, NULL, 'SIN_COMENTARIO', '2026-11-17 12:32:51'),
('demo-00484-007', 'DEMO-00484-007', 3, 4, 3, 2, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-16 09:05:10'),
('demo-00484-008', 'DEMO-00484-008', 5, 3, 4, 3, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-27 17:44:59'),
('demo-00484-009', 'DEMO-00484-009', 3, 4, 3, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-04 13:32:11'),
('demo-00484-010', 'DEMO-00484-010', 4, 4, 3, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-29 17:31:00'),
('demo-00484-011', 'DEMO-00484-011', 4, 3, 3, 2, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-19 14:27:21'),
('demo-00484-012', 'DEMO-00484-012', 4, 3, 3, 3, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-26 12:23:33'),
('demo-00484-013', 'DEMO-00484-013', 5, 4, 3, 4, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-12-04 08:18:10'),
('demo-00484-014', 'DEMO-00484-014', 4, 4, 3, 4, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR,SIN_RESPUESTA,REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-07-01 12:21:00'),
('demo-00484-015', 'DEMO-00484-015', 4, 4, 4, 3, 5, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-01 11:18:29'),
('demo-00484-016', 'DEMO-00484-016', 5, 4, 4, 3, 5, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-07-20 14:59:47'),
('demo-00484-017', 'DEMO-00484-017', 5, 3, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-20 09:50:30'),
('demo-00484-018', 'DEMO-00484-018', 4, 3, 4, 4, 5, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-10 17:17:17'),
('demo-00484-019', 'DEMO-00484-019', 4, 4, 5, 4, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-21 17:35:00'),
('demo-00484-020', 'DEMO-00484-020', 4, 4, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-26 15:08:14'),
('demo-00484-021', 'DEMO-00484-021', 5, 4, 3, 2, 4, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-05 09:04:06')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00484'
ON CONFLICT DO NOTHING;

-- HMO-00485 · 13 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00485-001', 'DEMO-00485-001', 4, 4, 3, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-31 11:48:01'),
('demo-00485-002', 'DEMO-00485-002', 5, 3, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-10-18 14:38:42'),
('demo-00485-003', 'DEMO-00485-003', 4, 3, 4, 2, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-29 14:18:18'),
('demo-00485-004', 'DEMO-00485-004', 3, 3, 4, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-13 10:47:24'),
('demo-00485-005', 'DEMO-00485-005', 4, 3, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-11-13 14:54:02'),
('demo-00485-006', 'DEMO-00485-006', 4, 4, 2, 2, 3, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-09-16 11:44:48'),
('demo-00485-007', 'DEMO-00485-007', 3, 3, 2, 3, 2, 'TELEFONICO', '{NINGUNO}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-09-29 13:26:06'),
('demo-00485-008', 'DEMO-00485-008', 4, 3, 4, 3, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-03 16:27:48'),
('demo-00485-009', 'DEMO-00485-009', 3, 4, 2, 3, 2, 'PRESENCIAL', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-08-27 16:49:48'),
('demo-00485-010', 'DEMO-00485-010', 3, 4, 2, 3, 4, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-08 10:54:55'),
('demo-00485-011', 'DEMO-00485-011', 4, 3, 2, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-06 11:45:42'),
('demo-00485-012', 'DEMO-00485-012', 4, 4, 3, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-22 14:45:16'),
('demo-00485-013', 'DEMO-00485-013', 3, 3, 3, 3, 4, 'TELEFONICO', '{SIN_RESPUESTA}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-09-09 14:52:35')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00485'
ON CONFLICT DO NOTHING;

-- HMO-00486 · 19 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00486-001', 'DEMO-00486-001', 4, 3, 3, 2, 3, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-09-11 09:01:55'),
('demo-00486-002', 'DEMO-00486-002', 3, 2, 3, 2, 3, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-17 09:07:39'),
('demo-00486-003', 'DEMO-00486-003', 3, 4, 3, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-11-19 17:53:24'),
('demo-00486-004', 'DEMO-00486-004', 2, 4, 3, 4, 3, 'EN_LINEA', '{PLATAFORMA_FALLA}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-08-29 09:34:22'),
('demo-00486-005', 'DEMO-00486-005', 4, 2, 2, 3, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', true, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-08-02 12:20:34'),
('demo-00486-006', 'DEMO-00486-006', 3, 4, 2, 1, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-13 14:32:11'),
('demo-00486-007', 'DEMO-00486-007', 4, 2, 3, 2, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-08-29 13:30:08'),
('demo-00486-008', 'DEMO-00486-008', 2, 3, 3, 2, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-03 15:58:52'),
('demo-00486-009', 'DEMO-00486-009', 4, 2, 2, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-07 09:10:01'),
('demo-00486-010', 'DEMO-00486-010', 4, 4, 2, 3, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-11-28 17:51:33'),
('demo-00486-011', 'DEMO-00486-011', 4, 3, 3, 4, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-07-01 17:26:08'),
('demo-00486-012', 'DEMO-00486-012', 3, 2, 3, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-23 10:08:39'),
('demo-00486-013', 'DEMO-00486-013', 4, 3, 1, 3, 4, 'TELEFONICO', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-08-18 08:31:15'),
('demo-00486-014', 'DEMO-00486-014', 4, 4, 3, 1, 2, 'EN_LINEA', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-31 14:06:37'),
('demo-00486-015', 'DEMO-00486-015', 3, 3, 2, 2, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-23 08:17:21'),
('demo-00486-016', 'DEMO-00486-016', 4, 4, 3, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-14 11:01:02'),
('demo-00486-017', 'DEMO-00486-017', 4, 2, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-10-25 17:19:14'),
('demo-00486-018', 'DEMO-00486-018', 4, 4, 4, 1, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-05 17:59:07'),
('demo-00486-019', 'DEMO-00486-019', 3, 2, 3, 2, 2, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-17 11:48:43')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00486'
ON CONFLICT DO NOTHING;

-- HMO-00487 · 19 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00487-001', 'DEMO-00487-001', 3, 4, 4, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-04 16:57:41'),
('demo-00487-002', 'DEMO-00487-002', 3, 3, 4, 3, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-22 10:42:13'),
('demo-00487-003', 'DEMO-00487-003', 4, 3, 2, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-17 08:24:53'),
('demo-00487-004', 'DEMO-00487-004', 4, 2, 3, 2, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-24 09:48:42'),
('demo-00487-005', 'DEMO-00487-005', 3, 3, 3, 3, 5, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-27 11:28:31'),
('demo-00487-006', 'DEMO-00487-006', 3, 3, 3, 2, 3, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-07-05 09:54:28'),
('demo-00487-007', 'DEMO-00487-007', 4, 4, 3, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-08-05 14:36:02'),
('demo-00487-008', 'DEMO-00487-008', 4, 4, 2, 3, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-12 11:33:04'),
('demo-00487-009', 'DEMO-00487-009', 4, 2, 3, 4, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-07 12:10:40'),
('demo-00487-010', 'DEMO-00487-010', 3, 3, 2, 2, 4, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-08-12 11:55:12'),
('demo-00487-011', 'DEMO-00487-011', 4, 3, 2, 3, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-11-02 08:17:06'),
('demo-00487-012', 'DEMO-00487-012', 4, 3, 4, 2, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-29 09:02:31'),
('demo-00487-013', 'DEMO-00487-013', 2, 3, 4, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-26 12:39:22'),
('demo-00487-014', 'DEMO-00487-014', 5, 4, 3, 3, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-11-20 08:38:22'),
('demo-00487-015', 'DEMO-00487-015', 5, 2, 4, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-09-07 16:28:02'),
('demo-00487-016', 'DEMO-00487-016', 4, 4, 4, 4, 4, 'TELEFONICO', '{NO_CONTESTARON,SIN_RESPUESTA,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-12-11 11:02:06'),
('demo-00487-017', 'DEMO-00487-017', 4, 3, 4, 4, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-02 17:11:26'),
('demo-00487-018', 'DEMO-00487-018', 3, 4, 3, 3, 4, 'EN_LINEA', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-08-25 14:14:09'),
('demo-00487-019', 'DEMO-00487-019', 3, 2, 3, 2, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-11 17:22:12')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00487'
ON CONFLICT DO NOTHING;

-- HMO-00489 · 16 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00489-001', 'DEMO-00489-001', 4, 2, 3, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-08-14 08:32:26'),
('demo-00489-002', 'DEMO-00489-002', 4, 3, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-09 12:16:51'),
('demo-00489-003', 'DEMO-00489-003', 3, 4, 4, 4, 5, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-11 14:46:51'),
('demo-00489-004', 'DEMO-00489-004', 3, 3, 2, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-21 12:23:31'),
('demo-00489-005', 'DEMO-00489-005', 5, 4, 3, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-22 08:10:08'),
('demo-00489-006', 'DEMO-00489-006', 4, 3, 4, 3, 5, 'EN_LINEA', '{DIFICIL_ENCONTRAR,TUVO_QUE_IR_EN_PERSONA}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-12-11 12:50:19'),
('demo-00489-007', 'DEMO-00489-007', 3, 3, 3, 3, 5, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-11-16 10:13:25'),
('demo-00489-008', 'DEMO-00489-008', 3, 3, 2, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-09-24 13:11:16'),
('demo-00489-009', 'DEMO-00489-009', 3, 3, 3, 4, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-11-20 15:28:48'),
('demo-00489-010', 'DEMO-00489-010', 4, 3, 2, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-20 13:05:23'),
('demo-00489-011', 'DEMO-00489-011', 3, 5, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-24 15:34:43'),
('demo-00489-012', 'DEMO-00489-012', 5, 4, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-02 14:39:42'),
('demo-00489-013', 'DEMO-00489-013', 4, 3, 3, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-12 12:49:39'),
('demo-00489-014', 'DEMO-00489-014', 3, 3, 3, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-04 15:02:12'),
('demo-00489-015', 'DEMO-00489-015', 3, 2, 3, 2, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-24 13:19:20'),
('demo-00489-016', 'DEMO-00489-016', 4, 3, 2, 3, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-03 12:16:55')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00489'
ON CONFLICT DO NOTHING;

-- HMO-00490 · 20 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00490-001', 'DEMO-00490-001', 5, 4, 4, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-07-30 11:05:47'),
('demo-00490-002', 'DEMO-00490-002', 4, 2, 2, 2, 3, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-08 17:33:49'),
('demo-00490-003', 'DEMO-00490-003', 3, 4, 4, 2, 4, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-10-23 13:13:10'),
('demo-00490-004', 'DEMO-00490-004', 3, 3, 4, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-09-09 15:39:31'),
('demo-00490-005', 'DEMO-00490-005', 4, 4, 4, 3, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-26 15:56:58'),
('demo-00490-006', 'DEMO-00490-006', 5, 4, 4, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-25 10:12:43'),
('demo-00490-007', 'DEMO-00490-007', 3, 4, 5, 4, 4, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-12-07 16:33:58'),
('demo-00490-008', 'DEMO-00490-008', 3, 4, 3, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-17 09:24:26'),
('demo-00490-009', 'DEMO-00490-009', 5, 4, 2, 4, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-10 10:04:04'),
('demo-00490-010', 'DEMO-00490-010', 5, 3, 4, 3, 5, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-23 09:29:58'),
('demo-00490-011', 'DEMO-00490-011', 3, 3, 4, 3, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-09-25 09:20:22'),
('demo-00490-012', 'DEMO-00490-012', 5, 5, 3, 3, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-11-16 08:33:07'),
('demo-00490-013', 'DEMO-00490-013', 4, 2, 2, 3, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-22 15:09:44'),
('demo-00490-014', 'DEMO-00490-014', 4, 2, 4, 3, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-01 17:39:25'),
('demo-00490-015', 'DEMO-00490-015', 3, 2, 2, 4, 4, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-06-24 09:42:04'),
('demo-00490-016', 'DEMO-00490-016', 3, 4, 3, 4, 5, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-17 09:56:37'),
('demo-00490-017', 'DEMO-00490-017', 3, 5, 3, 4, 4, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-11-03 17:49:25'),
('demo-00490-018', 'DEMO-00490-018', 3, 3, 3, 3, 4, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-08-27 16:44:54'),
('demo-00490-019', 'DEMO-00490-019', 3, 3, 4, 4, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-21 08:55:20'),
('demo-00490-020', 'DEMO-00490-020', 4, 3, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-17 09:59:00')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00490'
ON CONFLICT DO NOTHING;

-- HMO-00491 · 21 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00491-001', 'DEMO-00491-001', 4, 3, 3, 2, 2, 'TELEFONICO', '{NO_CONTESTARON}', false, NULL, 'SIN_COMENTARIO', '2026-06-21 15:12:52'),
('demo-00491-002', 'DEMO-00491-002', 3, 4, 4, 3, 2, 'PRESENCIAL', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-07-09 10:07:43'),
('demo-00491-003', 'DEMO-00491-003', 3, 2, 4, 4, 5, 'EN_LINEA', '{DIFICIL_ENCONTRAR,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-13 15:51:52'),
('demo-00491-004', 'DEMO-00491-004', 4, 3, 4, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-06 08:49:19'),
('demo-00491-005', 'DEMO-00491-005', 3, 2, 3, 2, 4, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-08-21 15:48:15'),
('demo-00491-006', 'DEMO-00491-006', 4, 5, 4, 3, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-21 16:23:17'),
('demo-00491-007', 'DEMO-00491-007', 4, 4, 4, 3, 3, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-16 12:40:30'),
('demo-00491-008', 'DEMO-00491-008', 5, 4, 3, 3, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-03 14:53:21'),
('demo-00491-009', 'DEMO-00491-009', 4, 4, 3, 2, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-29 14:15:17'),
('demo-00491-010', 'DEMO-00491-010', 5, 4, 3, 3, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-26 09:57:51'),
('demo-00491-011', 'DEMO-00491-011', 3, 4, 3, 4, 4, 'EN_LINEA', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-02 13:00:19'),
('demo-00491-012', 'DEMO-00491-012', 5, 3, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-31 17:48:51'),
('demo-00491-013', 'DEMO-00491-013', 3, 4, 3, 4, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-09 11:24:42'),
('demo-00491-014', 'DEMO-00491-014', 5, 3, 4, 4, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-22 12:34:39'),
('demo-00491-015', 'DEMO-00491-015', 3, 4, 2, 3, 4, 'EN_LINEA', '{NINGUNO}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-07-11 08:42:32'),
('demo-00491-016', 'DEMO-00491-016', 3, 4, 5, 3, 5, 'EN_LINEA', '{PLATAFORMA_FALLA,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-06 12:44:39'),
('demo-00491-017', 'DEMO-00491-017', 3, 4, 3, 4, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-18 09:28:29'),
('demo-00491-018', 'DEMO-00491-018', 3, 4, 3, 3, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-03 10:00:39'),
('demo-00491-019', 'DEMO-00491-019', 4, 3, 3, 2, 2, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-07-12 12:35:11'),
('demo-00491-020', 'DEMO-00491-020', 4, 3, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-06-23 16:52:16'),
('demo-00491-021', 'DEMO-00491-021', 4, 3, 2, 4, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-11 11:37:46')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00491'
ON CONFLICT DO NOTHING;

-- HMO-00492 · 25 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00492-001', 'DEMO-00492-001', 3, 3, 3, 4, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-20 12:25:34'),
('demo-00492-002', 'DEMO-00492-002', 5, 4, 4, 2, 5, 'TELEFONICO', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-08-01 14:14:53'),
('demo-00492-003', 'DEMO-00492-003', 3, 3, 3, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-03 14:11:56'),
('demo-00492-004', 'DEMO-00492-004', 4, 5, 5, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-28 13:57:19'),
('demo-00492-005', 'DEMO-00492-005', 5, 3, 3, 3, 5, 'TELEFONICO', '{HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-10 17:34:46'),
('demo-00492-006', 'DEMO-00492-006', 4, 5, 3, 4, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-29 16:49:44'),
('demo-00492-007', 'DEMO-00492-007', 3, 3, 3, 4, 5, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-16 08:34:17'),
('demo-00492-008', 'DEMO-00492-008', 4, 3, 5, 4, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR,SIN_RESPUESTA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-12-07 13:18:02'),
('demo-00492-009', 'DEMO-00492-009', 4, 3, 4, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-17 09:09:39'),
('demo-00492-010', 'DEMO-00492-010', 4, 3, 2, 3, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-27 12:54:37'),
('demo-00492-011', 'DEMO-00492-011', 5, 4, 4, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-10-25 09:13:15'),
('demo-00492-012', 'DEMO-00492-012', 5, 3, 5, 4, 5, 'TELEFONICO', '{SIN_RESPUESTA,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-10-05 12:00:17'),
('demo-00492-013', 'DEMO-00492-013', 4, 4, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-07-22 16:02:57'),
('demo-00492-014', 'DEMO-00492-014', 3, 4, 4, 4, 5, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-02 11:45:33'),
('demo-00492-015', 'DEMO-00492-015', 5, 3, 5, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-10-05 12:32:22'),
('demo-00492-016', 'DEMO-00492-016', 4, 3, 3, 3, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-23 11:55:24'),
('demo-00492-017', 'DEMO-00492-017', 4, 4, 3, 5, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-20 15:28:51'),
('demo-00492-018', 'DEMO-00492-018', 4, 3, 4, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-03 10:31:57'),
('demo-00492-019', 'DEMO-00492-019', 3, 5, 4, 4, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-08-04 15:00:27'),
('demo-00492-020', 'DEMO-00492-020', 4, 3, 3, 3, 4, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-24 09:39:35'),
('demo-00492-021', 'DEMO-00492-021', 5, 4, 3, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-10-07 09:07:24'),
('demo-00492-022', 'DEMO-00492-022', 3, 4, 4, 3, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-30 11:35:29'),
('demo-00492-023', 'DEMO-00492-023', 4, 3, 5, 3, 5, 'EN_LINEA', '{DIFICIL_ENCONTRAR}', false, NULL, 'SIN_COMENTARIO', '2026-09-12 14:40:08'),
('demo-00492-024', 'DEMO-00492-024', 5, 5, 3, 2, 5, 'TELEFONICO', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-11-14 14:25:56'),
('demo-00492-025', 'DEMO-00492-025', 4, 4, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-30 16:09:53')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00492'
ON CONFLICT DO NOTHING;

-- HMO-00493 · 3 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00493-001', 'DEMO-00493-001', 3, 4, 4, 3, 5, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-07 17:17:05'),
('demo-00493-002', 'DEMO-00493-002', 4, 3, 3, 3, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-08 13:37:04'),
('demo-00493-003', 'DEMO-00493-003', 3, 2, 3, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-25 09:25:20')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00493'
ON CONFLICT DO NOTHING;

-- HMO-00494 · 2 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00494-001', 'DEMO-00494-001', 4, 4, 3, 3, 4, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-01 15:04:58'),
('demo-00494-002', 'DEMO-00494-002', 5, 3, 5, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-11 10:52:38')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00494'
ON CONFLICT DO NOTHING;

-- HMO-00495 · 7 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00495-001', 'DEMO-00495-001', 3, 2, 4, 4, 5, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-27 16:11:15'),
('demo-00495-002', 'DEMO-00495-002', 5, 3, 3, 2, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-14 13:53:34'),
('demo-00495-003', 'DEMO-00495-003', 5, 4, 2, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-07-22 10:38:04'),
('demo-00495-004', 'DEMO-00495-004', 5, 4, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-07-23 14:29:09'),
('demo-00495-005', 'DEMO-00495-005', 4, 3, 2, 4, 2, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-07-17 17:05:17'),
('demo-00495-006', 'DEMO-00495-006', 5, 4, 2, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-04 17:59:24'),
('demo-00495-007', 'DEMO-00495-007', 4, 2, 2, 2, 2, 'TELEFONICO', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-23 12:21:02')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00495'
ON CONFLICT DO NOTHING;

-- HMO-00496 · 21 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00496-001', 'DEMO-00496-001', 3, 4, 2, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-07-18 16:00:53'),
('demo-00496-002', 'DEMO-00496-002', 4, 3, 2, 4, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-08-16 14:01:24'),
('demo-00496-003', 'DEMO-00496-003', 5, 2, 4, 2, 4, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-29 13:31:20'),
('demo-00496-004', 'DEMO-00496-004', 3, 5, 4, 4, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR}', false, NULL, 'SIN_COMENTARIO', '2026-10-18 10:32:25'),
('demo-00496-005', 'DEMO-00496-005', 4, 3, 5, 3, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-20 09:36:34'),
('demo-00496-006', 'DEMO-00496-006', 4, 4, 4, 2, 5, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-13 10:30:22'),
('demo-00496-007', 'DEMO-00496-007', 5, 4, 4, 3, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-21 08:53:32'),
('demo-00496-008', 'DEMO-00496-008', 3, 3, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-27 14:55:24'),
('demo-00496-009', 'DEMO-00496-009', 2, 4, 3, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-08 08:52:22'),
('demo-00496-010', 'DEMO-00496-010', 5, 4, 2, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-18 16:37:10'),
('demo-00496-011', 'DEMO-00496-011', 4, 4, 4, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', true, NULL, 'SIN_COMENTARIO', '2026-09-16 15:36:52'),
('demo-00496-012', 'DEMO-00496-012', 3, 4, 3, 3, 3, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-12-03 14:52:46'),
('demo-00496-013', 'DEMO-00496-013', 5, 4, 4, 4, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-22 12:19:50'),
('demo-00496-014', 'DEMO-00496-014', 5, 4, 4, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-07 10:25:05'),
('demo-00496-015', 'DEMO-00496-015', 3, 5, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-22 09:52:07'),
('demo-00496-016', 'DEMO-00496-016', 4, 4, 2, 2, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-03 09:57:49'),
('demo-00496-017', 'DEMO-00496-017', 4, 3, 3, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-07-21 15:15:03'),
('demo-00496-018', 'DEMO-00496-018', 5, 4, 3, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-17 12:53:36'),
('demo-00496-019', 'DEMO-00496-019', 5, 3, 4, 3, 5, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-21 14:16:02'),
('demo-00496-020', 'DEMO-00496-020', 5, 3, 3, 4, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-12 14:49:45'),
('demo-00496-021', 'DEMO-00496-021', 4, 2, 2, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-22 11:07:44')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00496'
ON CONFLICT DO NOTHING;

-- HMO-00497 · 8 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00497-001', 'DEMO-00497-001', 5, 4, 4, 4, 4, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-01 08:25:51'),
('demo-00497-002', 'DEMO-00497-002', 4, 3, 3, 3, 4, 'EN_LINEA', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-07-07 15:05:33'),
('demo-00497-003', 'DEMO-00497-003', 3, 3, 4, 4, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-06 12:53:20'),
('demo-00497-004', 'DEMO-00497-004', 4, 3, 3, 4, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-10-05 08:45:24'),
('demo-00497-005', 'DEMO-00497-005', 3, 4, 3, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-09-12 15:10:23'),
('demo-00497-006', 'DEMO-00497-006', 3, 3, 4, 4, 5, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-12-13 17:59:50'),
('demo-00497-007', 'DEMO-00497-007', 3, 3, 4, 3, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-20 11:45:37'),
('demo-00497-008', 'DEMO-00497-008', 5, 3, 2, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-12-01 09:11:46')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00497'
ON CONFLICT DO NOTHING;

-- HMO-00498 · 12 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00498-001', 'DEMO-00498-001', 3, 3, 1, 2, 4, 'TELEFONICO', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-06-27 15:32:28'),
('demo-00498-002', 'DEMO-00498-002', 3, 3, 4, 4, 3, 'TELEFONICO', '{NO_CONTESTARON,SIN_RESPUESTA,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-07-12 14:56:51'),
('demo-00498-003', 'DEMO-00498-003', 3, 3, 2, 3, 3, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-12 14:13:11'),
('demo-00498-004', 'DEMO-00498-004', 5, 4, 2, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-12-06 15:02:10'),
('demo-00498-005', 'DEMO-00498-005', 5, 4, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-29 14:37:22'),
('demo-00498-006', 'DEMO-00498-006', 5, 2, 3, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-06 09:19:42'),
('demo-00498-007', 'DEMO-00498-007', 4, 3, 2, 3, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-14 12:54:16'),
('demo-00498-008', 'DEMO-00498-008', 4, 3, 3, 3, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-26 09:12:03'),
('demo-00498-009', 'DEMO-00498-009', 4, 3, 4, 4, 5, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-11 10:10:22'),
('demo-00498-010', 'DEMO-00498-010', 3, 4, 3, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-05 09:35:38'),
('demo-00498-011', 'DEMO-00498-011', 3, 4, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-06-24 08:11:06'),
('demo-00498-012', 'DEMO-00498-012', 4, 3, 2, 4, 4, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-11-23 08:39:48')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00498'
ON CONFLICT DO NOTHING;

-- HMO-00502 · 7 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00502-001', 'DEMO-00502-001', 4, 4, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-24 08:19:46'),
('demo-00502-002', 'DEMO-00502-002', 5, 4, 4, 3, 4, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-16 12:06:23'),
('demo-00502-003', 'DEMO-00502-003', 4, 5, 4, 3, 5, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-09-24 13:04:59'),
('demo-00502-004', 'DEMO-00502-004', 4, 3, 4, 3, 5, 'TELEFONICO', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-20 10:28:52'),
('demo-00502-005', 'DEMO-00502-005', 4, 3, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-28 10:06:13'),
('demo-00502-006', 'DEMO-00502-006', 4, 5, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-12-08 15:34:32'),
('demo-00502-007', 'DEMO-00502-007', 4, 3, 3, 5, 5, 'EN_LINEA', '{DIFICIL_ENCONTRAR,SIN_RESPUESTA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-02 11:06:56')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00502'
ON CONFLICT DO NOTHING;

-- HMO-00503 · 14 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00503-001', 'DEMO-00503-001', 4, 4, 4, 4, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-23 11:18:53'),
('demo-00503-002', 'DEMO-00503-002', 3, 2, 2, 4, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-03 17:36:15'),
('demo-00503-003', 'DEMO-00503-003', 4, 4, 2, 2, 3, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-11 15:49:14'),
('demo-00503-004', 'DEMO-00503-004', 4, 4, 4, 4, 3, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-16 08:08:01'),
('demo-00503-005', 'DEMO-00503-005', 5, 4, 3, 3, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-05 11:43:14'),
('demo-00503-006', 'DEMO-00503-006', 3, 2, 2, 4, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-24 10:14:35'),
('demo-00503-007', 'DEMO-00503-007', 5, 4, 4, 4, 5, 'EN_LINEA', '{DIFICIL_ENCONTRAR}', false, NULL, 'SIN_COMENTARIO', '2026-12-05 10:38:36'),
('demo-00503-008', 'DEMO-00503-008', 3, 4, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-19 10:30:05'),
('demo-00503-009', 'DEMO-00503-009', 4, 4, 3, 4, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-03 10:03:09'),
('demo-00503-010', 'DEMO-00503-010', 3, 2, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-10-13 17:20:01'),
('demo-00503-011', 'DEMO-00503-011', 3, 3, 3, 4, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-20 10:49:24'),
('demo-00503-012', 'DEMO-00503-012', 5, 4, 4, 4, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-13 14:34:09'),
('demo-00503-013', 'DEMO-00503-013', 5, 3, 2, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-07 14:48:03'),
('demo-00503-014', 'DEMO-00503-014', 3, 3, 3, 4, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-05 08:31:44')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00503'
ON CONFLICT DO NOTHING;

-- HMO-00504 · 18 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00504-001', 'DEMO-00504-001', 4, 5, 3, 3, 3, 'TELEFONICO', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-08-31 14:41:50'),
('demo-00504-002', 'DEMO-00504-002', 4, 4, 5, 4, 4, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-03 11:07:01'),
('demo-00504-003', 'DEMO-00504-003', 5, 3, 3, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-08-15 14:00:46'),
('demo-00504-004', 'DEMO-00504-004', 5, 3, 4, 3, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-08-28 09:05:04'),
('demo-00504-005', 'DEMO-00504-005', 5, 5, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-24 15:32:51'),
('demo-00504-006', 'DEMO-00504-006', 5, 3, 3, 5, 5, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-23 12:09:42'),
('demo-00504-007', 'DEMO-00504-007', 4, 4, 4, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-24 14:24:50'),
('demo-00504-008', 'DEMO-00504-008', 4, 4, 3, 2, 5, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-21 17:54:24'),
('demo-00504-009', 'DEMO-00504-009', 4, 3, 3, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-25 14:08:40'),
('demo-00504-010', 'DEMO-00504-010', 5, 3, 4, 3, 4, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-09-15 14:00:07'),
('demo-00504-011', 'DEMO-00504-011', 3, 4, 3, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-30 11:09:17'),
('demo-00504-012', 'DEMO-00504-012', 5, 3, 5, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-08 10:19:17'),
('demo-00504-013', 'DEMO-00504-013', 4, 3, 4, 3, 5, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-09-07 09:43:28'),
('demo-00504-014', 'DEMO-00504-014', 4, 4, 4, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-19 12:52:30'),
('demo-00504-015', 'DEMO-00504-015', 3, 5, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-01 15:51:18'),
('demo-00504-016', 'DEMO-00504-016', 5, 4, 5, 4, 5, 'TELEFONICO', '{NO_CONTESTARON,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-11-11 17:14:29'),
('demo-00504-017', 'DEMO-00504-017', 5, 3, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-19 14:13:23'),
('demo-00504-018', 'DEMO-00504-018', 5, 4, 4, 3, 5, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-04 10:43:25')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00504'
ON CONFLICT DO NOTHING;

-- HMO-00505 · 2 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00505-001', 'DEMO-00505-001', 5, 3, 3, 4, 3, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-07-21 13:45:02'),
('demo-00505-002', 'DEMO-00505-002', 5, 4, 5, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-31 14:58:04')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00505'
ON CONFLICT DO NOTHING;

-- HMO-00506 · 3 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00506-001', 'DEMO-00506-001', 3, 5, 4, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-09-23 17:28:29'),
('demo-00506-002', 'DEMO-00506-002', 5, 4, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-13 15:31:29'),
('demo-00506-003', 'DEMO-00506-003', 4, 4, 3, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-10-28 08:26:25')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00506'
ON CONFLICT DO NOTHING;

-- HMO-00507 · 2 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00507-001', 'DEMO-00507-001', 3, 4, 2, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-28 11:55:45'),
('demo-00507-002', 'DEMO-00507-002', 4, 3, 2, 2, 3, 'TELEFONICO', '{NO_CONTESTARON,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-07-23 10:12:33')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00507'
ON CONFLICT DO NOTHING;

-- HMO-00508 · 18 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00508-001', 'DEMO-00508-001', 3, 3, 3, 3, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-11-06 17:32:48'),
('demo-00508-002', 'DEMO-00508-002', 3, 3, 4, 4, 5, 'TELEFONICO', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-11-11 11:34:14'),
('demo-00508-003', 'DEMO-00508-003', 5, 3, 3, 3, 3, 'EN_LINEA', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-09-27 11:48:03'),
('demo-00508-004', 'DEMO-00508-004', 5, 3, 4, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-08-21 15:50:26'),
('demo-00508-005', 'DEMO-00508-005', 5, 3, 3, 2, 3, 'TELEFONICO', '{SIN_RESPUESTA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-09 16:24:39'),
('demo-00508-006', 'DEMO-00508-006', 4, 4, 2, 4, 4, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-06-26 13:33:18'),
('demo-00508-007', 'DEMO-00508-007', 4, 4, 3, 3, 5, 'EN_LINEA', '{REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-08-18 15:54:14'),
('demo-00508-008', 'DEMO-00508-008', 5, 4, 3, 3, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-22 10:28:09'),
('demo-00508-009', 'DEMO-00508-009', 5, 2, 2, 3, 4, 'EN_LINEA', '{NINGUNO}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-09-08 13:10:42'),
('demo-00508-010', 'DEMO-00508-010', 4, 3, 3, 3, 3, 'TELEFONICO', '{NO_CONTESTARON,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-24 10:07:02'),
('demo-00508-011', 'DEMO-00508-011', 5, 3, 4, 3, 4, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-11-04 10:09:31'),
('demo-00508-012', 'DEMO-00508-012', 4, 4, 2, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-01 10:59:01'),
('demo-00508-013', 'DEMO-00508-013', 5, 4, 2, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-09-27 08:56:22'),
('demo-00508-014', 'DEMO-00508-014', 5, 3, 3, 3, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-12 11:07:47'),
('demo-00508-015', 'DEMO-00508-015', 3, 4, 4, 3, 5, 'TELEFONICO', '{}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-08-30 13:10:12'),
('demo-00508-016', 'DEMO-00508-016', 4, 4, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-11-28 14:07:23'),
('demo-00508-017', 'DEMO-00508-017', 4, 4, 4, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-05 16:49:18'),
('demo-00508-018', 'DEMO-00508-018', 3, 4, 2, 3, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-15 09:09:18')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00508'
ON CONFLICT DO NOTHING;

-- HMO-00509 · 19 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00509-001', 'DEMO-00509-001', 3, 4, 2, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-09 14:21:05'),
('demo-00509-002', 'DEMO-00509-002', 3, 4, 4, 4, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-04 08:18:09'),
('demo-00509-003', 'DEMO-00509-003', 3, 4, 4, 4, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-29 16:39:09'),
('demo-00509-004', 'DEMO-00509-004', 5, 3, 4, 4, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-11-15 15:17:51'),
('demo-00509-005', 'DEMO-00509-005', 5, 5, 3, 3, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-04 17:21:15'),
('demo-00509-006', 'DEMO-00509-006', 5, 3, 3, 2, 3, 'TELEFONICO', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-07 08:40:06'),
('demo-00509-007', 'DEMO-00509-007', 5, 3, 2, 4, 4, 'EN_LINEA', '{NINGUNO}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-11-07 15:26:01'),
('demo-00509-008', 'DEMO-00509-008', 3, 4, 2, 2, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-04 16:17:27'),
('demo-00509-009', 'DEMO-00509-009', 4, 3, 4, 3, 4, 'TELEFONICO', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-08-04 08:09:34'),
('demo-00509-010', 'DEMO-00509-010', 5, 3, 3, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-11 11:27:30'),
('demo-00509-011', 'DEMO-00509-011', 3, 2, 3, 3, 5, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-08-07 12:14:37'),
('demo-00509-012', 'DEMO-00509-012', 4, 4, 4, 2, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-06 10:54:16'),
('demo-00509-013', 'DEMO-00509-013', 4, 3, 2, 4, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-12 17:12:24'),
('demo-00509-014', 'DEMO-00509-014', 5, 4, 3, 3, 4, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-07-22 11:19:06'),
('demo-00509-015', 'DEMO-00509-015', 4, 3, 3, 2, 5, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-10-17 12:34:07'),
('demo-00509-016', 'DEMO-00509-016', 4, 2, 4, 2, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-20 14:16:57'),
('demo-00509-017', 'DEMO-00509-017', 5, 4, 2, 3, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-08 16:41:53'),
('demo-00509-018', 'DEMO-00509-018', 5, 5, 4, 3, 5, 'EN_LINEA', '{PLATAFORMA_FALLA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-30 14:00:50'),
('demo-00509-019', 'DEMO-00509-019', 5, 3, 4, 2, 5, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-04 11:22:44')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00509'
ON CONFLICT DO NOTHING;

-- HMO-00510 · 26 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00510-001', 'DEMO-00510-001', 4, 3, 4, 2, 5, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-20 16:36:58'),
('demo-00510-002', 'DEMO-00510-002', 4, 4, 4, 2, 5, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-06-22 12:24:51'),
('demo-00510-003', 'DEMO-00510-003', 5, 3, 3, 3, 3, 'TELEFONICO', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-08-03 08:16:38'),
('demo-00510-004', 'DEMO-00510-004', 4, 3, 5, 3, 4, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-12 17:33:58'),
('demo-00510-005', 'DEMO-00510-005', 4, 4, 3, 3, 4, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-06 12:09:50'),
('demo-00510-006', 'DEMO-00510-006', 5, 3, 3, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-11-02 15:27:01'),
('demo-00510-007', 'DEMO-00510-007', 3, 4, 4, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-03 12:53:06'),
('demo-00510-008', 'DEMO-00510-008', 5, 3, 3, 4, 5, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-06-25 14:07:05'),
('demo-00510-009', 'DEMO-00510-009', 5, 5, 4, 4, 5, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-11-14 09:49:43'),
('demo-00510-010', 'DEMO-00510-010', 4, 4, 3, 2, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-20 16:26:31'),
('demo-00510-011', 'DEMO-00510-011', 4, 4, 4, 5, 3, 'EN_LINEA', '{NINGUNO}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-07-14 08:01:05'),
('demo-00510-012', 'DEMO-00510-012', 5, 5, 2, 3, 5, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-11 13:31:19'),
('demo-00510-013', 'DEMO-00510-013', 3, 4, 4, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-05 08:44:08'),
('demo-00510-014', 'DEMO-00510-014', 5, 4, 4, 4, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-18 08:08:42'),
('demo-00510-015', 'DEMO-00510-015', 5, 3, 3, 5, 5, 'EN_LINEA', '{DIFICIL_ENCONTRAR,TUVO_QUE_IR_EN_PERSONA}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-09-29 13:10:16'),
('demo-00510-016', 'DEMO-00510-016', 5, 3, 4, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-10 13:49:35'),
('demo-00510-017', 'DEMO-00510-017', 3, 4, 5, 4, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-08-23 09:19:15'),
('demo-00510-018', 'DEMO-00510-018', 4, 4, 4, 4, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-28 11:47:09'),
('demo-00510-019', 'DEMO-00510-019', 4, 4, 4, 3, 3, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-07-11 17:55:21'),
('demo-00510-020', 'DEMO-00510-020', 5, 5, 3, 5, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-07 08:28:14'),
('demo-00510-021', 'DEMO-00510-021', 5, 3, 2, 3, 4, 'TELEFONICO', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-08-13 13:51:40'),
('demo-00510-022', 'DEMO-00510-022', 4, 4, 3, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-04 10:03:14'),
('demo-00510-023', 'DEMO-00510-023', 5, 5, 3, 5, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-16 15:13:47'),
('demo-00510-024', 'DEMO-00510-024', 3, 4, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-08-14 14:35:34'),
('demo-00510-025', 'DEMO-00510-025', 4, 3, 5, 3, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-26 12:55:17'),
('demo-00510-026', 'DEMO-00510-026', 5, 3, 3, 4, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-06-23 17:36:31')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00510'
ON CONFLICT DO NOTHING;

-- HMO-00511 · 3 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00511-001', 'DEMO-00511-001', 3, 3, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-06 09:56:11'),
('demo-00511-002', 'DEMO-00511-002', 5, 4, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-10-28 09:00:33'),
('demo-00511-003', 'DEMO-00511-003', 5, 3, 4, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-08-09 13:03:02')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00511'
ON CONFLICT DO NOTHING;

-- HMO-00512 · 18 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00512-001', 'DEMO-00512-001', 5, 3, 5, 3, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-21 17:13:14'),
('demo-00512-002', 'DEMO-00512-002', 5, 5, 4, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-25 13:02:33'),
('demo-00512-003', 'DEMO-00512-003', 5, 3, 3, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-07 10:52:26'),
('demo-00512-004', 'DEMO-00512-004', 4, 5, 2, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-13 12:56:28'),
('demo-00512-005', 'DEMO-00512-005', 5, 5, 3, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-07-22 14:11:23'),
('demo-00512-006', 'DEMO-00512-006', 5, 4, 4, 4, 3, 'EN_LINEA', '{NINGUNO}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-11-23 12:58:45'),
('demo-00512-007', 'DEMO-00512-007', 4, 4, 2, 3, 5, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-10-11 08:51:22'),
('demo-00512-008', 'DEMO-00512-008', 4, 3, 4, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-22 12:18:49'),
('demo-00512-009', 'DEMO-00512-009', 4, 4, 3, 5, 4, 'EN_LINEA', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-09-27 15:50:58'),
('demo-00512-010', 'DEMO-00512-010', 5, 5, 4, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-19 08:34:42'),
('demo-00512-011', 'DEMO-00512-011', 4, 4, 4, 3, 4, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-17 11:32:25'),
('demo-00512-012', 'DEMO-00512-012', 5, 4, 5, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-14 14:32:53'),
('demo-00512-013', 'DEMO-00512-013', 4, 4, 3, 3, 4, 'TELEFONICO', '{NINGUNO}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-10-09 11:52:55'),
('demo-00512-014', 'DEMO-00512-014', 5, 3, 4, 4, 5, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-06 13:53:40'),
('demo-00512-015', 'DEMO-00512-015', 4, 4, 3, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-07-03 15:59:25'),
('demo-00512-016', 'DEMO-00512-016', 5, 4, 3, 3, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-09-09 16:01:35'),
('demo-00512-017', 'DEMO-00512-017', 5, 3, 3, 2, 5, 'TELEFONICO', '{NINGUNO}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-08-16 11:15:17'),
('demo-00512-018', 'DEMO-00512-018', 5, 4, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-12-13 14:05:39')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00512'
ON CONFLICT DO NOTHING;

-- HMO-00513 · 13 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00513-001', 'DEMO-00513-001', 3, 5, 4, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-26 13:26:12'),
('demo-00513-002', 'DEMO-00513-002', 4, 2, 3, 4, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-27 15:14:51'),
('demo-00513-003', 'DEMO-00513-003', 4, 3, 2, 4, 5, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', true, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-09-10 17:05:39'),
('demo-00513-004', 'DEMO-00513-004', 4, 4, 2, 4, 4, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-11-28 12:58:56'),
('demo-00513-005', 'DEMO-00513-005', 4, 4, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-07-28 14:29:05'),
('demo-00513-006', 'DEMO-00513-006', 4, 3, 3, 2, 5, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-10-25 09:46:47'),
('demo-00513-007', 'DEMO-00513-007', 3, 3, 3, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-23 10:42:20'),
('demo-00513-008', 'DEMO-00513-008', 3, 3, 3, 3, 4, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-11-16 08:49:44'),
('demo-00513-009', 'DEMO-00513-009', 5, 3, 3, 3, 4, 'TELEFONICO', '{NINGUNO}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-10-30 10:22:53'),
('demo-00513-010', 'DEMO-00513-010', 4, 3, 4, 3, 5, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-08 17:57:49'),
('demo-00513-011', 'DEMO-00513-011', 5, 3, 3, 3, 3, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-28 08:07:00'),
('demo-00513-012', 'DEMO-00513-012', 5, 5, 4, 3, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', true, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-10-22 14:49:25'),
('demo-00513-013', 'DEMO-00513-013', 4, 5, 4, 4, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-01 08:34:09')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00513'
ON CONFLICT DO NOTHING;

-- HMO-00514 · 3 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00514-001', 'DEMO-00514-001', 3, 3, 3, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-01 14:28:56'),
('demo-00514-002', 'DEMO-00514-002', 4, 3, 4, 3, 5, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', true, NULL, 'SIN_COMENTARIO', '2026-11-23 17:40:50'),
('demo-00514-003', 'DEMO-00514-003', 3, 4, 3, 2, 2, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-10 10:26:22')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00514'
ON CONFLICT DO NOTHING;

-- HMO-00515 · 18 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00515-001', 'DEMO-00515-001', 3, 2, 2, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-30 13:05:41'),
('demo-00515-002', 'DEMO-00515-002', 4, 3, 3, 3, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-11-16 13:16:10'),
('demo-00515-003', 'DEMO-00515-003', 3, 3, 4, 4, 4, 'TELEFONICO', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-12-10 17:54:35'),
('demo-00515-004', 'DEMO-00515-004', 4, 3, 3, 4, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-10 09:29:26'),
('demo-00515-005', 'DEMO-00515-005', 5, 3, 4, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-18 14:54:08'),
('demo-00515-006', 'DEMO-00515-006', 3, 4, 4, 3, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-11-18 09:36:39'),
('demo-00515-007', 'DEMO-00515-007', 4, 3, 3, 3, 3, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-10-03 10:17:04'),
('demo-00515-008', 'DEMO-00515-008', 3, 4, 4, 4, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-31 15:18:38'),
('demo-00515-009', 'DEMO-00515-009', 4, 4, 4, 4, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-27 13:50:29'),
('demo-00515-010', 'DEMO-00515-010', 4, 4, 4, 3, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-09-12 11:48:00'),
('demo-00515-011', 'DEMO-00515-011', 3, 3, 4, 4, 5, 'EN_LINEA', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-07-27 14:46:39'),
('demo-00515-012', 'DEMO-00515-012', 3, 4, 4, 3, 5, 'TELEFONICO', '{NO_CONTESTARON,SIN_RESPUESTA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-07-02 14:51:06'),
('demo-00515-013', 'DEMO-00515-013', 4, 2, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-07-05 08:18:28'),
('demo-00515-014', 'DEMO-00515-014', 4, 3, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-08-25 17:11:40'),
('demo-00515-015', 'DEMO-00515-015', 3, 3, 3, 2, 5, 'EN_LINEA', '{}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-06-27 08:33:39'),
('demo-00515-016', 'DEMO-00515-016', 3, 3, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-25 13:39:09'),
('demo-00515-017', 'DEMO-00515-017', 5, 4, 3, 3, 3, 'TELEFONICO', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-05 08:49:59'),
('demo-00515-018', 'DEMO-00515-018', 5, 2, 3, 4, 3, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-30 17:04:35')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00515'
ON CONFLICT DO NOTHING;

-- HMO-00516 · 23 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00516-001', 'DEMO-00516-001', 4, 3, 4, 3, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-24 14:18:10'),
('demo-00516-002', 'DEMO-00516-002', 5, 3, 4, 2, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-21 17:23:12'),
('demo-00516-003', 'DEMO-00516-003', 4, 4, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-27 12:39:05'),
('demo-00516-004', 'DEMO-00516-004', 5, 3, 3, 2, 3, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-15 14:34:05'),
('demo-00516-005', 'DEMO-00516-005', 4, 3, 4, 4, 4, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-05 11:34:09'),
('demo-00516-006', 'DEMO-00516-006', 3, 3, 4, 3, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-08-29 13:57:04'),
('demo-00516-007', 'DEMO-00516-007', 3, 4, 4, 4, 4, 'TELEFONICO', '{NO_CONTESTARON}', true, NULL, 'SIN_COMENTARIO', '2026-10-22 11:39:57'),
('demo-00516-008', 'DEMO-00516-008', 3, 3, 4, 2, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-03 09:45:02'),
('demo-00516-009', 'DEMO-00516-009', 5, 3, 3, 2, 4, 'EN_LINEA', '{SIN_RESPUESTA,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-17 15:24:51'),
('demo-00516-010', 'DEMO-00516-010', 3, 3, 3, 3, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-27 13:49:27'),
('demo-00516-011', 'DEMO-00516-011', 4, 4, 4, 3, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-01 15:59:21'),
('demo-00516-012', 'DEMO-00516-012', 5, 4, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-11-22 15:42:32'),
('demo-00516-013', 'DEMO-00516-013', 4, 4, 3, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-04 08:30:31'),
('demo-00516-014', 'DEMO-00516-014', 3, 3, 3, 3, 4, 'TELEFONICO', '{SIN_RESPUESTA}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-01 12:52:44'),
('demo-00516-015', 'DEMO-00516-015', 5, 4, 2, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-06-20 16:01:47'),
('demo-00516-016', 'DEMO-00516-016', 5, 3, 3, 4, 5, 'TELEFONICO', '{HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-11 16:08:43'),
('demo-00516-017', 'DEMO-00516-017', 3, 4, 3, 2, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-02 08:44:56'),
('demo-00516-018', 'DEMO-00516-018', 4, 3, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-24 10:48:29'),
('demo-00516-019', 'DEMO-00516-019', 4, 3, 2, 2, 4, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-16 11:10:09'),
('demo-00516-020', 'DEMO-00516-020', 3, 3, 4, 2, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-20 12:05:14'),
('demo-00516-021', 'DEMO-00516-021', 4, 4, 5, 4, 4, 'TELEFONICO', '{NO_CONTESTARON}', false, NULL, 'SIN_COMENTARIO', '2026-11-22 15:48:10'),
('demo-00516-022', 'DEMO-00516-022', 3, 3, 4, 3, 3, 'TELEFONICO', '{SIN_RESPUESTA,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-12 09:46:55'),
('demo-00516-023', 'DEMO-00516-023', 4, 4, 2, 3, 5, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-07-19 15:29:59')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00516'
ON CONFLICT DO NOTHING;

-- HMO-00517 · 4 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00517-001', 'DEMO-00517-001', 3, 4, 3, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-31 10:36:07'),
('demo-00517-002', 'DEMO-00517-002', 3, 3, 4, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-09 14:03:03'),
('demo-00517-003', 'DEMO-00517-003', 4, 5, 2, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-10 17:04:10'),
('demo-00517-004', 'DEMO-00517-004', 4, 2, 4, 3, 5, 'PRESENCIAL', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-06-23 14:19:28')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00517'
ON CONFLICT DO NOTHING;

-- HMO-00518 · 15 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00518-001', 'DEMO-00518-001', 2, 3, 4, 2, 2, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-17 08:24:19'),
('demo-00518-002', 'DEMO-00518-002', 4, 3, 2, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-02 08:51:09'),
('demo-00518-003', 'DEMO-00518-003', 4, 4, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-31 13:39:35'),
('demo-00518-004', 'DEMO-00518-004', 5, 4, 2, 3, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-15 12:18:24'),
('demo-00518-005', 'DEMO-00518-005', 2, 3, 4, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-18 16:37:58'),
('demo-00518-006', 'DEMO-00518-006', 3, 3, 2, 2, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-12-11 14:59:23'),
('demo-00518-007', 'DEMO-00518-007', 3, 3, 2, 4, 4, 'TELEFONICO', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-10-27 11:58:10'),
('demo-00518-008', 'DEMO-00518-008', 2, 4, 3, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-05 15:20:10'),
('demo-00518-009', 'DEMO-00518-009', 4, 2, 2, 3, 3, 'EN_LINEA', '{}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-08-07 10:16:24'),
('demo-00518-010', 'DEMO-00518-010', 4, 4, 3, 2, 3, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-12-15 16:51:16'),
('demo-00518-011', 'DEMO-00518-011', 3, 4, 2, 2, 3, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-07-21 13:58:21'),
('demo-00518-012', 'DEMO-00518-012', 3, 3, 2, 2, 2, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-03 14:58:55'),
('demo-00518-013', 'DEMO-00518-013', 4, 3, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-14 12:48:56'),
('demo-00518-014', 'DEMO-00518-014', 3, 3, 3, 3, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-24 12:58:48'),
('demo-00518-015', 'DEMO-00518-015', 4, 4, 2, 3, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-19 12:58:31')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00518'
ON CONFLICT DO NOTHING;

-- HMO-00519 · 21 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00519-001', 'DEMO-00519-001', 3, 3, 3, 2, 2, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-08-29 11:56:53'),
('demo-00519-002', 'DEMO-00519-002', 4, 4, 2, 3, 4, 'TELEFONICO', '{}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-12-07 11:43:38'),
('demo-00519-003', 'DEMO-00519-003', 2, 4, 2, 3, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-29 08:06:17'),
('demo-00519-004', 'DEMO-00519-004', 2, 2, 3, 3, 3, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-08-14 11:50:41'),
('demo-00519-005', 'DEMO-00519-005', 3, 4, 3, 2, 2, 'TELEFONICO', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-09-26 14:17:46'),
('demo-00519-006', 'DEMO-00519-006', 2, 3, 3, 3, 2, 'EN_LINEA', '{SIN_RESPUESTA,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-30 08:39:12'),
('demo-00519-007', 'DEMO-00519-007', 3, 3, 2, 2, 2, 'TELEFONICO', '{NO_CONTESTARON,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-12-03 11:53:14'),
('demo-00519-008', 'DEMO-00519-008', 3, 3, 2, 2, 4, 'EN_LINEA', '{SIN_RESPUESTA,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-14 13:44:35'),
('demo-00519-009', 'DEMO-00519-009', 4, 3, 2, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-08-23 13:23:48'),
('demo-00519-010', 'DEMO-00519-010', 5, 4, 2, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-10-10 15:31:44'),
('demo-00519-011', 'DEMO-00519-011', 3, 2, 3, 4, 4, 'TELEFONICO', '{NO_CONTESTARON,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-11-25 10:19:27'),
('demo-00519-012', 'DEMO-00519-012', 3, 2, 3, 4, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-21 09:27:32'),
('demo-00519-013', 'DEMO-00519-013', 3, 4, 2, 3, 2, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-10-06 15:35:09'),
('demo-00519-014', 'DEMO-00519-014', 3, 2, 4, 2, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-29 12:49:47'),
('demo-00519-015', 'DEMO-00519-015', 3, 2, 2, 2, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-26 17:17:14'),
('demo-00519-016', 'DEMO-00519-016', 4, 3, 3, 3, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-10-08 14:57:20'),
('demo-00519-017', 'DEMO-00519-017', 3, 2, 2, 3, 4, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-11-05 08:35:47'),
('demo-00519-018', 'DEMO-00519-018', 3, 3, 3, 3, 3, 'TELEFONICO', '{NO_CONTESTARON,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-12-06 09:56:59'),
('demo-00519-019', 'DEMO-00519-019', 3, 3, 2, 4, 3, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-10-23 15:08:36'),
('demo-00519-020', 'DEMO-00519-020', 4, 2, 2, 2, 4, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-11-13 16:59:06'),
('demo-00519-021', 'DEMO-00519-021', 3, 3, 2, 3, 2, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-18 14:58:24')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00519'
ON CONFLICT DO NOTHING;

-- HMO-00520 · 14 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00520-001', 'DEMO-00520-001', 3, 4, 4, 2, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-15 12:35:21'),
('demo-00520-002', 'DEMO-00520-002', 4, 2, 2, 4, 2, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-02 15:55:24'),
('demo-00520-003', 'DEMO-00520-003', 3, 4, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-21 12:30:52'),
('demo-00520-004', 'DEMO-00520-004', 2, 2, 2, 2, 4, 'TELEFONICO', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-09-05 16:57:15'),
('demo-00520-005', 'DEMO-00520-005', 3, 4, 3, 2, 4, 'TELEFONICO', '{COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-11-28 12:25:05'),
('demo-00520-006', 'DEMO-00520-006', 3, 2, 3, 3, 4, 'TELEFONICO', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-09-22 11:49:07'),
('demo-00520-007', 'DEMO-00520-007', 4, 3, 4, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-11-02 15:05:06'),
('demo-00520-008', 'DEMO-00520-008', 4, 3, 3, 2, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-11 17:51:49'),
('demo-00520-009', 'DEMO-00520-009', 3, 3, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-10 13:50:57'),
('demo-00520-010', 'DEMO-00520-010', 3, 2, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-10-28 15:54:09'),
('demo-00520-011', 'DEMO-00520-011', 5, 3, 3, 2, 2, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-07 11:14:18'),
('demo-00520-012', 'DEMO-00520-012', 2, 3, 2, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-24 17:34:38'),
('demo-00520-013', 'DEMO-00520-013', 2, 4, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-21 16:24:02'),
('demo-00520-014', 'DEMO-00520-014', 4, 3, 3, 3, 2, 'EN_LINEA', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-08-30 12:03:14')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00520'
ON CONFLICT DO NOTHING;

-- HMO-00521 · 12 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00521-001', 'DEMO-00521-001', 4, 4, 2, 4, 4, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-10-05 15:27:18'),
('demo-00521-002', 'DEMO-00521-002', 3, 4, 2, 2, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-05 10:55:46'),
('demo-00521-003', 'DEMO-00521-003', 4, 4, 3, 4, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-28 16:42:05'),
('demo-00521-004', 'DEMO-00521-004', 4, 2, 3, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-30 16:10:13'),
('demo-00521-005', 'DEMO-00521-005', 4, 2, 3, 2, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-02 09:41:24'),
('demo-00521-006', 'DEMO-00521-006', 2, 2, 2, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-22 08:24:48'),
('demo-00521-007', 'DEMO-00521-007', 3, 3, 1, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-25 12:31:07'),
('demo-00521-008', 'DEMO-00521-008', 4, 2, 3, 3, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-10 16:58:33'),
('demo-00521-009', 'DEMO-00521-009', 4, 3, 3, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-29 11:49:42'),
('demo-00521-010', 'DEMO-00521-010', 2, 3, 3, 2, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-21 10:48:33'),
('demo-00521-011', 'DEMO-00521-011', 3, 4, 2, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-11-18 10:22:31'),
('demo-00521-012', 'DEMO-00521-012', 4, 3, 2, 3, 2, 'EN_LINEA', '{PLATAFORMA_FALLA}', false, NULL, 'SIN_COMENTARIO', '2026-11-25 17:09:51')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00521'
ON CONFLICT DO NOTHING;

-- HMO-00522 · 12 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00522-001', 'DEMO-00522-001', 2, 2, 3, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-06-29 12:28:10'),
('demo-00522-002', 'DEMO-00522-002', 2, 4, 2, 3, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-10-30 11:19:30'),
('demo-00522-003', 'DEMO-00522-003', 4, 4, 4, 3, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-15 13:40:49'),
('demo-00522-004', 'DEMO-00522-004', 2, 2, 3, 3, 3, 'EN_LINEA', '{PLATAFORMA_FALLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-20 09:35:21'),
('demo-00522-005', 'DEMO-00522-005', 3, 2, 2, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-10-21 12:13:16'),
('demo-00522-006', 'DEMO-00522-006', 4, 3, 2, 3, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-20 11:26:14'),
('demo-00522-007', 'DEMO-00522-007', 3, 3, 2, 2, 2, 'EN_LINEA', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-20 11:31:04'),
('demo-00522-008', 'DEMO-00522-008', 2, 2, 3, 3, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-08-24 15:15:29'),
('demo-00522-009', 'DEMO-00522-009', 3, 3, 3, 2, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-23 17:08:41'),
('demo-00522-010', 'DEMO-00522-010', 3, 3, 4, 3, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-10-23 09:35:33'),
('demo-00522-011', 'DEMO-00522-011', 4, 3, 2, 2, 2, 'PRESENCIAL', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-09-24 15:54:44'),
('demo-00522-012', 'DEMO-00522-012', 3, 3, 3, 2, 2, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-19 12:14:52')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00522'
ON CONFLICT DO NOTHING;

-- HMO-00523 · 19 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00523-001', 'DEMO-00523-001', 3, 4, 2, 2, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-08-11 15:53:52'),
('demo-00523-002', 'DEMO-00523-002', 3, 2, 2, 2, 2, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-25 09:50:52'),
('demo-00523-003', 'DEMO-00523-003', 4, 2, 2, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-19 12:49:33'),
('demo-00523-004', 'DEMO-00523-004', 4, 2, 3, 3, 4, 'TELEFONICO', '{SIN_RESPUESTA,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-21 12:23:56'),
('demo-00523-005', 'DEMO-00523-005', 5, 4, 3, 3, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-09-25 14:09:02'),
('demo-00523-006', 'DEMO-00523-006', 5, 2, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-25 11:48:06'),
('demo-00523-007', 'DEMO-00523-007', 3, 3, 4, 4, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-17 12:09:13'),
('demo-00523-008', 'DEMO-00523-008', 5, 4, 3, 3, 5, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-14 11:38:50'),
('demo-00523-009', 'DEMO-00523-009', 4, 4, 4, 3, 3, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-10-07 11:00:20'),
('demo-00523-010', 'DEMO-00523-010', 4, 3, 3, 4, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-25 11:20:14'),
('demo-00523-011', 'DEMO-00523-011', 3, 4, 4, 3, 4, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-08-24 11:22:20'),
('demo-00523-012', 'DEMO-00523-012', 4, 2, 2, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-08-06 14:13:19'),
('demo-00523-013', 'DEMO-00523-013', 3, 2, 3, 3, 3, 'TELEFONICO', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-21 08:21:24'),
('demo-00523-014', 'DEMO-00523-014', 4, 3, 3, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-29 16:33:15'),
('demo-00523-015', 'DEMO-00523-015', 4, 2, 3, 4, 4, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-26 15:05:16'),
('demo-00523-016', 'DEMO-00523-016', 4, 3, 3, 2, 3, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-05 14:25:13'),
('demo-00523-017', 'DEMO-00523-017', 4, 4, 3, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-03 15:44:34'),
('demo-00523-018', 'DEMO-00523-018', 3, 4, 3, 2, 2, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-11-01 14:29:51'),
('demo-00523-019', 'DEMO-00523-019', 5, 3, 2, 2, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-01 09:08:13')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00523'
ON CONFLICT DO NOTHING;

-- HMO-00524 · 18 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00524-001', 'DEMO-00524-001', 3, 2, 3, 2, 2, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-06-22 14:52:16'),
('demo-00524-002', 'DEMO-00524-002', 2, 3, 3, 4, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-04 09:31:07'),
('demo-00524-003', 'DEMO-00524-003', 3, 3, 3, 2, 2, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-07-30 17:04:50'),
('demo-00524-004', 'DEMO-00524-004', 3, 2, 2, 2, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-06 13:09:27'),
('demo-00524-005', 'DEMO-00524-005', 3, 2, 3, 3, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-09 08:12:22'),
('demo-00524-006', 'DEMO-00524-006', 3, 2, 2, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-06 08:02:43'),
('demo-00524-007', 'DEMO-00524-007', 3, 3, 3, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-15 13:00:41'),
('demo-00524-008', 'DEMO-00524-008', 4, 2, 3, 2, 2, 'TELEFONICO', '{}', true, NULL, 'SIN_COMENTARIO', '2026-09-16 10:10:04'),
('demo-00524-009', 'DEMO-00524-009', 3, 3, 2, 3, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-24 17:55:57'),
('demo-00524-010', 'DEMO-00524-010', 2, 2, 2, 2, 3, 'TELEFONICO', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-02 17:25:16'),
('demo-00524-011', 'DEMO-00524-011', 3, 3, 3, 4, 4, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-24 13:10:43'),
('demo-00524-012', 'DEMO-00524-012', 4, 2, 4, 3, 3, 'TELEFONICO', '{}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-10-03 12:39:08'),
('demo-00524-013', 'DEMO-00524-013', 3, 3, 2, 4, 3, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-08-05 13:11:45'),
('demo-00524-014', 'DEMO-00524-014', 4, 3, 1, 3, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-08-30 09:16:10'),
('demo-00524-015', 'DEMO-00524-015', 4, 4, 3, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-22 14:40:03'),
('demo-00524-016', 'DEMO-00524-016', 3, 2, 3, 4, 2, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-17 15:24:10'),
('demo-00524-017', 'DEMO-00524-017', 3, 3, 4, 4, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA}', true, NULL, 'SIN_COMENTARIO', '2026-09-06 08:44:35'),
('demo-00524-018', 'DEMO-00524-018', 4, 4, 4, 3, 4, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-06 11:57:12')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00524'
ON CONFLICT DO NOTHING;

-- HMO-00525 · 26 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00525-001', 'DEMO-00525-001', 3, 2, 3, 4, 2, 'TELEFONICO', '{HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-13 13:24:45'),
('demo-00525-002', 'DEMO-00525-002', 4, 4, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-19 14:20:06'),
('demo-00525-003', 'DEMO-00525-003', 3, 3, 3, 2, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-10 17:52:48'),
('demo-00525-004', 'DEMO-00525-004', 2, 2, 2, 2, 3, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-07-03 10:15:10'),
('demo-00525-005', 'DEMO-00525-005', 3, 4, 4, 4, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-24 12:28:21'),
('demo-00525-006', 'DEMO-00525-006', 3, 2, 2, 4, 3, 'EN_LINEA', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-06-29 12:31:25'),
('demo-00525-007', 'DEMO-00525-007', 3, 4, 3, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-16 08:40:33'),
('demo-00525-008', 'DEMO-00525-008', 3, 2, 3, 3, 4, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-20 08:11:19'),
('demo-00525-009', 'DEMO-00525-009', 3, 4, 2, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-23 15:26:57'),
('demo-00525-010', 'DEMO-00525-010', 4, 3, 2, 2, 3, 'TELEFONICO', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-09 10:03:25'),
('demo-00525-011', 'DEMO-00525-011', 3, 4, 3, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-23 12:19:32'),
('demo-00525-012', 'DEMO-00525-012', 3, 4, 3, 2, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-04 14:03:18'),
('demo-00525-013', 'DEMO-00525-013', 3, 4, 2, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-12-11 16:37:29'),
('demo-00525-014', 'DEMO-00525-014', 3, 2, 2, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-29 11:51:00'),
('demo-00525-015', 'DEMO-00525-015', 4, 4, 2, 2, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-09-22 11:32:18'),
('demo-00525-016', 'DEMO-00525-016', 4, 3, 2, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-12-09 09:20:38'),
('demo-00525-017', 'DEMO-00525-017', 3, 3, 4, 3, 2, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-06-24 10:23:50'),
('demo-00525-018', 'DEMO-00525-018', 3, 3, 4, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-29 17:29:21'),
('demo-00525-019', 'DEMO-00525-019', 4, 2, 2, 1, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-07-13 08:53:45'),
('demo-00525-020', 'DEMO-00525-020', 4, 3, 3, 1, 3, 'TELEFONICO', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-06-22 16:10:15'),
('demo-00525-021', 'DEMO-00525-021', 4, 2, 2, 4, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-09 17:26:44'),
('demo-00525-022', 'DEMO-00525-022', 4, 2, 3, 2, 3, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-22 09:54:23'),
('demo-00525-023', 'DEMO-00525-023', 3, 2, 3, 3, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-10 14:06:56'),
('demo-00525-024', 'DEMO-00525-024', 4, 3, 2, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-11-18 12:04:17'),
('demo-00525-025', 'DEMO-00525-025', 4, 2, 2, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-13 15:07:32'),
('demo-00525-026', 'DEMO-00525-026', 4, 3, 4, 3, 2, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-11 10:55:13')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00525'
ON CONFLICT DO NOTHING;

-- HMO-00526 · 10 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00526-001', 'DEMO-00526-001', 3, 4, 3, 2, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-17 10:45:00'),
('demo-00526-002', 'DEMO-00526-002', 5, 2, 2, 3, 2, 'EN_LINEA', '{PLATAFORMA_FALLA}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-11-19 14:13:30'),
('demo-00526-003', 'DEMO-00526-003', 3, 3, 2, 2, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-25 14:54:26'),
('demo-00526-004', 'DEMO-00526-004', 4, 3, 4, 2, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-09-21 16:36:23'),
('demo-00526-005', 'DEMO-00526-005', 4, 4, 3, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-10-17 10:50:48'),
('demo-00526-006', 'DEMO-00526-006', 4, 3, 3, 2, 3, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-26 16:22:52'),
('demo-00526-007', 'DEMO-00526-007', 4, 3, 4, 3, 2, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-10-13 10:52:36'),
('demo-00526-008', 'DEMO-00526-008', 3, 4, 2, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-09-17 14:03:03'),
('demo-00526-009', 'DEMO-00526-009', 5, 3, 3, 2, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-26 08:31:41'),
('demo-00526-010', 'DEMO-00526-010', 3, 3, 4, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-08 10:32:07')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00526'
ON CONFLICT DO NOTHING;

-- HMO-00527 · 23 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00527-001', 'DEMO-00527-001', 3, 3, 3, 4, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-26 17:40:18'),
('demo-00527-002', 'DEMO-00527-002', 4, 3, 2, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-11-03 16:24:19'),
('demo-00527-003', 'DEMO-00527-003', 4, 3, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-07 16:55:48'),
('demo-00527-004', 'DEMO-00527-004', 5, 4, 3, 4, 5, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-09 11:35:26'),
('demo-00527-005', 'DEMO-00527-005', 3, 2, 2, 3, 5, 'EN_LINEA', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-01 12:47:41'),
('demo-00527-006', 'DEMO-00527-006', 3, 4, 4, 4, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-07 12:29:30'),
('demo-00527-007', 'DEMO-00527-007', 5, 4, 4, 4, 5, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-12-15 11:13:09'),
('demo-00527-008', 'DEMO-00527-008', 3, 3, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-10-14 17:24:22'),
('demo-00527-009', 'DEMO-00527-009', 3, 2, 3, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-06-23 15:52:14'),
('demo-00527-010', 'DEMO-00527-010', 3, 4, 2, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-29 09:42:49'),
('demo-00527-011', 'DEMO-00527-011', 5, 3, 4, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-08-25 15:43:49'),
('demo-00527-012', 'DEMO-00527-012', 3, 4, 3, 2, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-08 14:43:27'),
('demo-00527-013', 'DEMO-00527-013', 3, 4, 2, 4, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-14 08:47:23'),
('demo-00527-014', 'DEMO-00527-014', 5, 3, 4, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-15 09:25:41'),
('demo-00527-015', 'DEMO-00527-015', 5, 2, 3, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-08 10:19:15'),
('demo-00527-016', 'DEMO-00527-016', 5, 3, 4, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-10-12 17:50:17'),
('demo-00527-017', 'DEMO-00527-017', 3, 4, 4, 2, 2, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-16 13:20:07'),
('demo-00527-018', 'DEMO-00527-018', 4, 4, 4, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-26 12:20:06'),
('demo-00527-019', 'DEMO-00527-019', 3, 4, 3, 3, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-08-05 12:07:41'),
('demo-00527-020', 'DEMO-00527-020', 3, 3, 3, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-09-20 11:57:34'),
('demo-00527-021', 'DEMO-00527-021', 5, 4, 4, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-02 09:01:18'),
('demo-00527-022', 'DEMO-00527-022', 4, 3, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-11-06 11:07:26'),
('demo-00527-023', 'DEMO-00527-023', 5, 3, 2, 2, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-10-29 16:14:47')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00527'
ON CONFLICT DO NOTHING;

-- HMO-00528 · 20 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00528-001', 'DEMO-00528-001', 3, 3, 3, 2, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-11 11:45:10'),
('demo-00528-002', 'DEMO-00528-002', 4, 4, 3, 2, 5, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-22 10:07:20'),
('demo-00528-003', 'DEMO-00528-003', 3, 4, 2, 3, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-10-26 12:39:56'),
('demo-00528-004', 'DEMO-00528-004', 4, 3, 3, 3, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-28 10:45:17'),
('demo-00528-005', 'DEMO-00528-005', 4, 3, 2, 2, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-08-25 17:17:43'),
('demo-00528-006', 'DEMO-00528-006', 3, 4, 3, 3, 3, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-11-17 11:34:07'),
('demo-00528-007', 'DEMO-00528-007', 5, 3, 2, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-10 11:25:53'),
('demo-00528-008', 'DEMO-00528-008', 4, 3, 3, 4, 4, 'EN_LINEA', '{NINGUNO}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-10-03 10:56:28'),
('demo-00528-009', 'DEMO-00528-009', 4, 2, 3, 3, 3, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-06-28 15:04:37'),
('demo-00528-010', 'DEMO-00528-010', 3, 3, 4, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-11 14:34:09'),
('demo-00528-011', 'DEMO-00528-011', 4, 4, 2, 3, 3, 'EN_LINEA', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-07-09 14:20:13'),
('demo-00528-012', 'DEMO-00528-012', 4, 3, 4, 2, 2, 'TELEFONICO', '{NO_CONTESTARON,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-21 12:28:25'),
('demo-00528-013', 'DEMO-00528-013', 4, 4, 4, 3, 4, 'TELEFONICO', '{NO_CONTESTARON}', false, NULL, 'SIN_COMENTARIO', '2026-09-03 16:33:07'),
('demo-00528-014', 'DEMO-00528-014', 3, 2, 3, 4, 2, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-10 16:40:15'),
('demo-00528-015', 'DEMO-00528-015', 4, 2, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-09 15:19:43'),
('demo-00528-016', 'DEMO-00528-016', 3, 4, 2, 4, 3, 'TELEFONICO', '{NO_CONTESTARON,SIN_RESPUESTA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-22 08:00:50'),
('demo-00528-017', 'DEMO-00528-017', 3, 3, 3, 2, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-03 17:01:48'),
('demo-00528-018', 'DEMO-00528-018', 4, 4, 3, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-03 08:45:47'),
('demo-00528-019', 'DEMO-00528-019', 3, 3, 3, 2, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-04 10:57:34'),
('demo-00528-020', 'DEMO-00528-020', 3, 4, 4, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-19 12:00:16')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00528'
ON CONFLICT DO NOTHING;

-- HMO-00529 · 22 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00529-001', 'DEMO-00529-001', 3, 2, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-26 13:17:45'),
('demo-00529-002', 'DEMO-00529-002', 2, 3, 2, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-02 14:14:45'),
('demo-00529-003', 'DEMO-00529-003', 4, 4, 2, 2, 4, 'TELEFONICO', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-07-09 11:02:13'),
('demo-00529-004', 'DEMO-00529-004', 3, 3, 3, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-12 17:49:28'),
('demo-00529-005', 'DEMO-00529-005', 3, 3, 2, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-08-26 14:12:42'),
('demo-00529-006', 'DEMO-00529-006', 2, 3, 3, 3, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-12-07 17:06:56'),
('demo-00529-007', 'DEMO-00529-007', 4, 2, 4, 2, 2, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,SIN_RESPUESTA}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-10-12 11:12:08'),
('demo-00529-008', 'DEMO-00529-008', 3, 2, 3, 3, 2, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-20 13:14:33'),
('demo-00529-009', 'DEMO-00529-009', 3, 3, 3, 3, 3, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-05 17:01:47'),
('demo-00529-010', 'DEMO-00529-010', 3, 2, 3, 3, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-08 17:41:45'),
('demo-00529-011', 'DEMO-00529-011', 3, 2, 3, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-09 12:32:02'),
('demo-00529-012', 'DEMO-00529-012', 3, 3, 2, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-07-18 14:19:02'),
('demo-00529-013', 'DEMO-00529-013', 4, 4, 2, 4, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-14 17:23:13'),
('demo-00529-014', 'DEMO-00529-014', 4, 2, 3, 3, 3, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-07-20 10:25:30'),
('demo-00529-015', 'DEMO-00529-015', 4, 2, 3, 2, 3, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-20 13:51:20'),
('demo-00529-016', 'DEMO-00529-016', 3, 4, 3, 2, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-18 08:26:11'),
('demo-00529-017', 'DEMO-00529-017', 4, 3, 2, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-06-28 16:22:45'),
('demo-00529-018', 'DEMO-00529-018', 2, 2, 3, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-08-24 17:47:06'),
('demo-00529-019', 'DEMO-00529-019', 3, 3, 2, 3, 4, 'TELEFONICO', '{NINGUNO}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-10-19 12:45:36'),
('demo-00529-020', 'DEMO-00529-020', 2, 3, 2, 4, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-06 15:23:31'),
('demo-00529-021', 'DEMO-00529-021', 2, 2, 4, 2, 4, 'EN_LINEA', '{COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-30 12:28:27'),
('demo-00529-022', 'DEMO-00529-022', 3, 2, 3, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-07-25 15:38:05')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00529'
ON CONFLICT DO NOTHING;

-- HMO-00530 · 11 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00530-001', 'DEMO-00530-001', 4, 2, 3, 4, 4, 'TELEFONICO', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-11-29 11:49:28'),
('demo-00530-002', 'DEMO-00530-002', 4, 4, 4, 3, 3, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-15 10:56:48'),
('demo-00530-003', 'DEMO-00530-003', 5, 4, 2, 3, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-25 15:29:01'),
('demo-00530-004', 'DEMO-00530-004', 3, 3, 2, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-08-15 12:09:23'),
('demo-00530-005', 'DEMO-00530-005', 4, 3, 3, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-04 10:37:26'),
('demo-00530-006', 'DEMO-00530-006', 4, 3, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-14 14:56:56'),
('demo-00530-007', 'DEMO-00530-007', 4, 4, 3, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-24 14:18:13'),
('demo-00530-008', 'DEMO-00530-008', 3, 4, 3, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-21 16:32:21'),
('demo-00530-009', 'DEMO-00530-009', 4, 3, 2, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-31 12:46:52'),
('demo-00530-010', 'DEMO-00530-010', 3, 4, 3, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-27 08:54:25'),
('demo-00530-011', 'DEMO-00530-011', 5, 2, 4, 4, 3, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-09-24 13:28:28')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00530'
ON CONFLICT DO NOTHING;

-- HMO-00531 · 16 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00531-001', 'DEMO-00531-001', 4, 2, 2, 2, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-07-31 11:08:04'),
('demo-00531-002', 'DEMO-00531-002', 4, 2, 4, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-10-16 16:47:38'),
('demo-00531-003', 'DEMO-00531-003', 4, 3, 4, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-07 12:46:23'),
('demo-00531-004', 'DEMO-00531-004', 2, 3, 3, 2, 4, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-07-06 17:44:20'),
('demo-00531-005', 'DEMO-00531-005', 2, 3, 2, 2, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-05 17:42:45'),
('demo-00531-006', 'DEMO-00531-006', 2, 4, 2, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-05 08:51:01'),
('demo-00531-007', 'DEMO-00531-007', 3, 3, 3, 3, 2, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-09 08:26:25'),
('demo-00531-008', 'DEMO-00531-008', 3, 4, 3, 3, 3, 'TELEFONICO', '{NO_CONTESTARON,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-08-08 16:54:54'),
('demo-00531-009', 'DEMO-00531-009', 3, 2, 2, 4, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-05 13:49:37'),
('demo-00531-010', 'DEMO-00531-010', 3, 2, 2, 4, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-14 11:32:09'),
('demo-00531-011', 'DEMO-00531-011', 4, 4, 4, 2, 3, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-11-13 17:57:05'),
('demo-00531-012', 'DEMO-00531-012', 4, 3, 2, 4, 2, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-11-08 17:17:17'),
('demo-00531-013', 'DEMO-00531-013', 4, 4, 2, 4, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-07-09 15:19:09'),
('demo-00531-014', 'DEMO-00531-014', 4, 2, 2, 2, 4, 'TELEFONICO', '{SIN_RESPUESTA}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-16 10:43:19'),
('demo-00531-015', 'DEMO-00531-015', 4, 3, 4, 3, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-03 08:23:20'),
('demo-00531-016', 'DEMO-00531-016', 4, 3, 4, 3, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-15 13:50:59')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00531'
ON CONFLICT DO NOTHING;

-- HMO-00533 · 12 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00533-001', 'DEMO-00533-001', 3, 2, 3, 2, 3, 'TELEFONICO', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-08-01 09:56:33'),
('demo-00533-002', 'DEMO-00533-002', 3, 3, 2, 2, 4, 'TELEFONICO', '{NO_CONTESTARON}', false, NULL, 'SIN_COMENTARIO', '2026-11-18 12:04:41'),
('demo-00533-003', 'DEMO-00533-003', 3, 2, 2, 2, 2, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-12 11:07:20'),
('demo-00533-004', 'DEMO-00533-004', 3, 4, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-30 12:26:56'),
('demo-00533-005', 'DEMO-00533-005', 3, 3, 2, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-30 15:16:09'),
('demo-00533-006', 'DEMO-00533-006', 2, 4, 3, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-09 13:59:14'),
('demo-00533-007', 'DEMO-00533-007', 5, 3, 2, 3, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-14 09:37:28'),
('demo-00533-008', 'DEMO-00533-008', 3, 3, 4, 3, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,SIN_RESPUESTA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-08 14:28:10'),
('demo-00533-009', 'DEMO-00533-009', 4, 4, 2, 2, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-30 14:30:26'),
('demo-00533-010', 'DEMO-00533-010', 4, 3, 2, 3, 3, 'TELEFONICO', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-10-03 13:26:09'),
('demo-00533-011', 'DEMO-00533-011', 4, 3, 3, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-12-10 09:52:21'),
('demo-00533-012', 'DEMO-00533-012', 4, 2, 2, 3, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-24 17:30:00')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00533'
ON CONFLICT DO NOTHING;

-- HMO-00534 · 7 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00534-001', 'DEMO-00534-001', 4, 2, 2, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-30 14:31:48'),
('demo-00534-002', 'DEMO-00534-002', 4, 3, 4, 4, 3, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-11 14:02:49'),
('demo-00534-003', 'DEMO-00534-003', 2, 2, 2, 2, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-30 14:59:01'),
('demo-00534-004', 'DEMO-00534-004', 4, 2, 2, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-07-09 10:14:57'),
('demo-00534-005', 'DEMO-00534-005', 3, 2, 3, 3, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-05 16:18:45'),
('demo-00534-006', 'DEMO-00534-006', 3, 4, 3, 3, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-06 16:16:10'),
('demo-00534-007', 'DEMO-00534-007', 3, 3, 4, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-11-07 14:27:58')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00534'
ON CONFLICT DO NOTHING;

-- HMO-00535 · 7 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00535-001', 'DEMO-00535-001', 5, 4, 3, 3, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-24 08:47:26'),
('demo-00535-002', 'DEMO-00535-002', 4, 3, 3, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-12-11 13:23:05'),
('demo-00535-003', 'DEMO-00535-003', 4, 3, 2, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-29 08:05:30'),
('demo-00535-004', 'DEMO-00535-004', 3, 2, 2, 1, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-04 08:17:08'),
('demo-00535-005', 'DEMO-00535-005', 4, 4, 2, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-14 08:40:43'),
('demo-00535-006', 'DEMO-00535-006', 3, 4, 2, 4, 4, 'TELEFONICO', '{SIN_RESPUESTA,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-19 16:25:35'),
('demo-00535-007', 'DEMO-00535-007', 3, 3, 4, 4, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR}', false, NULL, 'SIN_COMENTARIO', '2026-10-26 14:24:02')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00535'
ON CONFLICT DO NOTHING;

-- HMO-00536 · 15 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00536-001', 'DEMO-00536-001', 3, 4, 2, 3, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-09-18 11:42:55'),
('demo-00536-002', 'DEMO-00536-002', 3, 4, 2, 4, 4, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-10-09 15:11:55'),
('demo-00536-003', 'DEMO-00536-003', 4, 3, 4, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-23 09:46:39'),
('demo-00536-004', 'DEMO-00536-004', 3, 2, 2, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-09-29 10:22:10'),
('demo-00536-005', 'DEMO-00536-005', 3, 4, 3, 4, 3, 'EN_LINEA', '{}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-10-18 14:22:13'),
('demo-00536-006', 'DEMO-00536-006', 5, 3, 3, 2, 4, 'TELEFONICO', '{HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-11-01 09:50:26'),
('demo-00536-007', 'DEMO-00536-007', 3, 4, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-05 14:40:29'),
('demo-00536-008', 'DEMO-00536-008', 4, 3, 3, 4, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-11-05 13:48:43'),
('demo-00536-009', 'DEMO-00536-009', 3, 4, 2, 2, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-06 08:26:16'),
('demo-00536-010', 'DEMO-00536-010', 3, 2, 3, 2, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-11 11:41:00'),
('demo-00536-011', 'DEMO-00536-011', 3, 2, 3, 2, 4, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-15 16:12:40'),
('demo-00536-012', 'DEMO-00536-012', 4, 2, 2, 4, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-23 08:52:05'),
('demo-00536-013', 'DEMO-00536-013', 3, 2, 2, 3, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-04 10:33:05'),
('demo-00536-014', 'DEMO-00536-014', 4, 4, 4, 2, 4, 'TELEFONICO', '{NO_CONTESTARON,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-07-20 11:34:36'),
('demo-00536-015', 'DEMO-00536-015', 3, 4, 3, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-22 16:32:09')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00536'
ON CONFLICT DO NOTHING;

-- HMO-00543 · 9 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00543-001', 'DEMO-00543-001', 3, 2, 3, 2, 2, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-16 08:26:56'),
('demo-00543-002', 'DEMO-00543-002', 4, 3, 4, 4, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-11-11 16:04:22'),
('demo-00543-003', 'DEMO-00543-003', 3, 3, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-05 11:09:51'),
('demo-00543-004', 'DEMO-00543-004', 5, 2, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-06 10:49:24'),
('demo-00543-005', 'DEMO-00543-005', 3, 4, 4, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-08-22 15:53:56'),
('demo-00543-006', 'DEMO-00543-006', 3, 2, 3, 2, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-03 14:52:58'),
('demo-00543-007', 'DEMO-00543-007', 4, 4, 3, 2, 3, 'EN_LINEA', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-09-19 16:06:26'),
('demo-00543-008', 'DEMO-00543-008', 4, 3, 4, 3, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-25 11:42:00'),
('demo-00543-009', 'DEMO-00543-009', 3, 4, 3, 3, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-01 08:35:47')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00543'
ON CONFLICT DO NOTHING;

-- HMO-00544 · 13 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00544-001', 'DEMO-00544-001', 5, 3, 4, 3, 5, 'TELEFONICO', '{}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-09-18 15:20:00'),
('demo-00544-002', 'DEMO-00544-002', 3, 3, 3, 3, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-30 09:50:25'),
('demo-00544-003', 'DEMO-00544-003', 5, 5, 4, 4, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-20 15:06:55'),
('demo-00544-004', 'DEMO-00544-004', 5, 5, 5, 4, 5, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-12-06 17:10:59'),
('demo-00544-005', 'DEMO-00544-005', 4, 3, 4, 4, 5, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-09 08:27:42'),
('demo-00544-006', 'DEMO-00544-006', 3, 4, 4, 3, 4, 'EN_LINEA', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-07 10:20:06'),
('demo-00544-007', 'DEMO-00544-007', 4, 4, 3, 3, 4, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-18 15:04:20'),
('demo-00544-008', 'DEMO-00544-008', 5, 4, 4, 5, 5, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-05 14:42:48'),
('demo-00544-009', 'DEMO-00544-009', 5, 4, 5, 5, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-14 16:51:35'),
('demo-00544-010', 'DEMO-00544-010', 5, 5, 5, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-11-03 10:55:32'),
('demo-00544-011', 'DEMO-00544-011', 5, 5, 4, 3, 5, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-31 09:43:10'),
('demo-00544-012', 'DEMO-00544-012', 5, 4, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-26 09:25:19'),
('demo-00544-013', 'DEMO-00544-013', 4, 3, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-29 16:01:28')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00544'
ON CONFLICT DO NOTHING;

-- HMO-00545 · 15 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00545-001', 'DEMO-00545-001', 4, 3, 4, 4, 4, 'PRESENCIAL', '{}', true, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-08-10 09:46:19'),
('demo-00545-002', 'DEMO-00545-002', 4, 4, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-05 14:10:21'),
('demo-00545-003', 'DEMO-00545-003', 4, 3, 4, 3, 2, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-02 11:29:20'),
('demo-00545-004', 'DEMO-00545-004', 3, 4, 4, 2, 3, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-08 08:39:01'),
('demo-00545-005', 'DEMO-00545-005', 3, 4, 3, 3, 3, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-11-02 17:19:33'),
('demo-00545-006', 'DEMO-00545-006', 4, 4, 4, 3, 4, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-20 08:34:04'),
('demo-00545-007', 'DEMO-00545-007', 3, 3, 4, 4, 5, 'PRESENCIAL', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-11-27 15:52:04'),
('demo-00545-008', 'DEMO-00545-008', 4, 4, 3, 4, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-16 09:25:05'),
('demo-00545-009', 'DEMO-00545-009', 3, 4, 4, 3, 2, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-06 08:55:53'),
('demo-00545-010', 'DEMO-00545-010', 4, 5, 4, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-24 08:06:00'),
('demo-00545-011', 'DEMO-00545-011', 4, 4, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-05 12:55:13'),
('demo-00545-012', 'DEMO-00545-012', 3, 4, 3, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-29 17:08:09'),
('demo-00545-013', 'DEMO-00545-013', 5, 4, 2, 4, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR,SIN_RESPUESTA}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-11-13 14:38:19'),
('demo-00545-014', 'DEMO-00545-014', 3, 2, 4, 3, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-24 15:11:46'),
('demo-00545-015', 'DEMO-00545-015', 3, 3, 4, 2, 2, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-24 16:07:02')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00545'
ON CONFLICT DO NOTHING;

-- HMO-00546 · 19 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00546-001', 'DEMO-00546-001', 4, 4, 4, 4, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-06-26 08:38:34'),
('demo-00546-002', 'DEMO-00546-002', 4, 4, 4, 2, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-17 17:41:19'),
('demo-00546-003', 'DEMO-00546-003', 5, 2, 4, 3, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-27 17:59:36'),
('demo-00546-004', 'DEMO-00546-004', 4, 4, 4, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-08-14 17:32:59'),
('demo-00546-005', 'DEMO-00546-005', 3, 2, 3, 3, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-08-15 15:35:35'),
('demo-00546-006', 'DEMO-00546-006', 4, 5, 4, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-22 11:01:24'),
('demo-00546-007', 'DEMO-00546-007', 4, 4, 2, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-08-14 16:15:11'),
('demo-00546-008', 'DEMO-00546-008', 4, 4, 2, 2, 4, 'TELEFONICO', '{NO_CONTESTARON}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-10-26 15:13:12'),
('demo-00546-009', 'DEMO-00546-009', 3, 3, 3, 4, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-25 11:37:37'),
('demo-00546-010', 'DEMO-00546-010', 4, 3, 3, 4, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-10-08 10:16:10'),
('demo-00546-011', 'DEMO-00546-011', 5, 3, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-22 10:34:15'),
('demo-00546-012', 'DEMO-00546-012', 3, 3, 3, 3, 3, 'TELEFONICO', '{SIN_RESPUESTA}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-13 09:21:40'),
('demo-00546-013', 'DEMO-00546-013', 5, 4, 4, 3, 4, 'TELEFONICO', '{SIN_RESPUESTA}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-06 12:13:37'),
('demo-00546-014', 'DEMO-00546-014', 3, 3, 2, 2, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-30 08:33:25'),
('demo-00546-015', 'DEMO-00546-015', 4, 3, 3, 4, 2, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-22 09:25:51'),
('demo-00546-016', 'DEMO-00546-016', 4, 4, 4, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-17 10:42:36'),
('demo-00546-017', 'DEMO-00546-017', 3, 2, 3, 2, 4, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-07-19 13:39:50'),
('demo-00546-018', 'DEMO-00546-018', 3, 4, 4, 2, 4, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-14 12:02:59'),
('demo-00546-019', 'DEMO-00546-019', 4, 4, 2, 4, 3, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-14 10:59:29')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00546'
ON CONFLICT DO NOTHING;

-- HMO-00547 · 13 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00547-001', 'DEMO-00547-001', 5, 4, 3, 4, 2, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-08-11 16:02:30'),
('demo-00547-002', 'DEMO-00547-002', 3, 4, 3, 4, 3, 'EN_LINEA', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-11-07 08:56:25'),
('demo-00547-003', 'DEMO-00547-003', 3, 5, 5, 2, 4, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-11-22 15:44:34'),
('demo-00547-004', 'DEMO-00547-004', 4, 4, 4, 2, 4, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-07-11 14:09:26'),
('demo-00547-005', 'DEMO-00547-005', 5, 2, 3, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', true, NULL, 'SIN_COMENTARIO', '2026-09-24 17:32:54'),
('demo-00547-006', 'DEMO-00547-006', 4, 2, 3, 3, 4, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-11-16 08:00:01'),
('demo-00547-007', 'DEMO-00547-007', 4, 4, 3, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-25 14:45:21'),
('demo-00547-008', 'DEMO-00547-008', 3, 3, 2, 3, 4, 'TELEFONICO', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-10-30 12:45:10'),
('demo-00547-009', 'DEMO-00547-009', 3, 3, 2, 3, 4, 'TELEFONICO', '{HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-09 17:09:53'),
('demo-00547-010', 'DEMO-00547-010', 4, 3, 2, 3, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-09-22 15:40:22'),
('demo-00547-011', 'DEMO-00547-011', 3, 4, 2, 1, 4, 'TELEFONICO', '{SIN_RESPUESTA,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-26 13:43:26'),
('demo-00547-012', 'DEMO-00547-012', 3, 5, 4, 3, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-11 08:36:28'),
('demo-00547-013', 'DEMO-00547-013', 5, 2, 4, 4, 5, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-16 14:37:41')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00547'
ON CONFLICT DO NOTHING;
