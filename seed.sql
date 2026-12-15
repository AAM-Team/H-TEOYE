-- Datos DEMOSTRATIVOS de H-TEOYE para AWS Amplify (generado con npm run db:seed-sql; no lo edites a mano).
--
-- · Evaluaciones ficticias para los 197 trámites del catálogo (2815 en total), todas con esDemo = true y folios
--   «DEMO-…». El sitio las muestra como datos demostrativos. Algunos trámites reciben menos de 5 a propósito, para
--   ver el mensaje «Aún no hay suficientes evaluaciones».
-- · Sólo INSERT, idempotente: se puede ejecutar varias veces sin duplicar.
-- · NO crea cuentas ni contraseñas (ver seed-cuentas.sql, que no se sube a Git) y NO se ejecuta en producción.
-- · Requiere las dependencias y trámites de la migración «datos_catalogo», que Amplify aplica en cada despliegue.

-- HMO-00002 · 12 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00002-001', 'DEMO-00002-001', 4, 2, 4, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-24 13:59:12'),
('demo-00002-002', 'DEMO-00002-002', 5, 3, 4, 2, 2, 'EN_LINEA', '{}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-11-29 08:28:31'),
('demo-00002-003', 'DEMO-00002-003', 4, 4, 3, 2, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-29 16:36:34'),
('demo-00002-004', 'DEMO-00002-004', 4, 2, 4, 2, 2, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-14 09:42:44'),
('demo-00002-005', 'DEMO-00002-005', 4, 3, 4, 3, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-06-27 13:37:35'),
('demo-00002-006', 'DEMO-00002-006', 3, 3, 3, 4, 2, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-05 17:23:05'),
('demo-00002-007', 'DEMO-00002-007', 4, 4, 2, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-09 15:36:11'),
('demo-00002-008', 'DEMO-00002-008', 4, 2, 3, 4, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-28 12:20:32'),
('demo-00002-009', 'DEMO-00002-009', 3, 3, 2, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-20 09:50:18'),
('demo-00002-010', 'DEMO-00002-010', 3, 2, 4, 4, 4, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-25 12:56:20'),
('demo-00002-011', 'DEMO-00002-011', 3, 4, 2, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-23 08:28:34'),
('demo-00002-012', 'DEMO-00002-012', 3, 3, 4, 2, 3, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-05 09:53:49')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00002'
ON CONFLICT DO NOTHING;

-- HMO-00003 · 14 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00003-001', 'DEMO-00003-001', 3, 4, 3, 4, 3, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-09-02 09:42:00'),
('demo-00003-002', 'DEMO-00003-002', 3, 3, 4, 3, 4, 'EN_LINEA', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-24 09:30:16'),
('demo-00003-003', 'DEMO-00003-003', 5, 4, 4, 4, 2, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-09-13 15:59:16'),
('demo-00003-004', 'DEMO-00003-004', 5, 3, 3, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-27 09:45:48'),
('demo-00003-005', 'DEMO-00003-005', 4, 2, 3, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-17 15:02:07'),
('demo-00003-006', 'DEMO-00003-006', 5, 2, 4, 2, 4, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-23 15:32:28'),
('demo-00003-007', 'DEMO-00003-007', 5, 4, 3, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-22 13:13:31'),
('demo-00003-008', 'DEMO-00003-008', 3, 4, 3, 2, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-26 17:30:30'),
('demo-00003-009', 'DEMO-00003-009', 4, 4, 3, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-24 08:47:04'),
('demo-00003-010', 'DEMO-00003-010', 4, 2, 3, 3, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-10-21 09:46:22'),
('demo-00003-011', 'DEMO-00003-011', 4, 3, 3, 4, 3, 'EN_LINEA', '{SIN_RESPUESTA}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-20 14:52:51'),
('demo-00003-012', 'DEMO-00003-012', 3, 4, 2, 4, 2, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-23 08:24:35'),
('demo-00003-013', 'DEMO-00003-013', 4, 2, 2, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-29 08:38:17'),
('demo-00003-014', 'DEMO-00003-014', 5, 2, 3, 3, 3, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-11-28 13:36:08')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00003'
ON CONFLICT DO NOTHING;

-- HMO-00005 · 8 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00005-001', 'DEMO-00005-001', 5, 3, 3, 4, 5, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-08-25 17:13:40'),
('demo-00005-002', 'DEMO-00005-002', 4, 4, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-11 11:16:55'),
('demo-00005-003', 'DEMO-00005-003', 5, 3, 2, 3, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,TUVO_QUE_IR_EN_PERSONA}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-08-23 14:35:57'),
('demo-00005-004', 'DEMO-00005-004', 5, 4, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-09 16:10:05'),
('demo-00005-005', 'DEMO-00005-005', 4, 5, 3, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-09-15 09:39:41'),
('demo-00005-006', 'DEMO-00005-006', 5, 3, 2, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-06-24 11:02:14'),
('demo-00005-007', 'DEMO-00005-007', 4, 4, 4, 3, 4, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-11-01 13:35:39'),
('demo-00005-008', 'DEMO-00005-008', 4, 3, 3, 3, 5, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-19 13:32:39')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00005'
ON CONFLICT DO NOTHING;

-- HMO-00006 · 7 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00006-001', 'DEMO-00006-001', 4, 4, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-10-04 09:55:10'),
('demo-00006-002', 'DEMO-00006-002', 4, 3, 4, 4, 5, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-12-09 12:20:54'),
('demo-00006-003', 'DEMO-00006-003', 4, 3, 4, 4, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-29 08:01:15'),
('demo-00006-004', 'DEMO-00006-004', 5, 5, 3, 3, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-03 14:57:19'),
('demo-00006-005', 'DEMO-00006-005', 4, 5, 4, 3, 4, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-07-11 12:26:44'),
('demo-00006-006', 'DEMO-00006-006', 5, 5, 5, 3, 3, 'TELEFONICO', '{SIN_RESPUESTA,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-12-15 16:14:57'),
('demo-00006-007', 'DEMO-00006-007', 5, 4, 5, 4, 5, 'PRESENCIAL', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-08-19 15:34:45')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00006'
ON CONFLICT DO NOTHING;

-- HMO-00007 · 2 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00007-001', 'DEMO-00007-001', 5, 4, 3, 3, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-10-11 15:32:49'),
('demo-00007-002', 'DEMO-00007-002', 3, 2, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-30 10:10:39')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00007'
ON CONFLICT DO NOTHING;

-- HMO-00014 · 13 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00014-001', 'DEMO-00014-001', 4, 5, 3, 4, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-07-17 09:42:11'),
('demo-00014-002', 'DEMO-00014-002', 5, 2, 3, 3, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-08-27 11:49:27'),
('demo-00014-003', 'DEMO-00014-003', 4, 4, 4, 4, 4, 'TELEFONICO', '{NO_CONTESTARON,SIN_RESPUESTA}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-08 14:54:45'),
('demo-00014-004', 'DEMO-00014-004', 4, 4, 4, 2, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-08 13:41:40'),
('demo-00014-005', 'DEMO-00014-005', 4, 2, 3, 3, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-22 13:33:24'),
('demo-00014-006', 'DEMO-00014-006', 4, 3, 3, 2, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-11-15 10:43:57'),
('demo-00014-007', 'DEMO-00014-007', 3, 2, 4, 4, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-06-23 16:29:04'),
('demo-00014-008', 'DEMO-00014-008', 4, 3, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-11-23 15:47:02'),
('demo-00014-009', 'DEMO-00014-009', 3, 5, 2, 3, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-07-29 11:16:30'),
('demo-00014-010', 'DEMO-00014-010', 4, 4, 3, 4, 5, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-05 16:47:26'),
('demo-00014-011', 'DEMO-00014-011', 4, 3, 3, 2, 5, 'TELEFONICO', '{}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-10-14 08:07:47'),
('demo-00014-012', 'DEMO-00014-012', 4, 4, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-16 09:04:59'),
('demo-00014-013', 'DEMO-00014-013', 5, 3, 4, 3, 5, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-06 16:55:28')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00014'
ON CONFLICT DO NOTHING;

-- HMO-00018 · 24 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00018-001', 'DEMO-00018-001', 4, 2, 3, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-10 11:00:39'),
('demo-00018-002', 'DEMO-00018-002', 4, 3, 2, 3, 2, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-24 08:33:33'),
('demo-00018-003', 'DEMO-00018-003', 4, 4, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-11-16 09:05:33'),
('demo-00018-004', 'DEMO-00018-004', 5, 3, 3, 2, 2, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-10-09 08:09:08'),
('demo-00018-005', 'DEMO-00018-005', 4, 4, 2, 2, 4, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-10-28 14:26:58'),
('demo-00018-006', 'DEMO-00018-006', 3, 4, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-25 12:58:23'),
('demo-00018-007', 'DEMO-00018-007', 4, 3, 3, 2, 3, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-24 15:09:28'),
('demo-00018-008', 'DEMO-00018-008', 2, 4, 4, 4, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-01 17:37:04'),
('demo-00018-009', 'DEMO-00018-009', 5, 4, 4, 2, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-26 12:34:02'),
('demo-00018-010', 'DEMO-00018-010', 4, 3, 2, 2, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-08-13 17:00:08'),
('demo-00018-011', 'DEMO-00018-011', 3, 2, 3, 2, 2, 'EN_LINEA', '{}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-09-27 17:40:08'),
('demo-00018-012', 'DEMO-00018-012', 4, 2, 4, 4, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-08-11 11:38:04'),
('demo-00018-013', 'DEMO-00018-013', 4, 3, 2, 2, 2, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-11 13:57:31'),
('demo-00018-014', 'DEMO-00018-014', 4, 3, 3, 2, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-12-04 08:29:50'),
('demo-00018-015', 'DEMO-00018-015', 3, 4, 4, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-19 14:17:42'),
('demo-00018-016', 'DEMO-00018-016', 3, 2, 2, 3, 2, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-11 17:21:55'),
('demo-00018-017', 'DEMO-00018-017', 3, 4, 4, 3, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-08-02 14:39:43'),
('demo-00018-018', 'DEMO-00018-018', 4, 4, 2, 3, 4, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-22 12:41:31'),
('demo-00018-019', 'DEMO-00018-019', 3, 3, 2, 2, 3, 'EN_LINEA', '{SIN_RESPUESTA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-21 08:12:42'),
('demo-00018-020', 'DEMO-00018-020', 2, 3, 3, 2, 4, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-13 13:05:14'),
('demo-00018-021', 'DEMO-00018-021', 4, 3, 3, 2, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-08 16:01:36'),
('demo-00018-022', 'DEMO-00018-022', 4, 2, 4, 3, 2, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-06-24 12:14:21'),
('demo-00018-023', 'DEMO-00018-023', 2, 2, 2, 2, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-21 16:39:45'),
('demo-00018-024', 'DEMO-00018-024', 3, 2, 4, 2, 4, 'EN_LINEA', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-05 12:10:00')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00018'
ON CONFLICT DO NOTHING;

-- HMO-00019 · 15 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00019-001', 'DEMO-00019-001', 4, 2, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-30 13:52:41'),
('demo-00019-002', 'DEMO-00019-002', 3, 3, 4, 3, 3, 'TELEFONICO', '{NO_CONTESTARON,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-12-02 16:44:09'),
('demo-00019-003', 'DEMO-00019-003', 4, 2, 4, 2, 4, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-09-21 09:58:07'),
('demo-00019-004', 'DEMO-00019-004', 3, 3, 2, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-07-23 10:35:42'),
('demo-00019-005', 'DEMO-00019-005', 4, 4, 3, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-08-08 17:28:32'),
('demo-00019-006', 'DEMO-00019-006', 4, 2, 4, 4, 4, 'EN_LINEA', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-11-27 09:20:22'),
('demo-00019-007', 'DEMO-00019-007', 3, 3, 3, 3, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-20 16:47:16'),
('demo-00019-008', 'DEMO-00019-008', 3, 4, 2, 4, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-19 11:12:55'),
('demo-00019-009', 'DEMO-00019-009', 5, 3, 3, 2, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-13 14:57:51'),
('demo-00019-010', 'DEMO-00019-010', 4, 2, 3, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-16 16:18:01'),
('demo-00019-011', 'DEMO-00019-011', 4, 3, 2, 2, 4, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-23 08:42:23'),
('demo-00019-012', 'DEMO-00019-012', 4, 4, 4, 2, 4, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-29 14:31:31'),
('demo-00019-013', 'DEMO-00019-013', 3, 3, 2, 4, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-26 14:13:58'),
('demo-00019-014', 'DEMO-00019-014', 3, 4, 2, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-08-09 14:49:06'),
('demo-00019-015', 'DEMO-00019-015', 3, 4, 3, 2, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-11-22 12:21:13')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00019'
ON CONFLICT DO NOTHING;

-- HMO-00025 · 10 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00025-001', 'DEMO-00025-001', 4, 3, 3, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-08-23 12:36:51'),
('demo-00025-002', 'DEMO-00025-002', 5, 5, 4, 2, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-07-12 13:55:04'),
('demo-00025-003', 'DEMO-00025-003', 5, 4, 3, 4, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-11-04 13:08:29'),
('demo-00025-004', 'DEMO-00025-004', 5, 5, 4, 4, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-05 08:40:30'),
('demo-00025-005', 'DEMO-00025-005', 4, 3, 3, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-06-22 11:01:34'),
('demo-00025-006', 'DEMO-00025-006', 4, 4, 3, 2, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-21 11:22:30'),
('demo-00025-007', 'DEMO-00025-007', 5, 3, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-11-05 17:47:54'),
('demo-00025-008', 'DEMO-00025-008', 4, 4, 3, 2, 5, 'EN_LINEA', '{SIN_RESPUESTA,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-21 14:25:31'),
('demo-00025-009', 'DEMO-00025-009', 4, 4, 2, 2, 3, 'TELEFONICO', '{NO_CONTESTARON,HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-09 10:03:20'),
('demo-00025-010', 'DEMO-00025-010', 3, 4, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-24 11:09:09')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00025'
ON CONFLICT DO NOTHING;

-- HMO-00026 · 7 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00026-001', 'DEMO-00026-001', 4, 4, 3, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-11 15:39:15'),
('demo-00026-002', 'DEMO-00026-002', 4, 4, 4, 3, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-15 17:13:49'),
('demo-00026-003', 'DEMO-00026-003', 4, 3, 4, 4, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-16 12:39:18'),
('demo-00026-004', 'DEMO-00026-004', 5, 5, 5, 3, 5, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-28 12:45:22'),
('demo-00026-005', 'DEMO-00026-005', 5, 4, 4, 3, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-09 17:15:10'),
('demo-00026-006', 'DEMO-00026-006', 4, 5, 5, 5, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-08-20 08:50:08'),
('demo-00026-007', 'DEMO-00026-007', 5, 4, 3, 4, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-18 08:02:26')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00026'
ON CONFLICT DO NOTHING;

-- HMO-00030 · 8 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00030-001', 'DEMO-00030-001', 4, 3, 4, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-15 09:28:00'),
('demo-00030-002', 'DEMO-00030-002', 4, 5, 4, 4, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-11 10:29:20'),
('demo-00030-003', 'DEMO-00030-003', 5, 3, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-10 12:28:36'),
('demo-00030-004', 'DEMO-00030-004', 5, 3, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-31 09:05:45'),
('demo-00030-005', 'DEMO-00030-005', 5, 4, 4, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-27 10:25:09'),
('demo-00030-006', 'DEMO-00030-006', 5, 5, 4, 3, 4, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-28 11:14:43'),
('demo-00030-007', 'DEMO-00030-007', 4, 4, 4, 4, 3, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-19 15:49:38'),
('demo-00030-008', 'DEMO-00030-008', 5, 3, 4, 4, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-12 08:26:44')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00030'
ON CONFLICT DO NOTHING;

-- HMO-00033 · 21 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00033-001', 'DEMO-00033-001', 5, 3, 3, 4, 2, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-22 09:39:50'),
('demo-00033-002', 'DEMO-00033-002', 5, 3, 3, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-07-27 09:12:33'),
('demo-00033-003', 'DEMO-00033-003', 4, 4, 4, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-10-31 14:19:05'),
('demo-00033-004', 'DEMO-00033-004', 3, 4, 4, 2, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-18 09:43:49'),
('demo-00033-005', 'DEMO-00033-005', 3, 2, 3, 3, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-10-25 08:12:54'),
('demo-00033-006', 'DEMO-00033-006', 3, 2, 4, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-19 09:55:33'),
('demo-00033-007', 'DEMO-00033-007', 3, 3, 3, 2, 3, 'EN_LINEA', '{COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-12 12:47:20'),
('demo-00033-008', 'DEMO-00033-008', 4, 4, 2, 2, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-14 09:33:15'),
('demo-00033-009', 'DEMO-00033-009', 4, 3, 4, 4, 5, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-12 13:46:04'),
('demo-00033-010', 'DEMO-00033-010', 3, 4, 3, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-23 12:39:51'),
('demo-00033-011', 'DEMO-00033-011', 4, 2, 4, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-12-10 13:13:04'),
('demo-00033-012', 'DEMO-00033-012', 4, 3, 3, 2, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-08-26 15:02:45'),
('demo-00033-013', 'DEMO-00033-013', 4, 3, 2, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-09-09 14:39:44'),
('demo-00033-014', 'DEMO-00033-014', 3, 4, 4, 3, 5, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-11-06 17:23:21'),
('demo-00033-015', 'DEMO-00033-015', 3, 4, 4, 2, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-16 17:32:02'),
('demo-00033-016', 'DEMO-00033-016', 4, 4, 4, 2, 5, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-09-28 12:30:45'),
('demo-00033-017', 'DEMO-00033-017', 5, 4, 2, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-20 09:03:46'),
('demo-00033-018', 'DEMO-00033-018', 4, 4, 3, 3, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-29 17:43:18'),
('demo-00033-019', 'DEMO-00033-019', 3, 3, 4, 2, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-31 10:04:25'),
('demo-00033-020', 'DEMO-00033-020', 3, 4, 3, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-09-29 08:13:12'),
('demo-00033-021', 'DEMO-00033-021', 5, 4, 3, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-12-05 15:54:09')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00033'
ON CONFLICT DO NOTHING;

-- HMO-00034 · 15 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00034-001', 'DEMO-00034-001', 4, 4, 3, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-13 14:08:21'),
('demo-00034-002', 'DEMO-00034-002', 4, 4, 2, 4, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-27 15:44:40'),
('demo-00034-003', 'DEMO-00034-003', 3, 3, 4, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-05 13:57:46'),
('demo-00034-004', 'DEMO-00034-004', 4, 3, 4, 3, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-10-01 16:32:21'),
('demo-00034-005', 'DEMO-00034-005', 4, 3, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-22 11:53:23'),
('demo-00034-006', 'DEMO-00034-006', 4, 3, 4, 2, 5, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-07-23 08:20:42'),
('demo-00034-007', 'DEMO-00034-007', 5, 3, 3, 3, 5, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-08-20 09:36:18'),
('demo-00034-008', 'DEMO-00034-008', 4, 3, 4, 3, 4, 'EN_LINEA', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-27 08:23:00'),
('demo-00034-009', 'DEMO-00034-009', 5, 3, 4, 4, 3, 'EN_LINEA', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-08-27 16:41:25'),
('demo-00034-010', 'DEMO-00034-010', 4, 4, 3, 3, 5, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-17 15:25:50'),
('demo-00034-011', 'DEMO-00034-011', 4, 3, 2, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-25 14:22:04'),
('demo-00034-012', 'DEMO-00034-012', 5, 4, 2, 3, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-10-26 10:56:35'),
('demo-00034-013', 'DEMO-00034-013', 3, 4, 4, 4, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-11-08 12:21:12'),
('demo-00034-014', 'DEMO-00034-014', 5, 3, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-25 12:00:40'),
('demo-00034-015', 'DEMO-00034-015', 4, 3, 3, 3, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-07-17 09:28:29')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00034'
ON CONFLICT DO NOTHING;

-- HMO-00035 · 22 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00035-001', 'DEMO-00035-001', 3, 3, 3, 4, 3, 'EN_LINEA', '{}', true, NULL, 'SIN_COMENTARIO', '2026-10-08 17:45:08'),
('demo-00035-002', 'DEMO-00035-002', 4, 3, 4, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-21 08:53:13'),
('demo-00035-003', 'DEMO-00035-003', 4, 3, 4, 3, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-08-06 12:06:48'),
('demo-00035-004', 'DEMO-00035-004', 4, 3, 4, 2, 5, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-11-08 13:07:45'),
('demo-00035-005', 'DEMO-00035-005', 5, 3, 3, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-26 11:11:32'),
('demo-00035-006', 'DEMO-00035-006', 4, 3, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-20 10:50:11'),
('demo-00035-007', 'DEMO-00035-007', 3, 2, 3, 2, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-08-30 15:11:28'),
('demo-00035-008', 'DEMO-00035-008', 4, 3, 2, 3, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-29 14:48:54'),
('demo-00035-009', 'DEMO-00035-009', 4, 4, 2, 3, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-11-05 10:08:40'),
('demo-00035-010', 'DEMO-00035-010', 4, 4, 2, 4, 3, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-06-23 08:22:12'),
('demo-00035-011', 'DEMO-00035-011', 5, 4, 4, 2, 3, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-24 11:39:14'),
('demo-00035-012', 'DEMO-00035-012', 4, 3, 3, 2, 3, 'TELEFONICO', '{COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-11-26 10:38:12'),
('demo-00035-013', 'DEMO-00035-013', 5, 3, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-04 11:08:27'),
('demo-00035-014', 'DEMO-00035-014', 4, 3, 3, 4, 5, 'EN_LINEA', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-11-02 09:08:49'),
('demo-00035-015', 'DEMO-00035-015', 4, 4, 3, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-03 13:54:05'),
('demo-00035-016', 'DEMO-00035-016', 4, 2, 4, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-11-13 13:45:56'),
('demo-00035-017', 'DEMO-00035-017', 3, 3, 4, 2, 5, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-11-17 15:06:42'),
('demo-00035-018', 'DEMO-00035-018', 4, 3, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-12 17:25:35'),
('demo-00035-019', 'DEMO-00035-019', 4, 3, 4, 3, 5, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-11-19 16:16:00'),
('demo-00035-020', 'DEMO-00035-020', 5, 3, 2, 3, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-17 16:44:58'),
('demo-00035-021', 'DEMO-00035-021', 5, 3, 2, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-12-03 13:57:14'),
('demo-00035-022', 'DEMO-00035-022', 3, 4, 3, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-09 09:12:52')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00035'
ON CONFLICT DO NOTHING;

-- HMO-00039 · 8 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00039-001', 'DEMO-00039-001', 4, 4, 3, 3, 5, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', true, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-08-01 15:53:46'),
('demo-00039-002', 'DEMO-00039-002', 3, 3, 2, 3, 5, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-22 11:04:55'),
('demo-00039-003', 'DEMO-00039-003', 5, 4, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-19 10:54:21'),
('demo-00039-004', 'DEMO-00039-004', 3, 5, 4, 4, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-27 10:37:00'),
('demo-00039-005', 'DEMO-00039-005', 5, 5, 4, 4, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-02 09:49:56'),
('demo-00039-006', 'DEMO-00039-006', 4, 4, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-09-14 13:49:19'),
('demo-00039-007', 'DEMO-00039-007', 5, 5, 4, 3, 5, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-04 16:58:12'),
('demo-00039-008', 'DEMO-00039-008', 5, 4, 3, 4, 5, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-02 12:08:31')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00039'
ON CONFLICT DO NOTHING;

-- HMO-00041 · 24 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00041-001', 'DEMO-00041-001', 3, 3, 3, 3, 2, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-08 14:41:18'),
('demo-00041-002', 'DEMO-00041-002', 5, 3, 2, 2, 3, 'EN_LINEA', '{PLATAFORMA_FALLA}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-08-22 14:18:56'),
('demo-00041-003', 'DEMO-00041-003', 3, 3, 3, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-22 15:05:58'),
('demo-00041-004', 'DEMO-00041-004', 4, 3, 3, 3, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-10-17 14:11:23'),
('demo-00041-005', 'DEMO-00041-005', 4, 2, 2, 3, 2, 'TELEFONICO', '{SIN_RESPUESTA,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-23 15:03:04'),
('demo-00041-006', 'DEMO-00041-006', 3, 4, 3, 3, 3, 'TELEFONICO', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-10-11 11:07:51'),
('demo-00041-007', 'DEMO-00041-007', 3, 2, 4, 4, 4, 'PRESENCIAL', '{}', true, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-10-28 15:28:33'),
('demo-00041-008', 'DEMO-00041-008', 4, 3, 4, 4, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-09-02 12:27:18'),
('demo-00041-009', 'DEMO-00041-009', 4, 4, 2, 3, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-27 09:13:10'),
('demo-00041-010', 'DEMO-00041-010', 4, 3, 3, 2, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-02 11:34:50'),
('demo-00041-011', 'DEMO-00041-011', 5, 3, 3, 2, 3, 'EN_LINEA', '{SIN_RESPUESTA}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-09-03 08:02:03'),
('demo-00041-012', 'DEMO-00041-012', 3, 3, 3, 3, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-24 13:58:18'),
('demo-00041-013', 'DEMO-00041-013', 5, 4, 3, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-29 13:58:39'),
('demo-00041-014', 'DEMO-00041-014', 4, 3, 4, 4, 5, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-13 13:06:41'),
('demo-00041-015', 'DEMO-00041-015', 4, 3, 4, 3, 5, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-06 15:38:14'),
('demo-00041-016', 'DEMO-00041-016', 3, 3, 3, 4, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-08 10:02:49'),
('demo-00041-017', 'DEMO-00041-017', 3, 4, 3, 2, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-16 12:31:11'),
('demo-00041-018', 'DEMO-00041-018', 4, 4, 4, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-10-11 11:33:01'),
('demo-00041-019', 'DEMO-00041-019', 5, 4, 3, 2, 4, 'EN_LINEA', '{SIN_RESPUESTA}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-06-25 15:28:28'),
('demo-00041-020', 'DEMO-00041-020', 3, 4, 2, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-01 12:44:06'),
('demo-00041-021', 'DEMO-00041-021', 5, 3, 3, 4, 5, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-09-22 11:27:00'),
('demo-00041-022', 'DEMO-00041-022', 3, 4, 3, 4, 2, 'TELEFONICO', '{NO_CONTESTARON,SIN_RESPUESTA,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-10-29 11:06:12'),
('demo-00041-023', 'DEMO-00041-023', 4, 3, 3, 4, 4, 'TELEFONICO', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-03 15:35:20'),
('demo-00041-024', 'DEMO-00041-024', 4, 2, 2, 2, 3, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA,TUVO_QUE_IR_EN_PERSONA}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-10-04 16:27:00')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00041'
ON CONFLICT DO NOTHING;

-- HMO-00044 · 17 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00044-001', 'DEMO-00044-001', 5, 4, 4, 4, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-09 13:26:48'),
('demo-00044-002', 'DEMO-00044-002', 3, 4, 4, 3, 4, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-19 09:31:12'),
('demo-00044-003', 'DEMO-00044-003', 3, 4, 4, 3, 4, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-24 11:50:01'),
('demo-00044-004', 'DEMO-00044-004', 3, 5, 2, 2, 3, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-11-24 13:55:43'),
('demo-00044-005', 'DEMO-00044-005', 4, 3, 4, 4, 5, 'EN_LINEA', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-12-10 17:13:06'),
('demo-00044-006', 'DEMO-00044-006', 4, 5, 3, 4, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-15 17:50:15'),
('demo-00044-007', 'DEMO-00044-007', 3, 3, 4, 4, 5, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-07-18 17:12:52'),
('demo-00044-008', 'DEMO-00044-008', 5, 4, 4, 4, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-08-06 08:00:35'),
('demo-00044-009', 'DEMO-00044-009', 4, 4, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-15 15:39:06'),
('demo-00044-010', 'DEMO-00044-010', 3, 4, 3, 4, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-17 10:22:43'),
('demo-00044-011', 'DEMO-00044-011', 3, 3, 3, 2, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-27 11:59:43'),
('demo-00044-012', 'DEMO-00044-012', 4, 4, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-20 09:42:15'),
('demo-00044-013', 'DEMO-00044-013', 4, 4, 3, 3, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-21 17:37:04'),
('demo-00044-014', 'DEMO-00044-014', 4, 5, 5, 3, 5, 'PRESENCIAL', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-08-03 16:11:56'),
('demo-00044-015', 'DEMO-00044-015', 3, 3, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-25 10:03:04'),
('demo-00044-016', 'DEMO-00044-016', 5, 5, 3, 4, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-20 17:00:21'),
('demo-00044-017', 'DEMO-00044-017', 4, 4, 2, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-25 17:47:24')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00044'
ON CONFLICT DO NOTHING;

-- HMO-00045 · 13 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00045-001', 'DEMO-00045-001', 5, 2, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-12-13 13:59:35'),
('demo-00045-002', 'DEMO-00045-002', 3, 3, 3, 4, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-07 09:07:38'),
('demo-00045-003', 'DEMO-00045-003', 4, 5, 4, 3, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-10-10 09:58:37'),
('demo-00045-004', 'DEMO-00045-004', 4, 4, 2, 4, 3, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-08-31 17:55:28'),
('demo-00045-005', 'DEMO-00045-005', 3, 4, 2, 2, 4, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-15 15:10:33'),
('demo-00045-006', 'DEMO-00045-006', 3, 3, 4, 2, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-11 16:51:24'),
('demo-00045-007', 'DEMO-00045-007', 4, 4, 3, 4, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-25 15:11:51'),
('demo-00045-008', 'DEMO-00045-008', 5, 3, 4, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-01 15:30:03'),
('demo-00045-009', 'DEMO-00045-009', 5, 4, 4, 3, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-08-18 16:41:10'),
('demo-00045-010', 'DEMO-00045-010', 4, 4, 3, 3, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-21 12:44:00'),
('demo-00045-011', 'DEMO-00045-011', 5, 3, 4, 2, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', true, NULL, 'SIN_COMENTARIO', '2026-07-30 16:43:53'),
('demo-00045-012', 'DEMO-00045-012', 4, 3, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-14 15:12:34'),
('demo-00045-013', 'DEMO-00045-013', 4, 3, 4, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-07-22 09:02:16')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00045'
ON CONFLICT DO NOTHING;

-- HMO-00048 · 10 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00048-001', 'DEMO-00048-001', 3, 2, 3, 4, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-11-17 16:39:30'),
('demo-00048-002', 'DEMO-00048-002', 4, 3, 4, 3, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-08 15:41:38'),
('demo-00048-003', 'DEMO-00048-003', 3, 3, 4, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-17 08:47:16'),
('demo-00048-004', 'DEMO-00048-004', 3, 3, 4, 2, 2, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-07 16:25:46'),
('demo-00048-005', 'DEMO-00048-005', 5, 4, 3, 4, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-11-02 08:31:18'),
('demo-00048-006', 'DEMO-00048-006', 4, 2, 2, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-10 09:19:37'),
('demo-00048-007', 'DEMO-00048-007', 3, 3, 3, 4, 2, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-09-09 11:59:09'),
('demo-00048-008', 'DEMO-00048-008', 4, 3, 4, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-10-23 16:02:01'),
('demo-00048-009', 'DEMO-00048-009', 3, 2, 3, 3, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-11-07 15:20:22'),
('demo-00048-010', 'DEMO-00048-010', 5, 3, 3, 2, 4, 'TELEFONICO', '{SIN_RESPUESTA}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-06-25 09:54:21')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00048'
ON CONFLICT DO NOTHING;

-- HMO-00052 · 18 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00052-001', 'DEMO-00052-001', 4, 4, 2, 3, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-27 14:03:41'),
('demo-00052-002', 'DEMO-00052-002', 4, 3, 2, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-02 09:04:24'),
('demo-00052-003', 'DEMO-00052-003', 4, 2, 3, 2, 2, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-14 15:47:16'),
('demo-00052-004', 'DEMO-00052-004', 4, 3, 2, 2, 3, 'TELEFONICO', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-11-01 16:00:04'),
('demo-00052-005', 'DEMO-00052-005', 3, 2, 2, 4, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-29 17:00:34'),
('demo-00052-006', 'DEMO-00052-006', 3, 3, 2, 2, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-02 09:37:12'),
('demo-00052-007', 'DEMO-00052-007', 4, 4, 3, 2, 4, 'EN_LINEA', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-04 08:50:28'),
('demo-00052-008', 'DEMO-00052-008', 4, 4, 2, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-07-09 16:36:46'),
('demo-00052-009', 'DEMO-00052-009', 3, 2, 2, 2, 2, 'TELEFONICO', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-08-17 10:09:37'),
('demo-00052-010', 'DEMO-00052-010', 2, 4, 3, 3, 3, 'EN_LINEA', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-06-28 14:18:09'),
('demo-00052-011', 'DEMO-00052-011', 2, 2, 2, 2, 3, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-04 12:26:28'),
('demo-00052-012', 'DEMO-00052-012', 3, 2, 3, 4, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-07-16 12:31:23'),
('demo-00052-013', 'DEMO-00052-013', 3, 3, 2, 4, 4, 'EN_LINEA', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-08-09 17:53:25'),
('demo-00052-014', 'DEMO-00052-014', 4, 4, 2, 3, 4, 'TELEFONICO', '{HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-11-11 16:17:30'),
('demo-00052-015', 'DEMO-00052-015', 2, 2, 3, 2, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-23 08:50:39'),
('demo-00052-016', 'DEMO-00052-016', 4, 3, 4, 3, 4, 'TELEFONICO', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-08-02 15:36:49'),
('demo-00052-017', 'DEMO-00052-017', 4, 4, 3, 3, 2, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-20 16:53:08'),
('demo-00052-018', 'DEMO-00052-018', 4, 3, 2, 2, 2, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-15 08:27:06')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00052'
ON CONFLICT DO NOTHING;

-- HMO-00058 · 21 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00058-001', 'DEMO-00058-001', 5, 2, 2, 2, 5, 'EN_LINEA', '{SIN_RESPUESTA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-26 14:14:44'),
('demo-00058-002', 'DEMO-00058-002', 3, 4, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-08 16:38:39'),
('demo-00058-003', 'DEMO-00058-003', 4, 2, 2, 3, 3, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-09 12:39:36'),
('demo-00058-004', 'DEMO-00058-004', 5, 3, 2, 2, 3, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-04 17:21:28'),
('demo-00058-005', 'DEMO-00058-005', 4, 4, 2, 2, 4, 'TELEFONICO', '{SIN_RESPUESTA,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-06-29 16:42:01'),
('demo-00058-006', 'DEMO-00058-006', 4, 3, 3, 4, 2, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-16 14:32:58'),
('demo-00058-007', 'DEMO-00058-007', 3, 3, 2, 3, 3, 'EN_LINEA', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-09-29 09:23:22'),
('demo-00058-008', 'DEMO-00058-008', 4, 3, 2, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-08-19 08:12:31'),
('demo-00058-009', 'DEMO-00058-009', 4, 3, 2, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-07-17 15:55:07'),
('demo-00058-010', 'DEMO-00058-010', 4, 2, 3, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-11 08:57:47'),
('demo-00058-011', 'DEMO-00058-011', 4, 3, 3, 2, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-09-16 09:00:08'),
('demo-00058-012', 'DEMO-00058-012', 3, 4, 4, 2, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-25 17:49:14'),
('demo-00058-013', 'DEMO-00058-013', 4, 3, 4, 4, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-29 13:55:18'),
('demo-00058-014', 'DEMO-00058-014', 5, 3, 2, 2, 3, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-07-21 11:23:20'),
('demo-00058-015', 'DEMO-00058-015', 4, 4, 3, 2, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-06-26 16:50:36'),
('demo-00058-016', 'DEMO-00058-016', 4, 3, 3, 4, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA}', true, NULL, 'SIN_COMENTARIO', '2026-06-26 15:18:33'),
('demo-00058-017', 'DEMO-00058-017', 3, 3, 2, 2, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-11-08 08:49:54'),
('demo-00058-018', 'DEMO-00058-018', 3, 3, 4, 4, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-10-15 10:05:06'),
('demo-00058-019', 'DEMO-00058-019', 4, 4, 3, 2, 4, 'EN_LINEA', '{SIN_RESPUESTA,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-09 12:31:10'),
('demo-00058-020', 'DEMO-00058-020', 4, 2, 2, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-09-29 13:12:37'),
('demo-00058-021', 'DEMO-00058-021', 3, 4, 3, 3, 3, 'TELEFONICO', '{SIN_RESPUESTA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-08 09:39:27')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00058'
ON CONFLICT DO NOTHING;

-- HMO-00059 · 8 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00059-001', 'DEMO-00059-001', 5, 3, 3, 2, 2, 'PRESENCIAL', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-11-01 17:15:47'),
('demo-00059-002', 'DEMO-00059-002', 4, 4, 2, 3, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-16 10:59:08'),
('demo-00059-003', 'DEMO-00059-003', 3, 3, 3, 3, 2, 'TELEFONICO', '{NO_CONTESTARON}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-09-08 11:55:07'),
('demo-00059-004', 'DEMO-00059-004', 3, 3, 3, 4, 3, 'EN_LINEA', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-26 09:06:44'),
('demo-00059-005', 'DEMO-00059-005', 3, 4, 3, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-02 14:29:24'),
('demo-00059-006', 'DEMO-00059-006', 4, 3, 2, 3, 4, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-15 10:38:01'),
('demo-00059-007', 'DEMO-00059-007', 3, 4, 2, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-10-21 08:31:48'),
('demo-00059-008', 'DEMO-00059-008', 3, 2, 2, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-08-24 10:47:18')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00059'
ON CONFLICT DO NOTHING;

-- HMO-00060 · 13 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00060-001', 'DEMO-00060-001', 4, 2, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-29 10:24:19'),
('demo-00060-002', 'DEMO-00060-002', 4, 3, 3, 4, 2, 'PRESENCIAL', '{}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-09-23 17:10:56'),
('demo-00060-003', 'DEMO-00060-003', 4, 3, 3, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-09 12:49:11'),
('demo-00060-004', 'DEMO-00060-004', 4, 2, 3, 2, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-08-22 13:55:58'),
('demo-00060-005', 'DEMO-00060-005', 4, 4, 3, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-23 12:32:47'),
('demo-00060-006', 'DEMO-00060-006', 4, 3, 2, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-11-29 13:11:57'),
('demo-00060-007', 'DEMO-00060-007', 3, 4, 2, 3, 2, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-25 08:40:29'),
('demo-00060-008', 'DEMO-00060-008', 3, 3, 2, 2, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-30 13:50:08'),
('demo-00060-009', 'DEMO-00060-009', 3, 3, 4, 3, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-27 15:29:02'),
('demo-00060-010', 'DEMO-00060-010', 3, 4, 2, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-14 11:25:21'),
('demo-00060-011', 'DEMO-00060-011', 3, 2, 4, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-18 09:46:20'),
('demo-00060-012', 'DEMO-00060-012', 3, 4, 3, 3, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-10 11:05:27'),
('demo-00060-013', 'DEMO-00060-013', 4, 4, 4, 4, 2, 'EN_LINEA', '{PLATAFORMA_FALLA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-14 12:52:18')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00060'
ON CONFLICT DO NOTHING;

-- HMO-00061 · 4 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00061-001', 'DEMO-00061-001', 3, 2, 3, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-30 14:02:28'),
('demo-00061-002', 'DEMO-00061-002', 4, 4, 3, 2, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-01 13:38:11'),
('demo-00061-003', 'DEMO-00061-003', 4, 2, 2, 2, 2, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-14 13:46:46'),
('demo-00061-004', 'DEMO-00061-004', 3, 3, 3, 2, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-20 10:24:49')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00061'
ON CONFLICT DO NOTHING;

-- HMO-00106 · 9 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00106-001', 'DEMO-00106-001', 3, 3, 4, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-08-22 11:15:32'),
('demo-00106-002', 'DEMO-00106-002', 4, 4, 3, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-08-21 11:01:30'),
('demo-00106-003', 'DEMO-00106-003', 4, 3, 2, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-13 15:24:54'),
('demo-00106-004', 'DEMO-00106-004', 4, 4, 2, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-10-17 16:50:28'),
('demo-00106-005', 'DEMO-00106-005', 4, 3, 4, 2, 5, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-18 15:05:14'),
('demo-00106-006', 'DEMO-00106-006', 3, 5, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-23 08:51:52'),
('demo-00106-007', 'DEMO-00106-007', 5, 3, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-09 14:11:12'),
('demo-00106-008', 'DEMO-00106-008', 4, 4, 2, 3, 3, 'PRESENCIAL', '{}', true, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-09-14 17:48:23'),
('demo-00106-009', 'DEMO-00106-009', 3, 4, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-06 11:43:13')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00106'
ON CONFLICT DO NOTHING;

-- HMO-00117 · 14 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00117-001', 'DEMO-00117-001', 3, 3, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-30 10:17:10'),
('demo-00117-002', 'DEMO-00117-002', 4, 3, 4, 3, 4, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-09-23 11:28:07'),
('demo-00117-003', 'DEMO-00117-003', 4, 3, 4, 3, 5, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-08-14 11:47:31'),
('demo-00117-004', 'DEMO-00117-004', 5, 5, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-01 10:54:40'),
('demo-00117-005', 'DEMO-00117-005', 4, 3, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-11-18 14:28:02'),
('demo-00117-006', 'DEMO-00117-006', 4, 3, 5, 3, 5, 'EN_LINEA', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-12-01 13:17:41'),
('demo-00117-007', 'DEMO-00117-007', 5, 4, 4, 3, 5, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-11-13 16:04:34'),
('demo-00117-008', 'DEMO-00117-008', 4, 3, 4, 3, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-07-01 17:32:00'),
('demo-00117-009', 'DEMO-00117-009', 5, 4, 5, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-10-17 08:00:53'),
('demo-00117-010', 'DEMO-00117-010', 4, 3, 2, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-07-06 09:16:48'),
('demo-00117-011', 'DEMO-00117-011', 5, 5, 2, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-15 13:25:49'),
('demo-00117-012', 'DEMO-00117-012', 3, 3, 2, 4, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-04 16:38:43'),
('demo-00117-013', 'DEMO-00117-013', 5, 4, 4, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-07 09:21:02'),
('demo-00117-014', 'DEMO-00117-014', 5, 4, 4, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-15 15:27:28')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00117'
ON CONFLICT DO NOTHING;

-- HMO-00124 · 26 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00124-001', 'DEMO-00124-001', 4, 4, 4, 3, 5, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-22 17:11:48'),
('demo-00124-002', 'DEMO-00124-002', 3, 2, 3, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-11 12:50:05'),
('demo-00124-003', 'DEMO-00124-003', 5, 4, 3, 4, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-02 15:17:41'),
('demo-00124-004', 'DEMO-00124-004', 4, 3, 4, 2, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-23 15:29:13'),
('demo-00124-005', 'DEMO-00124-005', 4, 4, 2, 2, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-26 09:00:01'),
('demo-00124-006', 'DEMO-00124-006', 5, 3, 4, 3, 5, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-04 08:34:41'),
('demo-00124-007', 'DEMO-00124-007', 5, 2, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-08-14 11:36:49'),
('demo-00124-008', 'DEMO-00124-008', 5, 5, 4, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-29 12:36:32'),
('demo-00124-009', 'DEMO-00124-009', 4, 4, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-02 16:01:26'),
('demo-00124-010', 'DEMO-00124-010', 4, 4, 3, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-18 09:12:02'),
('demo-00124-011', 'DEMO-00124-011', 4, 4, 4, 2, 3, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-11-10 12:53:23'),
('demo-00124-012', 'DEMO-00124-012', 4, 4, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-22 16:29:56'),
('demo-00124-013', 'DEMO-00124-013', 4, 3, 3, 2, 4, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-28 15:55:41'),
('demo-00124-014', 'DEMO-00124-014', 3, 4, 3, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-19 11:11:06'),
('demo-00124-015', 'DEMO-00124-015', 3, 3, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-25 08:58:29'),
('demo-00124-016', 'DEMO-00124-016', 4, 4, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-07 10:04:27'),
('demo-00124-017', 'DEMO-00124-017', 3, 4, 3, 4, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-07-07 13:10:12'),
('demo-00124-018', 'DEMO-00124-018', 5, 3, 3, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-24 15:07:58'),
('demo-00124-019', 'DEMO-00124-019', 3, 3, 4, 4, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-13 08:30:53'),
('demo-00124-020', 'DEMO-00124-020', 3, 4, 4, 4, 4, 'EN_LINEA', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-08-23 16:20:24'),
('demo-00124-021', 'DEMO-00124-021', 4, 2, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-12 17:23:15'),
('demo-00124-022', 'DEMO-00124-022', 4, 3, 3, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-08-15 12:51:08'),
('demo-00124-023', 'DEMO-00124-023', 3, 4, 4, 4, 2, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-08-01 10:56:36'),
('demo-00124-024', 'DEMO-00124-024', 4, 4, 4, 3, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-23 09:55:36'),
('demo-00124-025', 'DEMO-00124-025', 5, 2, 3, 4, 4, 'EN_LINEA', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-26 15:10:19'),
('demo-00124-026', 'DEMO-00124-026', 5, 3, 4, 4, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-12-12 14:18:31')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00124'
ON CONFLICT DO NOTHING;

-- HMO-00128 · 8 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00128-001', 'DEMO-00128-001', 4, 2, 3, 3, 2, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-08 17:39:14'),
('demo-00128-002', 'DEMO-00128-002', 3, 4, 3, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-14 10:10:02'),
('demo-00128-003', 'DEMO-00128-003', 4, 3, 3, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-07-13 14:58:47'),
('demo-00128-004', 'DEMO-00128-004', 4, 2, 2, 3, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', true, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-11-25 10:28:15'),
('demo-00128-005', 'DEMO-00128-005', 4, 4, 2, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-11 10:17:18'),
('demo-00128-006', 'DEMO-00128-006', 3, 2, 3, 3, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-11 11:32:12'),
('demo-00128-007', 'DEMO-00128-007', 3, 3, 2, 3, 4, 'TELEFONICO', '{SIN_RESPUESTA,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-19 12:47:40'),
('demo-00128-008', 'DEMO-00128-008', 3, 2, 3, 4, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-24 14:10:31')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00128'
ON CONFLICT DO NOTHING;

-- HMO-00129 · 12 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00129-001', 'DEMO-00129-001', 2, 4, 2, 2, 2, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-11 10:52:24'),
('demo-00129-002', 'DEMO-00129-002', 3, 3, 3, 3, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-28 16:48:29'),
('demo-00129-003', 'DEMO-00129-003', 2, 3, 2, 3, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-10-23 16:36:48'),
('demo-00129-004', 'DEMO-00129-004', 2, 2, 2, 3, 3, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-10-12 14:25:51'),
('demo-00129-005', 'DEMO-00129-005', 4, 3, 3, 3, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-18 08:37:04'),
('demo-00129-006', 'DEMO-00129-006', 2, 3, 2, 3, 2, 'PRESENCIAL', '{}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-08-30 10:13:32'),
('demo-00129-007', 'DEMO-00129-007', 2, 3, 3, 2, 4, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-07-06 14:51:02'),
('demo-00129-008', 'DEMO-00129-008', 2, 3, 3, 3, 2, 'PRESENCIAL', '{}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-08-31 15:43:33'),
('demo-00129-009', 'DEMO-00129-009', 3, 2, 4, 2, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-23 13:00:17'),
('demo-00129-010', 'DEMO-00129-010', 3, 3, 1, 2, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-30 15:02:28'),
('demo-00129-011', 'DEMO-00129-011', 3, 3, 1, 2, 3, 'TELEFONICO', '{NO_CONTESTARON,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-11-17 08:23:28'),
('demo-00129-012', 'DEMO-00129-012', 4, 3, 2, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-10-02 11:49:37')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00129'
ON CONFLICT DO NOTHING;

-- HMO-00131 · 12 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00131-001', 'DEMO-00131-001', 4, 3, 3, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-05 12:59:14'),
('demo-00131-002', 'DEMO-00131-002', 4, 4, 2, 3, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-11 15:02:16'),
('demo-00131-003', 'DEMO-00131-003', 4, 3, 2, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', true, NULL, 'SIN_COMENTARIO', '2026-08-01 11:48:48'),
('demo-00131-004', 'DEMO-00131-004', 3, 3, 2, 2, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-13 12:17:03'),
('demo-00131-005', 'DEMO-00131-005', 2, 2, 4, 3, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-04 09:23:17'),
('demo-00131-006', 'DEMO-00131-006', 4, 2, 2, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-06 11:04:27'),
('demo-00131-007', 'DEMO-00131-007', 3, 3, 2, 3, 2, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-18 15:40:55'),
('demo-00131-008', 'DEMO-00131-008', 4, 3, 3, 4, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-16 16:41:06'),
('demo-00131-009', 'DEMO-00131-009', 3, 4, 3, 2, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-09-16 14:35:02'),
('demo-00131-010', 'DEMO-00131-010', 3, 2, 4, 2, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR,SIN_RESPUESTA,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-18 15:04:34'),
('demo-00131-011', 'DEMO-00131-011', 3, 2, 3, 3, 3, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-05 10:52:59'),
('demo-00131-012', 'DEMO-00131-012', 5, 3, 2, 2, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-15 09:00:47')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00131'
ON CONFLICT DO NOTHING;

-- HMO-00133 · 19 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00133-001', 'DEMO-00133-001', 4, 2, 2, 2, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-09-04 15:13:29'),
('demo-00133-002', 'DEMO-00133-002', 4, 4, 2, 3, 2, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-03 15:05:08'),
('demo-00133-003', 'DEMO-00133-003', 2, 3, 4, 2, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-18 11:27:30'),
('demo-00133-004', 'DEMO-00133-004', 3, 2, 4, 3, 3, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-09 13:37:44'),
('demo-00133-005', 'DEMO-00133-005', 4, 3, 2, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-29 10:13:10'),
('demo-00133-006', 'DEMO-00133-006', 3, 4, 3, 3, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-26 11:54:38'),
('demo-00133-007', 'DEMO-00133-007', 2, 3, 2, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-31 16:44:54'),
('demo-00133-008', 'DEMO-00133-008', 4, 2, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-03 12:16:45'),
('demo-00133-009', 'DEMO-00133-009', 4, 2, 3, 4, 2, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-09 16:04:12'),
('demo-00133-010', 'DEMO-00133-010', 4, 2, 4, 3, 2, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-01 08:37:29'),
('demo-00133-011', 'DEMO-00133-011', 3, 2, 3, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-23 14:40:14'),
('demo-00133-012', 'DEMO-00133-012', 4, 2, 2, 3, 3, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-11-13 16:21:43'),
('demo-00133-013', 'DEMO-00133-013', 3, 2, 2, 2, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-23 16:35:22'),
('demo-00133-014', 'DEMO-00133-014', 4, 3, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-06 14:27:08'),
('demo-00133-015', 'DEMO-00133-015', 3, 2, 3, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-23 13:32:19'),
('demo-00133-016', 'DEMO-00133-016', 4, 2, 2, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-08 17:20:29'),
('demo-00133-017', 'DEMO-00133-017', 3, 2, 3, 3, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR,COSTOS_EXCESIVOS}', true, NULL, 'SIN_COMENTARIO', '2026-07-23 15:26:29'),
('demo-00133-018', 'DEMO-00133-018', 4, 4, 4, 1, 4, 'PRESENCIAL', '{FILAS_LARGAS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-07-20 11:18:49'),
('demo-00133-019', 'DEMO-00133-019', 4, 2, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', true, NULL, 'SIN_COMENTARIO', '2026-10-21 08:28:17')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00133'
ON CONFLICT DO NOTHING;

-- HMO-00135 · 9 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00135-001', 'DEMO-00135-001', 4, 4, 2, 2, 2, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-28 12:35:12'),
('demo-00135-002', 'DEMO-00135-002', 4, 3, 2, 4, 4, 'TELEFONICO', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-07-31 14:23:45'),
('demo-00135-003', 'DEMO-00135-003', 3, 3, 3, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-06-27 08:53:44'),
('demo-00135-004', 'DEMO-00135-004', 4, 4, 2, 2, 4, 'TELEFONICO', '{}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-11-06 10:59:22'),
('demo-00135-005', 'DEMO-00135-005', 3, 4, 2, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-30 14:35:02'),
('demo-00135-006', 'DEMO-00135-006', 4, 3, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-09-04 08:01:28'),
('demo-00135-007', 'DEMO-00135-007', 3, 3, 4, 4, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-12 09:35:11'),
('demo-00135-008', 'DEMO-00135-008', 4, 4, 4, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-09-02 14:23:43'),
('demo-00135-009', 'DEMO-00135-009', 4, 2, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-30 10:29:50')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00135'
ON CONFLICT DO NOTHING;

-- HMO-00136 · 10 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00136-001', 'DEMO-00136-001', 4, 3, 3, 3, 2, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-12-09 10:25:44'),
('demo-00136-002', 'DEMO-00136-002', 4, 4, 3, 2, 2, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-12 14:54:08'),
('demo-00136-003', 'DEMO-00136-003', 4, 4, 4, 2, 2, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-08-04 09:52:32'),
('demo-00136-004', 'DEMO-00136-004', 3, 3, 4, 2, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-11-02 13:33:53'),
('demo-00136-005', 'DEMO-00136-005', 3, 3, 2, 4, 2, 'TELEFONICO', '{NO_CONTESTARON,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-09-05 13:52:21'),
('demo-00136-006', 'DEMO-00136-006', 4, 4, 4, 3, 2, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-08-22 09:30:52'),
('demo-00136-007', 'DEMO-00136-007', 2, 3, 3, 3, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,SIN_RESPUESTA}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-08-27 15:56:14'),
('demo-00136-008', 'DEMO-00136-008', 3, 4, 3, 3, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-12 12:51:04'),
('demo-00136-009', 'DEMO-00136-009', 4, 2, 3, 3, 4, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-08-03 12:40:36'),
('demo-00136-010', 'DEMO-00136-010', 2, 3, 4, 3, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-07-05 12:32:00')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00136'
ON CONFLICT DO NOTHING;

-- HMO-00137 · 17 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00137-001', 'DEMO-00137-001', 3, 4, 2, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-06-28 17:12:34'),
('demo-00137-002', 'DEMO-00137-002', 3, 2, 1, 3, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-10-09 10:06:42'),
('demo-00137-003', 'DEMO-00137-003', 3, 3, 2, 2, 2, 'PRESENCIAL', '{FILAS_LARGAS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-06-23 14:42:52'),
('demo-00137-004', 'DEMO-00137-004', 2, 3, 2, 2, 4, 'EN_LINEA', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-14 10:00:46'),
('demo-00137-005', 'DEMO-00137-005', 3, 4, 1, 1, 2, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-02 17:39:26'),
('demo-00137-006', 'DEMO-00137-006', 2, 3, 3, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-04 10:06:59'),
('demo-00137-007', 'DEMO-00137-007', 2, 2, 3, 1, 2, 'PRESENCIAL', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-10-25 08:37:24'),
('demo-00137-008', 'DEMO-00137-008', 2, 3, 1, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-21 12:17:08'),
('demo-00137-009', 'DEMO-00137-009', 3, 3, 2, 1, 2, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', true, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-11-06 12:47:58'),
('demo-00137-010', 'DEMO-00137-010', 2, 3, 3, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-23 10:17:18'),
('demo-00137-011', 'DEMO-00137-011', 4, 3, 3, 2, 3, 'TELEFONICO', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-11-14 16:33:24'),
('demo-00137-012', 'DEMO-00137-012', 3, 2, 3, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-11-06 11:04:33'),
('demo-00137-013', 'DEMO-00137-013', 3, 2, 1, 1, 2, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-10-08 10:58:31'),
('demo-00137-014', 'DEMO-00137-014', 4, 3, 2, 1, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-02 11:33:51'),
('demo-00137-015', 'DEMO-00137-015', 3, 2, 3, 1, 2, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-27 08:31:45'),
('demo-00137-016', 'DEMO-00137-016', 3, 4, 3, 3, 3, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-12-06 17:26:04'),
('demo-00137-017', 'DEMO-00137-017', 4, 3, 3, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-09-18 15:35:36')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00137'
ON CONFLICT DO NOTHING;

-- HMO-00149 · 22 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00149-001', 'DEMO-00149-001', 3, 4, 3, 2, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-19 08:06:40'),
('demo-00149-002', 'DEMO-00149-002', 4, 3, 3, 3, 2, 'PRESENCIAL', '{FILAS_LARGAS,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-09-25 10:15:01'),
('demo-00149-003', 'DEMO-00149-003', 3, 3, 3, 2, 4, 'EN_LINEA', '{}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-07-08 14:19:55'),
('demo-00149-004', 'DEMO-00149-004', 4, 2, 3, 2, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-08 13:20:05'),
('demo-00149-005', 'DEMO-00149-005', 5, 4, 4, 2, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-07-11 10:03:17'),
('demo-00149-006', 'DEMO-00149-006', 3, 4, 3, 3, 3, 'EN_LINEA', '{}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-11-11 15:49:24'),
('demo-00149-007', 'DEMO-00149-007', 4, 2, 4, 2, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-07-23 15:00:32'),
('demo-00149-008', 'DEMO-00149-008', 4, 2, 2, 3, 2, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-12-04 11:20:45'),
('demo-00149-009', 'DEMO-00149-009', 3, 3, 3, 2, 4, 'PRESENCIAL', '{}', true, NULL, 'SIN_COMENTARIO', '2026-09-17 10:37:44'),
('demo-00149-010', 'DEMO-00149-010', 4, 3, 2, 4, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-09-13 15:57:17'),
('demo-00149-011', 'DEMO-00149-011', 3, 4, 3, 3, 2, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-01 13:20:45'),
('demo-00149-012', 'DEMO-00149-012', 4, 4, 2, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-16 12:00:33'),
('demo-00149-013', 'DEMO-00149-013', 5, 4, 4, 2, 2, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-21 10:34:30'),
('demo-00149-014', 'DEMO-00149-014', 4, 2, 2, 2, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-12 11:48:08'),
('demo-00149-015', 'DEMO-00149-015', 3, 4, 4, 4, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-21 09:45:53'),
('demo-00149-016', 'DEMO-00149-016', 4, 3, 3, 3, 4, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-15 09:54:15'),
('demo-00149-017', 'DEMO-00149-017', 4, 3, 4, 2, 2, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-06 11:21:42'),
('demo-00149-018', 'DEMO-00149-018', 4, 2, 2, 2, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-07-30 09:54:49'),
('demo-00149-019', 'DEMO-00149-019', 3, 2, 4, 2, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-07-01 15:26:50'),
('demo-00149-020', 'DEMO-00149-020', 4, 4, 3, 3, 3, 'TELEFONICO', '{}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-07-26 10:02:44'),
('demo-00149-021', 'DEMO-00149-021', 4, 2, 3, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-09 12:38:57'),
('demo-00149-022', 'DEMO-00149-022', 4, 2, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-22 13:18:26')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00149'
ON CONFLICT DO NOTHING;

-- HMO-00163 · 16 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00163-001', 'DEMO-00163-001', 3, 3, 2, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-13 08:46:48'),
('demo-00163-002', 'DEMO-00163-002', 4, 4, 3, 3, 2, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-10 10:26:17'),
('demo-00163-003', 'DEMO-00163-003', 3, 2, 4, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-24 14:54:42'),
('demo-00163-004', 'DEMO-00163-004', 3, 3, 3, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-09-21 17:32:17'),
('demo-00163-005', 'DEMO-00163-005', 4, 3, 3, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-22 10:32:52'),
('demo-00163-006', 'DEMO-00163-006', 5, 2, 4, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-06 13:28:36'),
('demo-00163-007', 'DEMO-00163-007', 4, 4, 4, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-12-06 16:53:36'),
('demo-00163-008', 'DEMO-00163-008', 3, 3, 2, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-11-18 10:43:32'),
('demo-00163-009', 'DEMO-00163-009', 5, 3, 3, 3, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-10-27 08:12:47'),
('demo-00163-010', 'DEMO-00163-010', 3, 3, 2, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-07-06 10:18:05'),
('demo-00163-011', 'DEMO-00163-011', 5, 3, 3, 2, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-11 14:16:07'),
('demo-00163-012', 'DEMO-00163-012', 3, 3, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-08-14 17:51:01'),
('demo-00163-013', 'DEMO-00163-013', 4, 4, 3, 4, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-26 14:01:50'),
('demo-00163-014', 'DEMO-00163-014', 3, 4, 3, 3, 4, 'EN_LINEA', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-06-25 10:03:40'),
('demo-00163-015', 'DEMO-00163-015', 5, 4, 2, 2, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-08-30 15:51:27'),
('demo-00163-016', 'DEMO-00163-016', 4, 3, 2, 4, 2, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-07-22 10:56:25')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00163'
ON CONFLICT DO NOTHING;

-- HMO-00167 · 2 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00167-001', 'DEMO-00167-001', 4, 4, 4, 2, 5, 'TELEFONICO', '{NO_CONTESTARON,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-07-08 14:43:00'),
('demo-00167-002', 'DEMO-00167-002', 4, 3, 5, 4, 5, 'TELEFONICO', '{}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-08-23 15:08:36')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00167'
ON CONFLICT DO NOTHING;

-- HMO-00172 · 14 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00172-001', 'DEMO-00172-001', 3, 2, 2, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-03 08:21:29'),
('demo-00172-002', 'DEMO-00172-002', 3, 3, 2, 2, 4, 'EN_LINEA', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-17 15:03:19'),
('demo-00172-003', 'DEMO-00172-003', 3, 4, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-26 15:47:05'),
('demo-00172-004', 'DEMO-00172-004', 2, 3, 4, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-26 17:48:10'),
('demo-00172-005', 'DEMO-00172-005', 3, 3, 3, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-07-02 17:55:00'),
('demo-00172-006', 'DEMO-00172-006', 4, 2, 2, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-27 15:43:23'),
('demo-00172-007', 'DEMO-00172-007', 2, 4, 4, 1, 2, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-23 16:33:34'),
('demo-00172-008', 'DEMO-00172-008', 3, 3, 3, 2, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-17 16:18:45'),
('demo-00172-009', 'DEMO-00172-009', 4, 2, 4, 2, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-27 09:57:57'),
('demo-00172-010', 'DEMO-00172-010', 3, 3, 2, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-11-28 13:03:44'),
('demo-00172-011', 'DEMO-00172-011', 4, 2, 3, 2, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-06-23 17:44:55'),
('demo-00172-012', 'DEMO-00172-012', 3, 3, 3, 2, 3, 'EN_LINEA', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-08-19 15:45:24'),
('demo-00172-013', 'DEMO-00172-013', 3, 4, 2, 2, 3, 'TELEFONICO', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-13 17:06:02'),
('demo-00172-014', 'DEMO-00172-014', 4, 4, 3, 3, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-12-14 16:13:27')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00172'
ON CONFLICT DO NOTHING;

-- HMO-00174 · 16 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00174-001', 'DEMO-00174-001', 4, 3, 3, 2, 4, 'EN_LINEA', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-10-10 14:52:42'),
('demo-00174-002', 'DEMO-00174-002', 3, 4, 4, 2, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-13 09:15:23'),
('demo-00174-003', 'DEMO-00174-003', 3, 3, 4, 3, 2, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-09-23 15:59:42'),
('demo-00174-004', 'DEMO-00174-004', 5, 3, 4, 3, 2, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-08-05 12:42:05'),
('demo-00174-005', 'DEMO-00174-005', 4, 3, 4, 2, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-21 08:57:46'),
('demo-00174-006', 'DEMO-00174-006', 5, 3, 3, 2, 2, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-06-25 10:27:28'),
('demo-00174-007', 'DEMO-00174-007', 3, 2, 2, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-17 14:18:01'),
('demo-00174-008', 'DEMO-00174-008', 3, 2, 3, 2, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-06 15:21:46'),
('demo-00174-009', 'DEMO-00174-009', 4, 4, 3, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-07 14:23:07'),
('demo-00174-010', 'DEMO-00174-010', 3, 3, 2, 2, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-10-12 11:26:35'),
('demo-00174-011', 'DEMO-00174-011', 3, 4, 3, 2, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-25 15:01:23'),
('demo-00174-012', 'DEMO-00174-012', 4, 3, 4, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-08 09:03:01'),
('demo-00174-013', 'DEMO-00174-013', 3, 3, 4, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-21 14:33:30'),
('demo-00174-014', 'DEMO-00174-014', 4, 3, 2, 2, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-18 10:23:06'),
('demo-00174-015', 'DEMO-00174-015', 4, 4, 3, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-06-19 15:55:18'),
('demo-00174-016', 'DEMO-00174-016', 5, 3, 4, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-09-18 17:33:33')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00174'
ON CONFLICT DO NOTHING;

-- HMO-00175 · 2 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00175-001', 'DEMO-00175-001', 4, 3, 3, 3, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-08 14:01:55'),
('demo-00175-002', 'DEMO-00175-002', 4, 4, 2, 4, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-12-03 08:13:29')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00175'
ON CONFLICT DO NOTHING;

-- HMO-00178 · 24 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00178-001', 'DEMO-00178-001', 4, 4, 3, 3, 2, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-31 16:04:35'),
('demo-00178-002', 'DEMO-00178-002', 3, 3, 2, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-06 13:38:38'),
('demo-00178-003', 'DEMO-00178-003', 4, 4, 3, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-10-09 17:22:40'),
('demo-00178-004', 'DEMO-00178-004', 4, 4, 4, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-10-04 12:56:40'),
('demo-00178-005', 'DEMO-00178-005', 3, 2, 4, 3, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-21 13:57:50'),
('demo-00178-006', 'DEMO-00178-006', 4, 3, 2, 2, 2, 'TELEFONICO', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-08-21 10:48:56'),
('demo-00178-007', 'DEMO-00178-007', 3, 4, 2, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-08-24 17:04:44'),
('demo-00178-008', 'DEMO-00178-008', 3, 2, 4, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-06 13:24:46'),
('demo-00178-009', 'DEMO-00178-009', 3, 3, 2, 4, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-10-12 15:58:12'),
('demo-00178-010', 'DEMO-00178-010', 4, 4, 3, 3, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-06-28 12:45:10'),
('demo-00178-011', 'DEMO-00178-011', 4, 4, 4, 4, 2, 'TELEFONICO', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', true, NULL, 'SIN_COMENTARIO', '2026-09-30 15:52:46'),
('demo-00178-012', 'DEMO-00178-012', 2, 3, 3, 4, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-09-20 09:18:35'),
('demo-00178-013', 'DEMO-00178-013', 5, 4, 3, 3, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-09 10:29:58'),
('demo-00178-014', 'DEMO-00178-014', 4, 3, 3, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-11 11:51:02'),
('demo-00178-015', 'DEMO-00178-015', 3, 4, 2, 4, 3, 'TELEFONICO', '{NO_CONTESTARON,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-11-08 10:16:37'),
('demo-00178-016', 'DEMO-00178-016', 3, 2, 3, 3, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-22 17:58:43'),
('demo-00178-017', 'DEMO-00178-017', 4, 4, 3, 3, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR,SIN_RESPUESTA}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-07-13 13:52:16'),
('demo-00178-018', 'DEMO-00178-018', 4, 3, 2, 3, 3, 'EN_LINEA', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-10-05 13:46:41'),
('demo-00178-019', 'DEMO-00178-019', 3, 2, 2, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-09-30 13:45:55'),
('demo-00178-020', 'DEMO-00178-020', 3, 4, 2, 4, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-09 08:26:55'),
('demo-00178-021', 'DEMO-00178-021', 4, 4, 2, 4, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-10-15 15:19:06'),
('demo-00178-022', 'DEMO-00178-022', 4, 4, 2, 4, 2, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-17 08:37:02'),
('demo-00178-023', 'DEMO-00178-023', 3, 2, 2, 3, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-15 09:07:04'),
('demo-00178-024', 'DEMO-00178-024', 4, 2, 2, 3, 4, 'EN_LINEA', '{PLATAFORMA_FALLA}', false, NULL, 'SIN_COMENTARIO', '2026-10-16 08:19:16')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00178'
ON CONFLICT DO NOTHING;

-- HMO-00180 · 21 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00180-001', 'DEMO-00180-001', 3, 2, 4, 3, 4, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-09 09:55:16'),
('demo-00180-002', 'DEMO-00180-002', 3, 4, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-08-11 10:47:24'),
('demo-00180-003', 'DEMO-00180-003', 5, 4, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-28 11:38:38'),
('demo-00180-004', 'DEMO-00180-004', 4, 4, 4, 3, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-07-07 09:22:44'),
('demo-00180-005', 'DEMO-00180-005', 3, 4, 2, 3, 5, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-08-25 09:16:31'),
('demo-00180-006', 'DEMO-00180-006', 4, 4, 4, 2, 3, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-10 16:23:26'),
('demo-00180-007', 'DEMO-00180-007', 5, 2, 3, 2, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-06 08:48:27'),
('demo-00180-008', 'DEMO-00180-008', 4, 4, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-09-12 11:39:32'),
('demo-00180-009', 'DEMO-00180-009', 4, 3, 4, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-20 13:23:50'),
('demo-00180-010', 'DEMO-00180-010', 3, 3, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-23 11:07:31'),
('demo-00180-011', 'DEMO-00180-011', 3, 2, 4, 2, 2, 'EN_LINEA', '{DIFICIL_ENCONTRAR}', false, NULL, 'SIN_COMENTARIO', '2026-10-12 13:33:22'),
('demo-00180-012', 'DEMO-00180-012', 3, 4, 3, 2, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-22 17:13:45'),
('demo-00180-013', 'DEMO-00180-013', 3, 4, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-23 10:02:33'),
('demo-00180-014', 'DEMO-00180-014', 4, 2, 4, 3, 4, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-08-05 09:54:50'),
('demo-00180-015', 'DEMO-00180-015', 4, 3, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-09-06 09:56:42'),
('demo-00180-016', 'DEMO-00180-016', 4, 4, 2, 2, 4, 'EN_LINEA', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-06-28 08:21:54'),
('demo-00180-017', 'DEMO-00180-017', 3, 2, 3, 3, 3, 'EN_LINEA', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-25 14:14:14'),
('demo-00180-018', 'DEMO-00180-018', 4, 2, 4, 4, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-30 13:20:45'),
('demo-00180-019', 'DEMO-00180-019', 4, 3, 4, 2, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,TUVO_QUE_IR_EN_PERSONA}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-12-04 14:56:46'),
('demo-00180-020', 'DEMO-00180-020', 3, 2, 2, 2, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-10-14 16:57:48'),
('demo-00180-021', 'DEMO-00180-021', 4, 4, 2, 2, 5, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-29 14:15:43')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00180'
ON CONFLICT DO NOTHING;

-- HMO-00181 · 11 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00181-001', 'DEMO-00181-001', 4, 4, 4, 4, 4, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-11-30 15:34:13'),
('demo-00181-002', 'DEMO-00181-002', 3, 3, 2, 3, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-19 11:15:18'),
('demo-00181-003', 'DEMO-00181-003', 5, 3, 4, 3, 4, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-11-08 12:01:53'),
('demo-00181-004', 'DEMO-00181-004', 4, 3, 2, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-11-18 12:00:29'),
('demo-00181-005', 'DEMO-00181-005', 4, 3, 4, 2, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-10 08:50:43'),
('demo-00181-006', 'DEMO-00181-006', 3, 3, 3, 4, 2, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-15 08:33:25'),
('demo-00181-007', 'DEMO-00181-007', 5, 4, 4, 4, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-26 14:51:46'),
('demo-00181-008', 'DEMO-00181-008', 4, 2, 2, 2, 4, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-05 13:06:23'),
('demo-00181-009', 'DEMO-00181-009', 3, 3, 4, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-06 12:54:00'),
('demo-00181-010', 'DEMO-00181-010', 3, 3, 3, 3, 3, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-14 15:16:22'),
('demo-00181-011', 'DEMO-00181-011', 4, 3, 3, 2, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-28 10:33:24')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00181'
ON CONFLICT DO NOTHING;

-- HMO-00185 · 4 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00185-001', 'DEMO-00185-001', 3, 3, 3, 1, 2, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-11-28 08:55:45'),
('demo-00185-002', 'DEMO-00185-002', 3, 2, 3, 3, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-17 12:16:48'),
('demo-00185-003', 'DEMO-00185-003', 3, 2, 4, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-01 14:12:26'),
('demo-00185-004', 'DEMO-00185-004', 4, 3, 2, 2, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-11-23 16:05:44')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00185'
ON CONFLICT DO NOTHING;

-- HMO-00186 · 18 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00186-001', 'DEMO-00186-001', 2, 3, 4, 4, 3, 'TELEFONICO', '{SIN_RESPUESTA}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-08-04 08:18:09'),
('demo-00186-002', 'DEMO-00186-002', 3, 3, 2, 3, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-05 17:56:24'),
('demo-00186-003', 'DEMO-00186-003', 3, 4, 2, 3, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-08 15:33:37'),
('demo-00186-004', 'DEMO-00186-004', 4, 2, 4, 2, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', true, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-06-29 12:50:53'),
('demo-00186-005', 'DEMO-00186-005', 4, 4, 2, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-09 14:16:17'),
('demo-00186-006', 'DEMO-00186-006', 4, 3, 2, 2, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-08-10 17:11:59'),
('demo-00186-007', 'DEMO-00186-007', 3, 3, 2, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-08-30 14:02:34'),
('demo-00186-008', 'DEMO-00186-008', 3, 3, 4, 3, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-26 14:19:49'),
('demo-00186-009', 'DEMO-00186-009', 4, 3, 3, 2, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-02 14:35:49'),
('demo-00186-010', 'DEMO-00186-010', 3, 2, 3, 2, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-18 09:02:53'),
('demo-00186-011', 'DEMO-00186-011', 4, 3, 3, 3, 2, 'TELEFONICO', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', true, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-11-07 13:13:15'),
('demo-00186-012', 'DEMO-00186-012', 3, 2, 2, 3, 4, 'TELEFONICO', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-10-30 16:33:36'),
('demo-00186-013', 'DEMO-00186-013', 4, 3, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-10-20 09:55:15'),
('demo-00186-014', 'DEMO-00186-014', 4, 4, 3, 2, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-07-04 12:59:52'),
('demo-00186-015', 'DEMO-00186-015', 2, 3, 3, 1, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-03 16:43:04'),
('demo-00186-016', 'DEMO-00186-016', 3, 3, 3, 3, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-09-30 08:40:14'),
('demo-00186-017', 'DEMO-00186-017', 4, 3, 3, 3, 4, 'EN_LINEA', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-30 17:54:26'),
('demo-00186-018', 'DEMO-00186-018', 3, 4, 2, 1, 2, 'EN_LINEA', '{COSTOS_EXCESIVOS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-12-04 16:03:20')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00186'
ON CONFLICT DO NOTHING;

-- HMO-00187 · 21 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00187-001', 'DEMO-00187-001', 5, 3, 4, 4, 2, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-06-24 09:39:02'),
('demo-00187-002', 'DEMO-00187-002', 3, 4, 4, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-08-07 10:20:53'),
('demo-00187-003', 'DEMO-00187-003', 4, 3, 3, 2, 5, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-11-06 16:51:45'),
('demo-00187-004', 'DEMO-00187-004', 4, 3, 4, 3, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-20 16:19:48'),
('demo-00187-005', 'DEMO-00187-005', 4, 4, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-07-04 08:05:18'),
('demo-00187-006', 'DEMO-00187-006', 5, 4, 3, 2, 2, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-07-11 17:50:16'),
('demo-00187-007', 'DEMO-00187-007', 3, 4, 3, 3, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-10-02 16:13:44'),
('demo-00187-008', 'DEMO-00187-008', 4, 4, 4, 4, 4, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-08-14 10:18:14'),
('demo-00187-009', 'DEMO-00187-009', 3, 4, 4, 4, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-21 11:59:21'),
('demo-00187-010', 'DEMO-00187-010', 3, 2, 2, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-16 12:18:21'),
('demo-00187-011', 'DEMO-00187-011', 4, 3, 3, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-11-25 10:30:50'),
('demo-00187-012', 'DEMO-00187-012', 4, 2, 3, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-28 09:37:44'),
('demo-00187-013', 'DEMO-00187-013', 3, 4, 2, 2, 4, 'TELEFONICO', '{SIN_RESPUESTA,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-11-06 14:53:25'),
('demo-00187-014', 'DEMO-00187-014', 3, 4, 3, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-05 11:39:24'),
('demo-00187-015', 'DEMO-00187-015', 4, 2, 3, 4, 4, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-27 15:32:56'),
('demo-00187-016', 'DEMO-00187-016', 4, 3, 4, 3, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-17 13:44:39'),
('demo-00187-017', 'DEMO-00187-017', 3, 4, 3, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-21 11:22:58'),
('demo-00187-018', 'DEMO-00187-018', 3, 2, 2, 2, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-31 15:32:32'),
('demo-00187-019', 'DEMO-00187-019', 4, 2, 3, 2, 2, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-09-21 16:18:30'),
('demo-00187-020', 'DEMO-00187-020', 3, 2, 3, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-26 09:48:43'),
('demo-00187-021', 'DEMO-00187-021', 5, 3, 2, 4, 2, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-08-23 12:48:14')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00187'
ON CONFLICT DO NOTHING;

-- HMO-00190 · 26 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00190-001', 'DEMO-00190-001', 3, 2, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', true, NULL, 'SIN_COMENTARIO', '2026-11-13 17:09:00'),
('demo-00190-002', 'DEMO-00190-002', 3, 3, 3, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-11-07 16:14:21'),
('demo-00190-003', 'DEMO-00190-003', 3, 3, 3, 3, 4, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-11-22 13:12:41'),
('demo-00190-004', 'DEMO-00190-004', 4, 3, 3, 3, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-10-06 08:13:02'),
('demo-00190-005', 'DEMO-00190-005', 4, 4, 2, 2, 3, 'TELEFONICO', '{SIN_RESPUESTA,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-07-30 13:50:23'),
('demo-00190-006', 'DEMO-00190-006', 5, 4, 4, 3, 5, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-28 10:22:17'),
('demo-00190-007', 'DEMO-00190-007', 4, 3, 4, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-06 10:29:18'),
('demo-00190-008', 'DEMO-00190-008', 4, 2, 3, 4, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-15 11:07:09'),
('demo-00190-009', 'DEMO-00190-009', 4, 3, 3, 3, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-09-06 13:54:47'),
('demo-00190-010', 'DEMO-00190-010', 3, 3, 2, 2, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-14 12:34:41'),
('demo-00190-011', 'DEMO-00190-011', 3, 2, 4, 3, 3, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-15 11:35:01'),
('demo-00190-012', 'DEMO-00190-012', 4, 3, 3, 4, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-10 09:43:25'),
('demo-00190-013', 'DEMO-00190-013', 5, 4, 3, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-25 12:30:26'),
('demo-00190-014', 'DEMO-00190-014', 4, 4, 4, 2, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-08-21 14:32:26'),
('demo-00190-015', 'DEMO-00190-015', 5, 2, 4, 3, 2, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-09-29 11:06:43'),
('demo-00190-016', 'DEMO-00190-016', 5, 3, 4, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-26 17:19:47'),
('demo-00190-017', 'DEMO-00190-017', 4, 4, 3, 2, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-08-24 16:12:21'),
('demo-00190-018', 'DEMO-00190-018', 5, 3, 3, 2, 4, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-29 12:47:32'),
('demo-00190-019', 'DEMO-00190-019', 4, 4, 2, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-08-02 14:14:27'),
('demo-00190-020', 'DEMO-00190-020', 3, 4, 3, 2, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-12-04 10:46:25'),
('demo-00190-021', 'DEMO-00190-021', 4, 4, 3, 3, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-03 12:59:37'),
('demo-00190-022', 'DEMO-00190-022', 3, 4, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-06-30 13:42:20'),
('demo-00190-023', 'DEMO-00190-023', 3, 3, 2, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-29 10:15:47'),
('demo-00190-024', 'DEMO-00190-024', 4, 3, 3, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-25 09:31:51'),
('demo-00190-025', 'DEMO-00190-025', 5, 2, 2, 4, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-07 15:36:53'),
('demo-00190-026', 'DEMO-00190-026', 3, 4, 2, 4, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-11 14:12:35')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00190'
ON CONFLICT DO NOTHING;

-- HMO-00192 · 13 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00192-001', 'DEMO-00192-001', 3, 3, 3, 2, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-08-20 09:46:13'),
('demo-00192-002', 'DEMO-00192-002', 4, 3, 3, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-05 09:09:12'),
('demo-00192-003', 'DEMO-00192-003', 4, 4, 3, 2, 4, 'TELEFONICO', '{NO_CONTESTARON}', false, NULL, 'SIN_COMENTARIO', '2026-08-18 15:31:38'),
('demo-00192-004', 'DEMO-00192-004', 4, 4, 2, 3, 4, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-05 13:17:39'),
('demo-00192-005', 'DEMO-00192-005', 3, 3, 3, 4, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-10 11:45:10'),
('demo-00192-006', 'DEMO-00192-006', 4, 3, 2, 2, 2, 'TELEFONICO', '{}', true, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-09-21 12:35:35'),
('demo-00192-007', 'DEMO-00192-007', 4, 2, 2, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-25 16:25:05'),
('demo-00192-008', 'DEMO-00192-008', 4, 3, 3, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-10-22 17:05:44'),
('demo-00192-009', 'DEMO-00192-009', 4, 4, 2, 3, 4, 'EN_LINEA', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-29 11:42:47'),
('demo-00192-010', 'DEMO-00192-010', 3, 2, 3, 4, 4, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-12-03 12:11:01'),
('demo-00192-011', 'DEMO-00192-011', 5, 2, 4, 4, 3, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-20 13:05:36'),
('demo-00192-012', 'DEMO-00192-012', 4, 3, 4, 4, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-23 15:01:13'),
('demo-00192-013', 'DEMO-00192-013', 5, 4, 4, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-19 10:55:13')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00192'
ON CONFLICT DO NOTHING;

-- HMO-00195 · 18 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00195-001', 'DEMO-00195-001', 4, 3, 3, 2, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-20 09:27:59'),
('demo-00195-002', 'DEMO-00195-002', 2, 2, 3, 2, 3, 'EN_LINEA', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-10-18 17:32:01'),
('demo-00195-003', 'DEMO-00195-003', 4, 2, 1, 2, 2, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-15 17:28:21'),
('demo-00195-004', 'DEMO-00195-004', 3, 3, 3, 4, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-11-28 12:41:01'),
('demo-00195-005', 'DEMO-00195-005', 4, 2, 2, 2, 3, 'EN_LINEA', '{PLATAFORMA_FALLA}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-10-10 09:47:09'),
('demo-00195-006', 'DEMO-00195-006', 3, 2, 4, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-15 09:00:58'),
('demo-00195-007', 'DEMO-00195-007', 4, 3, 3, 4, 4, 'TELEFONICO', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-03 16:57:15'),
('demo-00195-008', 'DEMO-00195-008', 2, 4, 2, 4, 3, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-09-18 12:01:34'),
('demo-00195-009', 'DEMO-00195-009', 4, 3, 2, 3, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-11-04 08:19:10'),
('demo-00195-010', 'DEMO-00195-010', 4, 4, 2, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-08 11:16:11'),
('demo-00195-011', 'DEMO-00195-011', 4, 2, 2, 1, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-16 15:05:50'),
('demo-00195-012', 'DEMO-00195-012', 3, 2, 3, 2, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-06-22 16:24:08'),
('demo-00195-013', 'DEMO-00195-013', 3, 3, 3, 3, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-08-14 16:53:03'),
('demo-00195-014', 'DEMO-00195-014', 3, 4, 2, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-07-28 16:45:44'),
('demo-00195-015', 'DEMO-00195-015', 4, 3, 3, 3, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-05 09:20:47'),
('demo-00195-016', 'DEMO-00195-016', 3, 3, 2, 2, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-10 15:03:38'),
('demo-00195-017', 'DEMO-00195-017', 3, 2, 4, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-25 13:30:56'),
('demo-00195-018', 'DEMO-00195-018', 4, 3, 2, 2, 2, 'TELEFONICO', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-09-29 11:34:14')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00195'
ON CONFLICT DO NOTHING;

-- HMO-00196 · 12 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00196-001', 'DEMO-00196-001', 3, 2, 3, 2, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,SIN_RESPUESTA}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-11-17 17:06:07'),
('demo-00196-002', 'DEMO-00196-002', 3, 4, 2, 4, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-08-17 14:38:06'),
('demo-00196-003', 'DEMO-00196-003', 5, 3, 3, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-12-12 11:01:33'),
('demo-00196-004', 'DEMO-00196-004', 3, 4, 2, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-02 08:21:16'),
('demo-00196-005', 'DEMO-00196-005', 4, 2, 2, 2, 4, 'TELEFONICO', '{}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-07-16 09:35:13'),
('demo-00196-006', 'DEMO-00196-006', 3, 4, 2, 3, 3, 'EN_LINEA', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-10-24 15:01:38'),
('demo-00196-007', 'DEMO-00196-007', 4, 3, 2, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-08-23 10:14:15'),
('demo-00196-008', 'DEMO-00196-008', 5, 4, 2, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-02 17:56:19'),
('demo-00196-009', 'DEMO-00196-009', 4, 4, 3, 4, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR}', false, NULL, 'SIN_COMENTARIO', '2026-08-05 08:26:14'),
('demo-00196-010', 'DEMO-00196-010', 4, 4, 3, 2, 5, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-07-15 10:27:41'),
('demo-00196-011', 'DEMO-00196-011', 4, 4, 4, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-30 16:15:12'),
('demo-00196-012', 'DEMO-00196-012', 5, 3, 2, 2, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-05 17:55:00')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00196'
ON CONFLICT DO NOTHING;

-- HMO-00197 · 25 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00197-001', 'DEMO-00197-001', 5, 3, 3, 2, 4, 'TELEFONICO', '{HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-08-25 17:52:35'),
('demo-00197-002', 'DEMO-00197-002', 3, 2, 2, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-12 14:58:06'),
('demo-00197-003', 'DEMO-00197-003', 4, 2, 3, 3, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-05 15:31:43'),
('demo-00197-004', 'DEMO-00197-004', 3, 3, 3, 3, 2, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-20 11:40:59'),
('demo-00197-005', 'DEMO-00197-005', 3, 2, 4, 2, 4, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-16 17:37:57'),
('demo-00197-006', 'DEMO-00197-006', 4, 3, 2, 3, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-15 14:52:27'),
('demo-00197-007', 'DEMO-00197-007', 4, 4, 2, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-25 16:19:15'),
('demo-00197-008', 'DEMO-00197-008', 4, 3, 3, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-13 15:17:23'),
('demo-00197-009', 'DEMO-00197-009', 4, 3, 3, 2, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-15 12:14:12'),
('demo-00197-010', 'DEMO-00197-010', 4, 4, 3, 2, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-29 15:18:04'),
('demo-00197-011', 'DEMO-00197-011', 4, 3, 4, 2, 2, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-11 15:10:39'),
('demo-00197-012', 'DEMO-00197-012', 3, 4, 3, 2, 3, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-12-10 15:11:37'),
('demo-00197-013', 'DEMO-00197-013', 3, 3, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-30 11:58:36'),
('demo-00197-014', 'DEMO-00197-014', 5, 2, 3, 2, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-21 11:59:15'),
('demo-00197-015', 'DEMO-00197-015', 3, 4, 2, 2, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-10-26 14:38:45'),
('demo-00197-016', 'DEMO-00197-016', 3, 2, 4, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-08-12 17:08:55'),
('demo-00197-017', 'DEMO-00197-017', 3, 4, 2, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-01 17:56:18'),
('demo-00197-018', 'DEMO-00197-018', 4, 3, 2, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-26 13:45:42'),
('demo-00197-019', 'DEMO-00197-019', 4, 3, 4, 2, 2, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA,HORARIO_RESTRINGIDO}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-08-17 10:00:33'),
('demo-00197-020', 'DEMO-00197-020', 4, 4, 4, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-04 16:23:04'),
('demo-00197-021', 'DEMO-00197-021', 4, 4, 2, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-02 16:02:51'),
('demo-00197-022', 'DEMO-00197-022', 3, 3, 2, 2, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-07-04 17:05:45'),
('demo-00197-023', 'DEMO-00197-023', 4, 4, 4, 3, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,SIN_RESPUESTA}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-09-20 11:41:52'),
('demo-00197-024', 'DEMO-00197-024', 3, 3, 3, 3, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-06 08:29:35'),
('demo-00197-025', 'DEMO-00197-025', 4, 3, 2, 3, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-08-23 08:11:21')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00197'
ON CONFLICT DO NOTHING;

-- HMO-00199 · 16 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00199-001', 'DEMO-00199-001', 3, 3, 3, 4, 4, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-04 09:33:48'),
('demo-00199-002', 'DEMO-00199-002', 3, 4, 2, 4, 3, 'TELEFONICO', '{NO_CONTESTARON,HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-09-14 16:50:51'),
('demo-00199-003', 'DEMO-00199-003', 5, 4, 3, 4, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-12 16:33:10'),
('demo-00199-004', 'DEMO-00199-004', 4, 3, 4, 3, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-24 17:17:13'),
('demo-00199-005', 'DEMO-00199-005', 4, 3, 3, 3, 3, 'TELEFONICO', '{COSTOS_EXCESIVOS}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-10-23 08:57:19'),
('demo-00199-006', 'DEMO-00199-006', 5, 3, 3, 2, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-02 11:53:26'),
('demo-00199-007', 'DEMO-00199-007', 4, 4, 3, 2, 5, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-28 16:21:27'),
('demo-00199-008', 'DEMO-00199-008', 5, 2, 4, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-15 16:35:57'),
('demo-00199-009', 'DEMO-00199-009', 4, 3, 4, 2, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-18 17:53:27'),
('demo-00199-010', 'DEMO-00199-010', 5, 4, 3, 3, 3, 'TELEFONICO', '{HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-07-23 11:01:33'),
('demo-00199-011', 'DEMO-00199-011', 4, 3, 2, 2, 5, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-24 10:47:45'),
('demo-00199-012', 'DEMO-00199-012', 3, 3, 4, 3, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-31 11:55:27'),
('demo-00199-013', 'DEMO-00199-013', 3, 3, 4, 2, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-09-28 08:46:33'),
('demo-00199-014', 'DEMO-00199-014', 3, 3, 4, 3, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,HORARIO_RESTRINGIDO}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-11-27 10:42:51'),
('demo-00199-015', 'DEMO-00199-015', 4, 3, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-23 10:05:05'),
('demo-00199-016', 'DEMO-00199-016', 5, 3, 2, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-29 16:04:03')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00199'
ON CONFLICT DO NOTHING;

-- HMO-00200 · 26 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00200-001', 'DEMO-00200-001', 5, 2, 3, 2, 4, 'PRESENCIAL', '{}', true, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-07-11 11:18:30'),
('demo-00200-002', 'DEMO-00200-002', 5, 3, 3, 2, 3, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-24 17:39:28'),
('demo-00200-003', 'DEMO-00200-003', 4, 3, 4, 3, 3, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-28 13:53:09'),
('demo-00200-004', 'DEMO-00200-004', 3, 3, 2, 2, 3, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-10-28 16:53:19'),
('demo-00200-005', 'DEMO-00200-005', 3, 4, 4, 2, 2, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-04 08:00:40'),
('demo-00200-006', 'DEMO-00200-006', 3, 3, 2, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-09 14:28:11'),
('demo-00200-007', 'DEMO-00200-007', 4, 2, 3, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-01 14:40:06'),
('demo-00200-008', 'DEMO-00200-008', 4, 4, 3, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-09-02 13:58:31'),
('demo-00200-009', 'DEMO-00200-009', 4, 2, 2, 2, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-12-15 14:45:10'),
('demo-00200-010', 'DEMO-00200-010', 4, 3, 3, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-15 08:11:10'),
('demo-00200-011', 'DEMO-00200-011', 4, 4, 2, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-25 17:05:34'),
('demo-00200-012', 'DEMO-00200-012', 4, 3, 4, 2, 5, 'PRESENCIAL', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-07-29 11:50:00'),
('demo-00200-013', 'DEMO-00200-013', 4, 3, 4, 2, 3, 'TELEFONICO', '{NO_CONTESTARON}', false, NULL, 'SIN_COMENTARIO', '2026-12-05 15:08:23'),
('demo-00200-014', 'DEMO-00200-014', 5, 3, 3, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-11 10:51:04'),
('demo-00200-015', 'DEMO-00200-015', 4, 4, 4, 3, 3, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-20 10:55:28'),
('demo-00200-016', 'DEMO-00200-016', 4, 2, 3, 4, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-10-07 08:20:14'),
('demo-00200-017', 'DEMO-00200-017', 4, 3, 3, 4, 3, 'EN_LINEA', '{}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-07-06 11:23:53'),
('demo-00200-018', 'DEMO-00200-018', 4, 4, 4, 3, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-11-06 15:58:30'),
('demo-00200-019', 'DEMO-00200-019', 4, 4, 2, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-04 17:46:20'),
('demo-00200-020', 'DEMO-00200-020', 3, 4, 3, 2, 4, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-08-21 17:41:40'),
('demo-00200-021', 'DEMO-00200-021', 4, 4, 3, 4, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-17 15:03:35'),
('demo-00200-022', 'DEMO-00200-022', 4, 4, 2, 4, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-14 14:28:21'),
('demo-00200-023', 'DEMO-00200-023', 3, 4, 3, 4, 3, 'TELEFONICO', '{}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-10-27 08:00:51'),
('demo-00200-024', 'DEMO-00200-024', 5, 3, 4, 2, 4, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-15 16:34:43'),
('demo-00200-025', 'DEMO-00200-025', 3, 2, 2, 2, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-07-30 17:51:08'),
('demo-00200-026', 'DEMO-00200-026', 5, 3, 4, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-03 13:00:56')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00200'
ON CONFLICT DO NOTHING;

-- HMO-00202 · 21 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00202-001', 'DEMO-00202-001', 3, 3, 4, 4, 2, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-08-19 17:07:06'),
('demo-00202-002', 'DEMO-00202-002', 5, 4, 4, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-06 09:29:30'),
('demo-00202-003', 'DEMO-00202-003', 5, 3, 2, 4, 5, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-19 10:49:05'),
('demo-00202-004', 'DEMO-00202-004', 4, 3, 4, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', true, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-09-21 15:37:15'),
('demo-00202-005', 'DEMO-00202-005', 3, 4, 3, 2, 4, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-08-19 15:12:56'),
('demo-00202-006', 'DEMO-00202-006', 3, 4, 2, 4, 4, 'TELEFONICO', '{NO_CONTESTARON,HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-09-14 09:51:55'),
('demo-00202-007', 'DEMO-00202-007', 5, 4, 3, 3, 5, 'TELEFONICO', '{NO_CONTESTARON}', false, NULL, 'SIN_COMENTARIO', '2026-09-05 12:29:48'),
('demo-00202-008', 'DEMO-00202-008', 3, 3, 3, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-29 15:46:28'),
('demo-00202-009', 'DEMO-00202-009', 3, 3, 2, 3, 4, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-20 16:40:17'),
('demo-00202-010', 'DEMO-00202-010', 4, 3, 2, 3, 3, 'TELEFONICO', '{SIN_RESPUESTA,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-08-07 17:25:00'),
('demo-00202-011', 'DEMO-00202-011', 4, 4, 4, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-09 13:33:37'),
('demo-00202-012', 'DEMO-00202-012', 3, 3, 3, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-11-04 12:16:04'),
('demo-00202-013', 'DEMO-00202-013', 3, 2, 2, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-07-11 12:00:37'),
('demo-00202-014', 'DEMO-00202-014', 3, 2, 4, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-16 16:29:08'),
('demo-00202-015', 'DEMO-00202-015', 4, 4, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-15 09:03:14'),
('demo-00202-016', 'DEMO-00202-016', 3, 4, 4, 2, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-23 11:08:43'),
('demo-00202-017', 'DEMO-00202-017', 5, 4, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-11-28 12:22:30'),
('demo-00202-018', 'DEMO-00202-018', 3, 4, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-08-30 16:32:35'),
('demo-00202-019', 'DEMO-00202-019', 5, 4, 3, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-09 11:19:29'),
('demo-00202-020', 'DEMO-00202-020', 5, 2, 4, 3, 3, 'TELEFONICO', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-11-10 12:59:18'),
('demo-00202-021', 'DEMO-00202-021', 3, 3, 2, 4, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-23 09:39:49')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00202'
ON CONFLICT DO NOTHING;

-- HMO-00203 · 2 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00203-001', 'DEMO-00203-001', 4, 2, 2, 3, 4, 'TELEFONICO', '{HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-13 13:47:03'),
('demo-00203-002', 'DEMO-00203-002', 2, 3, 3, 2, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR}', false, NULL, 'SIN_COMENTARIO', '2026-10-04 12:16:53')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00203'
ON CONFLICT DO NOTHING;

-- HMO-00204 · 16 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00204-001', 'DEMO-00204-001', 3, 3, 4, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-19 09:30:14'),
('demo-00204-002', 'DEMO-00204-002', 5, 3, 3, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-25 10:02:39'),
('demo-00204-003', 'DEMO-00204-003', 4, 3, 3, 3, 5, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-10-30 08:38:21'),
('demo-00204-004', 'DEMO-00204-004', 4, 2, 2, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-22 13:58:32'),
('demo-00204-005', 'DEMO-00204-005', 3, 4, 4, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-06-29 08:28:17'),
('demo-00204-006', 'DEMO-00204-006', 4, 2, 2, 2, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-27 17:54:32'),
('demo-00204-007', 'DEMO-00204-007', 3, 2, 4, 2, 5, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-11 10:32:39'),
('demo-00204-008', 'DEMO-00204-008', 3, 4, 3, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-12-12 08:52:13'),
('demo-00204-009', 'DEMO-00204-009', 4, 4, 2, 4, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-19 11:38:47'),
('demo-00204-010', 'DEMO-00204-010', 4, 3, 3, 2, 3, 'TELEFONICO', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-12-14 13:31:36'),
('demo-00204-011', 'DEMO-00204-011', 4, 4, 2, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-12 14:27:45'),
('demo-00204-012', 'DEMO-00204-012', 3, 3, 3, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-10-29 15:53:33'),
('demo-00204-013', 'DEMO-00204-013', 4, 3, 3, 3, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-05 09:30:18'),
('demo-00204-014', 'DEMO-00204-014', 3, 2, 3, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-10-18 16:18:33'),
('demo-00204-015', 'DEMO-00204-015', 2, 4, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-05 09:04:33'),
('demo-00204-016', 'DEMO-00204-016', 3, 3, 2, 3, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR}', false, NULL, 'SIN_COMENTARIO', '2026-08-24 15:55:03')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00204'
ON CONFLICT DO NOTHING;

-- HMO-00205 · 6 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00205-001', 'DEMO-00205-001', 3, 3, 2, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-25 09:17:31'),
('demo-00205-002', 'DEMO-00205-002', 3, 2, 3, 3, 2, 'PRESENCIAL', '{FILAS_LARGAS,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-08-19 15:53:21'),
('demo-00205-003', 'DEMO-00205-003', 4, 2, 3, 3, 4, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-20 08:20:17'),
('demo-00205-004', 'DEMO-00205-004', 5, 3, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-09-09 10:22:11'),
('demo-00205-005', 'DEMO-00205-005', 3, 4, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-05 13:34:04'),
('demo-00205-006', 'DEMO-00205-006', 5, 4, 2, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-11 12:18:41')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00205'
ON CONFLICT DO NOTHING;

-- HMO-00210 · 7 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00210-001', 'DEMO-00210-001', 4, 3, 2, 3, 2, 'TELEFONICO', '{SIN_RESPUESTA,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-04 11:55:15'),
('demo-00210-002', 'DEMO-00210-002', 3, 2, 4, 3, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-11 11:12:41'),
('demo-00210-003', 'DEMO-00210-003', 3, 2, 3, 3, 2, 'PRESENCIAL', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-07-22 11:22:37'),
('demo-00210-004', 'DEMO-00210-004', 3, 4, 4, 2, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-08-01 17:46:24'),
('demo-00210-005', 'DEMO-00210-005', 4, 3, 3, 2, 3, 'EN_LINEA', '{NINGUNO}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-11-09 16:46:03'),
('demo-00210-006', 'DEMO-00210-006', 5, 2, 2, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-15 09:11:58'),
('demo-00210-007', 'DEMO-00210-007', 3, 3, 2, 3, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-06 16:09:06')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00210'
ON CONFLICT DO NOTHING;

-- HMO-00211 · 6 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00211-001', 'DEMO-00211-001', 3, 4, 4, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-24 17:46:42'),
('demo-00211-002', 'DEMO-00211-002', 3, 3, 3, 3, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-11 14:18:17'),
('demo-00211-003', 'DEMO-00211-003', 4, 2, 2, 2, 2, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-13 11:54:12'),
('demo-00211-004', 'DEMO-00211-004', 4, 3, 2, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-08-21 08:41:50'),
('demo-00211-005', 'DEMO-00211-005', 3, 4, 2, 3, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-08-12 08:43:41'),
('demo-00211-006', 'DEMO-00211-006', 5, 3, 2, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-27 14:50:57')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00211'
ON CONFLICT DO NOTHING;

-- HMO-00214 · 14 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00214-001', 'DEMO-00214-001', 3, 4, 3, 3, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR,SIN_RESPUESTA}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-11-09 12:27:20'),
('demo-00214-002', 'DEMO-00214-002', 3, 4, 2, 4, 3, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-10-20 15:34:38'),
('demo-00214-003', 'DEMO-00214-003', 4, 3, 2, 4, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-08-08 08:59:15'),
('demo-00214-004', 'DEMO-00214-004', 3, 3, 4, 2, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-20 13:13:07'),
('demo-00214-005', 'DEMO-00214-005', 3, 3, 2, 4, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-14 09:48:34'),
('demo-00214-006', 'DEMO-00214-006', 4, 3, 4, 2, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-29 12:09:30'),
('demo-00214-007', 'DEMO-00214-007', 4, 4, 4, 4, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-07-04 10:03:05'),
('demo-00214-008', 'DEMO-00214-008', 5, 4, 3, 3, 3, 'TELEFONICO', '{SIN_RESPUESTA,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-07-23 12:35:32'),
('demo-00214-009', 'DEMO-00214-009', 5, 4, 2, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-08-28 17:36:30'),
('demo-00214-010', 'DEMO-00214-010', 5, 3, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-11-03 15:29:44'),
('demo-00214-011', 'DEMO-00214-011', 4, 2, 2, 4, 3, 'TELEFONICO', '{}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-07-15 17:20:59'),
('demo-00214-012', 'DEMO-00214-012', 4, 4, 3, 2, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-20 11:36:06'),
('demo-00214-013', 'DEMO-00214-013', 3, 3, 2, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-10-25 08:58:03'),
('demo-00214-014', 'DEMO-00214-014', 3, 2, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-07 08:57:56')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00214'
ON CONFLICT DO NOTHING;

-- HMO-00219 · 17 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00219-001', 'DEMO-00219-001', 5, 4, 3, 4, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-09-22 09:44:08'),
('demo-00219-002', 'DEMO-00219-002', 4, 3, 4, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-20 14:11:44'),
('demo-00219-003', 'DEMO-00219-003', 3, 4, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-09-19 16:02:19'),
('demo-00219-004', 'DEMO-00219-004', 3, 4, 3, 3, 2, 'PRESENCIAL', '{FILAS_LARGAS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-13 15:17:34'),
('demo-00219-005', 'DEMO-00219-005', 3, 3, 2, 4, 3, 'TELEFONICO', '{HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-11-20 15:53:23'),
('demo-00219-006', 'DEMO-00219-006', 3, 2, 3, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-12 12:22:36'),
('demo-00219-007', 'DEMO-00219-007', 4, 3, 2, 2, 5, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-05 16:43:11'),
('demo-00219-008', 'DEMO-00219-008', 5, 3, 2, 3, 4, 'TELEFONICO', '{SIN_RESPUESTA,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-07-10 12:22:09'),
('demo-00219-009', 'DEMO-00219-009', 3, 2, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-10-04 13:03:32'),
('demo-00219-010', 'DEMO-00219-010', 3, 3, 4, 2, 4, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-11-02 13:14:54'),
('demo-00219-011', 'DEMO-00219-011', 4, 4, 4, 2, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-19 17:24:43'),
('demo-00219-012', 'DEMO-00219-012', 3, 3, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-11-21 16:16:40'),
('demo-00219-013', 'DEMO-00219-013', 3, 3, 2, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-01 08:55:23'),
('demo-00219-014', 'DEMO-00219-014', 3, 3, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-22 16:41:06'),
('demo-00219-015', 'DEMO-00219-015', 5, 2, 3, 4, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-23 12:18:02'),
('demo-00219-016', 'DEMO-00219-016', 4, 3, 4, 2, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-11-27 14:21:59'),
('demo-00219-017', 'DEMO-00219-017', 3, 4, 4, 4, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-12-01 15:44:23')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00219'
ON CONFLICT DO NOTHING;

-- HMO-00220 · 17 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00220-001', 'DEMO-00220-001', 3, 4, 3, 2, 3, 'TELEFONICO', '{NO_CONTESTARON}', false, NULL, 'SIN_COMENTARIO', '2026-07-20 08:55:23'),
('demo-00220-002', 'DEMO-00220-002', 4, 3, 2, 2, 2, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-06-28 12:07:07'),
('demo-00220-003', 'DEMO-00220-003', 4, 3, 2, 3, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-10-04 08:56:23'),
('demo-00220-004', 'DEMO-00220-004', 4, 3, 3, 3, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-08 17:58:12'),
('demo-00220-005', 'DEMO-00220-005', 3, 2, 3, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-05 12:33:44'),
('demo-00220-006', 'DEMO-00220-006', 4, 2, 3, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-13 09:27:46'),
('demo-00220-007', 'DEMO-00220-007', 3, 2, 3, 2, 3, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-08-15 11:55:54'),
('demo-00220-008', 'DEMO-00220-008', 4, 3, 3, 3, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-08-31 17:35:09'),
('demo-00220-009', 'DEMO-00220-009', 3, 2, 2, 3, 2, 'PRESENCIAL', '{}', true, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-11-14 16:25:39'),
('demo-00220-010', 'DEMO-00220-010', 4, 2, 2, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-01 13:38:19'),
('demo-00220-011', 'DEMO-00220-011', 3, 2, 3, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-10-10 12:25:00'),
('demo-00220-012', 'DEMO-00220-012', 3, 3, 4, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-08-02 08:39:01'),
('demo-00220-013', 'DEMO-00220-013', 3, 3, 2, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-28 17:50:14'),
('demo-00220-014', 'DEMO-00220-014', 2, 3, 4, 1, 4, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-08-04 08:12:36'),
('demo-00220-015', 'DEMO-00220-015', 3, 2, 3, 3, 4, 'TELEFONICO', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-12-15 15:05:30'),
('demo-00220-016', 'DEMO-00220-016', 3, 3, 3, 3, 2, 'TELEFONICO', '{HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-09-28 13:48:39'),
('demo-00220-017', 'DEMO-00220-017', 4, 2, 2, 2, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-24 12:26:07')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00220'
ON CONFLICT DO NOTHING;

-- HMO-00225 · 6 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00225-001', 'DEMO-00225-001', 3, 3, 2, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-10 17:33:04'),
('demo-00225-002', 'DEMO-00225-002', 3, 4, 3, 3, 2, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-26 17:08:21'),
('demo-00225-003', 'DEMO-00225-003', 2, 3, 2, 2, 2, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-12 09:47:50'),
('demo-00225-004', 'DEMO-00225-004', 4, 4, 2, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-29 17:09:54'),
('demo-00225-005', 'DEMO-00225-005', 3, 4, 2, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-12-07 17:38:42'),
('demo-00225-006', 'DEMO-00225-006', 4, 4, 3, 1, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-18 17:24:59')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00225'
ON CONFLICT DO NOTHING;

-- HMO-00227 · 16 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00227-001', 'DEMO-00227-001', 4, 4, 3, 4, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-24 15:29:45'),
('demo-00227-002', 'DEMO-00227-002', 4, 3, 3, 4, 2, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-11 15:19:22'),
('demo-00227-003', 'DEMO-00227-003', 5, 4, 4, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-28 13:20:16'),
('demo-00227-004', 'DEMO-00227-004', 4, 4, 2, 3, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-17 11:45:06'),
('demo-00227-005', 'DEMO-00227-005', 4, 2, 2, 3, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-16 15:50:33'),
('demo-00227-006', 'DEMO-00227-006', 4, 2, 4, 3, 5, 'TELEFONICO', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-09-03 17:52:24'),
('demo-00227-007', 'DEMO-00227-007', 5, 4, 4, 4, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-30 17:30:08'),
('demo-00227-008', 'DEMO-00227-008', 4, 3, 3, 4, 4, 'PRESENCIAL', '{}', true, NULL, 'SIN_COMENTARIO', '2026-07-07 09:20:36'),
('demo-00227-009', 'DEMO-00227-009', 3, 4, 4, 3, 4, 'TELEFONICO', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-07-12 16:46:38'),
('demo-00227-010', 'DEMO-00227-010', 3, 3, 4, 3, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR,SIN_RESPUESTA,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-10-13 11:44:54'),
('demo-00227-011', 'DEMO-00227-011', 5, 3, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-24 12:43:37'),
('demo-00227-012', 'DEMO-00227-012', 3, 3, 4, 2, 5, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-08-03 11:17:15'),
('demo-00227-013', 'DEMO-00227-013', 5, 4, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-11-25 13:18:39'),
('demo-00227-014', 'DEMO-00227-014', 5, 3, 2, 3, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-10-07 17:59:14'),
('demo-00227-015', 'DEMO-00227-015', 5, 4, 3, 4, 4, 'TELEFONICO', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-12-08 13:03:43'),
('demo-00227-016', 'DEMO-00227-016', 4, 4, 3, 2, 4, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-17 14:35:25')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00227'
ON CONFLICT DO NOTHING;

-- HMO-00230 · 25 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00230-001', 'DEMO-00230-001', 3, 3, 3, 3, 5, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-13 15:41:19'),
('demo-00230-002', 'DEMO-00230-002', 4, 3, 2, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-10-29 09:05:39'),
('demo-00230-003', 'DEMO-00230-003', 4, 2, 3, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-12-04 13:14:04'),
('demo-00230-004', 'DEMO-00230-004', 4, 4, 4, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-30 16:25:13'),
('demo-00230-005', 'DEMO-00230-005', 4, 4, 3, 3, 4, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-13 14:52:05'),
('demo-00230-006', 'DEMO-00230-006', 3, 4, 2, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-02 15:19:35'),
('demo-00230-007', 'DEMO-00230-007', 3, 3, 2, 3, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-29 13:35:47'),
('demo-00230-008', 'DEMO-00230-008', 4, 4, 2, 4, 2, 'EN_LINEA', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-06-30 10:51:04'),
('demo-00230-009', 'DEMO-00230-009', 4, 3, 4, 3, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-07 11:37:26'),
('demo-00230-010', 'DEMO-00230-010', 4, 3, 2, 4, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-03 16:34:23'),
('demo-00230-011', 'DEMO-00230-011', 3, 3, 2, 3, 2, 'EN_LINEA', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-07-05 17:39:06'),
('demo-00230-012', 'DEMO-00230-012', 3, 3, 3, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', true, NULL, 'SIN_COMENTARIO', '2026-08-02 15:26:01'),
('demo-00230-013', 'DEMO-00230-013', 5, 3, 3, 3, 5, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-11-06 14:59:06'),
('demo-00230-014', 'DEMO-00230-014', 3, 4, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', true, NULL, 'SIN_COMENTARIO', '2026-09-09 10:21:53'),
('demo-00230-015', 'DEMO-00230-015', 3, 3, 3, 3, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-08-22 17:55:40'),
('demo-00230-016', 'DEMO-00230-016', 5, 3, 4, 3, 4, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-07 10:16:29'),
('demo-00230-017', 'DEMO-00230-017', 4, 4, 3, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-05 08:03:25'),
('demo-00230-018', 'DEMO-00230-018', 4, 3, 2, 4, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-06 08:01:14'),
('demo-00230-019', 'DEMO-00230-019', 3, 4, 2, 3, 2, 'EN_LINEA', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-11-07 10:16:25'),
('demo-00230-020', 'DEMO-00230-020', 5, 2, 2, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-27 13:13:18'),
('demo-00230-021', 'DEMO-00230-021', 5, 2, 4, 3, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-08-04 16:08:09'),
('demo-00230-022', 'DEMO-00230-022', 3, 4, 4, 2, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-07-03 16:11:00'),
('demo-00230-023', 'DEMO-00230-023', 3, 4, 3, 3, 3, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-17 09:58:14'),
('demo-00230-024', 'DEMO-00230-024', 3, 3, 4, 4, 2, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-30 17:32:41'),
('demo-00230-025', 'DEMO-00230-025', 3, 3, 3, 4, 4, 'TELEFONICO', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-11-09 14:28:22')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00230'
ON CONFLICT DO NOTHING;

-- HMO-00231 · 9 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00231-001', 'DEMO-00231-001', 4, 3, 2, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-12 11:42:07'),
('demo-00231-002', 'DEMO-00231-002', 4, 3, 2, 4, 3, 'TELEFONICO', '{}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-11-15 14:10:56'),
('demo-00231-003', 'DEMO-00231-003', 4, 3, 3, 2, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-09-04 12:51:33'),
('demo-00231-004', 'DEMO-00231-004', 4, 3, 3, 3, 4, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-08-18 12:57:27'),
('demo-00231-005', 'DEMO-00231-005', 5, 2, 2, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-09-05 12:15:02'),
('demo-00231-006', 'DEMO-00231-006', 4, 3, 2, 3, 3, 'PRESENCIAL', '{}', true, NULL, 'SIN_COMENTARIO', '2026-11-23 10:38:36'),
('demo-00231-007', 'DEMO-00231-007', 4, 4, 2, 3, 4, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-07-16 09:08:09'),
('demo-00231-008', 'DEMO-00231-008', 3, 3, 3, 3, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-10 13:23:19'),
('demo-00231-009', 'DEMO-00231-009', 4, 3, 2, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-01 17:46:36')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00231'
ON CONFLICT DO NOTHING;

-- HMO-00232 · 17 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00232-001', 'DEMO-00232-001', 3, 3, 2, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-06-24 14:02:40'),
('demo-00232-002', 'DEMO-00232-002', 4, 3, 2, 2, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-17 13:11:21'),
('demo-00232-003', 'DEMO-00232-003', 3, 4, 2, 2, 4, 'EN_LINEA', '{SIN_RESPUESTA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-12 16:31:16'),
('demo-00232-004', 'DEMO-00232-004', 3, 4, 2, 4, 2, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-08-11 13:23:41'),
('demo-00232-005', 'DEMO-00232-005', 2, 2, 2, 2, 3, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-29 11:34:17'),
('demo-00232-006', 'DEMO-00232-006', 4, 3, 2, 2, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-13 09:55:35'),
('demo-00232-007', 'DEMO-00232-007', 3, 2, 3, 2, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-08-23 09:21:10'),
('demo-00232-008', 'DEMO-00232-008', 3, 3, 2, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-31 17:44:55'),
('demo-00232-009', 'DEMO-00232-009', 4, 3, 3, 2, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-01 17:27:30'),
('demo-00232-010', 'DEMO-00232-010', 4, 4, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-08-21 08:13:06'),
('demo-00232-011', 'DEMO-00232-011', 4, 4, 2, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-08-23 16:30:42'),
('demo-00232-012', 'DEMO-00232-012', 5, 3, 3, 4, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-10-01 09:43:29'),
('demo-00232-013', 'DEMO-00232-013', 3, 3, 2, 3, 4, 'TELEFONICO', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-12-12 11:55:29'),
('demo-00232-014', 'DEMO-00232-014', 4, 3, 2, 2, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-09-14 10:21:49'),
('demo-00232-015', 'DEMO-00232-015', 4, 3, 4, 3, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-17 09:05:39'),
('demo-00232-016', 'DEMO-00232-016', 3, 3, 2, 4, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-10 11:37:12'),
('demo-00232-017', 'DEMO-00232-017', 3, 3, 2, 2, 3, 'TELEFONICO', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-07-18 13:26:32')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00232'
ON CONFLICT DO NOTHING;

-- HMO-00250 · 22 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00250-001', 'DEMO-00250-001', 5, 4, 4, 3, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-19 15:17:05'),
('demo-00250-002', 'DEMO-00250-002', 4, 2, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-08-17 13:32:28'),
('demo-00250-003', 'DEMO-00250-003', 3, 4, 3, 4, 4, 'TELEFONICO', '{NO_CONTESTARON,SIN_RESPUESTA,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-10-27 17:51:57'),
('demo-00250-004', 'DEMO-00250-004', 3, 4, 3, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-16 16:20:46'),
('demo-00250-005', 'DEMO-00250-005', 4, 4, 2, 2, 3, 'PRESENCIAL', '{NINGUNO}', true, NULL, 'SIN_COMENTARIO', '2026-07-29 10:14:45'),
('demo-00250-006', 'DEMO-00250-006', 3, 3, 4, 3, 5, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-07 13:41:30'),
('demo-00250-007', 'DEMO-00250-007', 3, 4, 3, 2, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-20 12:46:59'),
('demo-00250-008', 'DEMO-00250-008', 4, 4, 4, 4, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-08-03 15:58:26'),
('demo-00250-009', 'DEMO-00250-009', 4, 4, 3, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-29 13:00:33'),
('demo-00250-010', 'DEMO-00250-010', 4, 3, 4, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-12-08 16:58:30'),
('demo-00250-011', 'DEMO-00250-011', 4, 4, 2, 4, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-23 13:07:26'),
('demo-00250-012', 'DEMO-00250-012', 5, 2, 3, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-24 13:54:03'),
('demo-00250-013', 'DEMO-00250-013', 4, 4, 4, 2, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-16 14:01:43'),
('demo-00250-014', 'DEMO-00250-014', 3, 4, 3, 4, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-21 13:10:03'),
('demo-00250-015', 'DEMO-00250-015', 3, 2, 3, 3, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-11 08:26:41'),
('demo-00250-016', 'DEMO-00250-016', 3, 2, 3, 3, 4, 'TELEFONICO', '{NO_CONTESTARON,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-07 15:06:52'),
('demo-00250-017', 'DEMO-00250-017', 4, 4, 4, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-08-09 10:14:30'),
('demo-00250-018', 'DEMO-00250-018', 3, 3, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-20 17:56:35'),
('demo-00250-019', 'DEMO-00250-019', 3, 3, 2, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-06-29 17:05:29'),
('demo-00250-020', 'DEMO-00250-020', 3, 4, 4, 2, 2, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-26 17:00:32'),
('demo-00250-021', 'DEMO-00250-021', 3, 3, 2, 3, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-10-15 08:02:25'),
('demo-00250-022', 'DEMO-00250-022', 3, 3, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-02 09:40:10')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00250'
ON CONFLICT DO NOTHING;

-- HMO-00252 · 10 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00252-001', 'DEMO-00252-001', 4, 4, 3, 2, 4, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-13 13:30:22'),
('demo-00252-002', 'DEMO-00252-002', 5, 4, 2, 3, 2, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-22 09:08:21'),
('demo-00252-003', 'DEMO-00252-003', 4, 4, 3, 2, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-12 09:34:36'),
('demo-00252-004', 'DEMO-00252-004', 3, 2, 3, 3, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-18 08:23:06'),
('demo-00252-005', 'DEMO-00252-005', 2, 3, 3, 2, 2, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-10-23 16:10:11'),
('demo-00252-006', 'DEMO-00252-006', 3, 3, 3, 3, 4, 'EN_LINEA', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-24 09:40:11'),
('demo-00252-007', 'DEMO-00252-007', 3, 3, 3, 2, 3, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-07-04 11:31:12'),
('demo-00252-008', 'DEMO-00252-008', 5, 3, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-12-13 12:48:24'),
('demo-00252-009', 'DEMO-00252-009', 4, 2, 3, 3, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-27 11:54:23'),
('demo-00252-010', 'DEMO-00252-010', 4, 2, 2, 3, 3, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-11-18 15:31:37')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00252'
ON CONFLICT DO NOTHING;

-- HMO-00256 · 11 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00256-001', 'DEMO-00256-001', 5, 4, 3, 4, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-04 13:39:06'),
('demo-00256-002', 'DEMO-00256-002', 4, 2, 2, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-27 11:46:36'),
('demo-00256-003', 'DEMO-00256-003', 3, 4, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-11 13:33:51'),
('demo-00256-004', 'DEMO-00256-004', 3, 4, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-29 17:53:00'),
('demo-00256-005', 'DEMO-00256-005', 5, 2, 4, 3, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-12-08 14:50:16'),
('demo-00256-006', 'DEMO-00256-006', 4, 3, 2, 3, 4, 'TELEFONICO', '{NO_CONTESTARON,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-08-17 16:00:49'),
('demo-00256-007', 'DEMO-00256-007', 3, 4, 3, 4, 3, 'EN_LINEA', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-15 13:54:05'),
('demo-00256-008', 'DEMO-00256-008', 4, 2, 3, 2, 4, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-08-07 15:11:14'),
('demo-00256-009', 'DEMO-00256-009', 4, 4, 4, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-04 12:35:18'),
('demo-00256-010', 'DEMO-00256-010', 3, 3, 2, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-30 10:38:50'),
('demo-00256-011', 'DEMO-00256-011', 3, 3, 2, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-05 17:14:12')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00256'
ON CONFLICT DO NOTHING;

-- HMO-00267 · 8 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00267-001', 'DEMO-00267-001', 3, 2, 1, 2, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-06-29 11:37:28'),
('demo-00267-002', 'DEMO-00267-002', 4, 2, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-30 08:04:01'),
('demo-00267-003', 'DEMO-00267-003', 3, 3, 3, 1, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-05 13:47:20'),
('demo-00267-004', 'DEMO-00267-004', 3, 4, 2, 2, 2, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-06-21 08:36:10'),
('demo-00267-005', 'DEMO-00267-005', 4, 4, 2, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-20 13:09:36'),
('demo-00267-006', 'DEMO-00267-006', 3, 2, 1, 3, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', true, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-06-30 13:58:11'),
('demo-00267-007', 'DEMO-00267-007', 4, 2, 3, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-07-23 14:26:17'),
('demo-00267-008', 'DEMO-00267-008', 3, 2, 2, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-09-27 09:07:19')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00267'
ON CONFLICT DO NOTHING;

-- HMO-00269 · 15 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00269-001', 'DEMO-00269-001', 5, 4, 4, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-25 17:46:56'),
('demo-00269-002', 'DEMO-00269-002', 4, 4, 3, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-21 10:13:04'),
('demo-00269-003', 'DEMO-00269-003', 5, 5, 5, 4, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-07 14:04:34'),
('demo-00269-004', 'DEMO-00269-004', 4, 4, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-16 14:36:47'),
('demo-00269-005', 'DEMO-00269-005', 4, 5, 5, 5, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-27 09:20:22'),
('demo-00269-006', 'DEMO-00269-006', 5, 4, 4, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-27 16:57:21'),
('demo-00269-007', 'DEMO-00269-007', 4, 3, 4, 4, 4, 'TELEFONICO', '{NINGUNO}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-12-13 09:06:31'),
('demo-00269-008', 'DEMO-00269-008', 4, 3, 4, 5, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-03 10:02:46'),
('demo-00269-009', 'DEMO-00269-009', 4, 4, 3, 3, 5, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-19 16:05:47'),
('demo-00269-010', 'DEMO-00269-010', 5, 5, 4, 3, 4, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-08-25 12:31:56'),
('demo-00269-011', 'DEMO-00269-011', 5, 5, 5, 4, 3, 'EN_LINEA', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-11 12:08:01'),
('demo-00269-012', 'DEMO-00269-012', 5, 5, 3, 3, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-11-02 08:46:16'),
('demo-00269-013', 'DEMO-00269-013', 4, 5, 5, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-06-22 12:25:31'),
('demo-00269-014', 'DEMO-00269-014', 5, 4, 3, 3, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-20 17:19:40'),
('demo-00269-015', 'DEMO-00269-015', 5, 4, 5, 4, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-11 10:24:58')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00269'
ON CONFLICT DO NOTHING;

-- HMO-00271 · 11 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00271-001', 'DEMO-00271-001', 4, 3, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-23 09:38:36'),
('demo-00271-002', 'DEMO-00271-002', 5, 4, 3, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-02 15:57:52'),
('demo-00271-003', 'DEMO-00271-003', 3, 3, 3, 3, 5, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-07-24 15:02:25'),
('demo-00271-004', 'DEMO-00271-004', 4, 5, 3, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-26 12:11:38'),
('demo-00271-005', 'DEMO-00271-005', 5, 5, 3, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-02 15:07:18'),
('demo-00271-006', 'DEMO-00271-006', 4, 4, 5, 3, 5, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-11 17:43:52'),
('demo-00271-007', 'DEMO-00271-007', 5, 5, 4, 3, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-29 17:19:31'),
('demo-00271-008', 'DEMO-00271-008', 5, 4, 3, 5, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-31 08:38:52'),
('demo-00271-009', 'DEMO-00271-009', 4, 4, 4, 4, 5, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-05 12:10:02'),
('demo-00271-010', 'DEMO-00271-010', 3, 4, 3, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-10 15:16:26'),
('demo-00271-011', 'DEMO-00271-011', 5, 3, 3, 3, 5, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-01 12:54:18')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00271'
ON CONFLICT DO NOTHING;

-- HMO-00272 · 11 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00272-001', 'DEMO-00272-001', 3, 5, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-08 13:01:04'),
('demo-00272-002', 'DEMO-00272-002', 5, 3, 2, 4, 5, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-02 08:55:05'),
('demo-00272-003', 'DEMO-00272-003', 5, 3, 3, 3, 4, 'TELEFONICO', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-07-27 12:30:53'),
('demo-00272-004', 'DEMO-00272-004', 3, 3, 3, 3, 4, 'TELEFONICO', '{NINGUNO}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-12-13 10:19:27'),
('demo-00272-005', 'DEMO-00272-005', 5, 3, 2, 4, 5, 'TELEFONICO', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-08 10:48:12'),
('demo-00272-006', 'DEMO-00272-006', 5, 5, 4, 2, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-26 09:17:00'),
('demo-00272-007', 'DEMO-00272-007', 4, 3, 3, 4, 5, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-10-01 09:48:30'),
('demo-00272-008', 'DEMO-00272-008', 3, 4, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-12-10 14:50:40'),
('demo-00272-009', 'DEMO-00272-009', 5, 4, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-17 12:51:28'),
('demo-00272-010', 'DEMO-00272-010', 4, 4, 2, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-23 17:20:59'),
('demo-00272-011', 'DEMO-00272-011', 4, 4, 4, 3, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-06-22 13:31:31')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00272'
ON CONFLICT DO NOTHING;

-- HMO-00274 · 4 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00274-001', 'DEMO-00274-001', 3, 3, 3, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-07-28 14:46:06'),
('demo-00274-002', 'DEMO-00274-002', 4, 3, 4, 3, 5, 'EN_LINEA', '{PLATAFORMA_FALLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-11 12:54:30'),
('demo-00274-003', 'DEMO-00274-003', 3, 4, 4, 2, 3, 'TELEFONICO', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-19 17:14:12'),
('demo-00274-004', 'DEMO-00274-004', 4, 4, 3, 3, 4, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-28 15:53:21')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00274'
ON CONFLICT DO NOTHING;

-- HMO-00275 · 20 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00275-001', 'DEMO-00275-001', 4, 3, 4, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-29 17:55:18'),
('demo-00275-002', 'DEMO-00275-002', 3, 3, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-26 15:20:26'),
('demo-00275-003', 'DEMO-00275-003', 4, 5, 4, 4, 5, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-11-13 17:30:49'),
('demo-00275-004', 'DEMO-00275-004', 4, 2, 4, 3, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-07-26 16:24:35'),
('demo-00275-005', 'DEMO-00275-005', 5, 5, 4, 4, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-08-05 14:26:12'),
('demo-00275-006', 'DEMO-00275-006', 4, 3, 4, 4, 4, 'TELEFONICO', '{NO_CONTESTARON,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-08-28 09:21:34'),
('demo-00275-007', 'DEMO-00275-007', 3, 4, 2, 4, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-14 09:33:35'),
('demo-00275-008', 'DEMO-00275-008', 5, 3, 3, 2, 4, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-06 16:26:53'),
('demo-00275-009', 'DEMO-00275-009', 3, 3, 3, 3, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-08-05 12:05:18'),
('demo-00275-010', 'DEMO-00275-010', 5, 3, 4, 3, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-28 17:38:06'),
('demo-00275-011', 'DEMO-00275-011', 5, 3, 2, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-11-01 13:56:04'),
('demo-00275-012', 'DEMO-00275-012', 3, 4, 3, 3, 5, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-12 10:55:26'),
('demo-00275-013', 'DEMO-00275-013', 5, 3, 3, 2, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-15 08:44:51'),
('demo-00275-014', 'DEMO-00275-014', 5, 3, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-07 17:33:38'),
('demo-00275-015', 'DEMO-00275-015', 5, 3, 3, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-08-18 15:28:13'),
('demo-00275-016', 'DEMO-00275-016', 4, 3, 4, 3, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-14 13:55:58'),
('demo-00275-017', 'DEMO-00275-017', 3, 2, 3, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-29 13:04:12'),
('demo-00275-018', 'DEMO-00275-018', 4, 3, 3, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-14 08:13:18'),
('demo-00275-019', 'DEMO-00275-019', 5, 4, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-02 11:31:00'),
('demo-00275-020', 'DEMO-00275-020', 3, 3, 4, 4, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', true, NULL, 'SIN_COMENTARIO', '2026-09-03 17:57:59')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00275'
ON CONFLICT DO NOTHING;

-- HMO-00276 · 22 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00276-001', 'DEMO-00276-001', 5, 4, 3, 3, 5, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-10-23 09:08:25'),
('demo-00276-002', 'DEMO-00276-002', 5, 3, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-19 15:16:56'),
('demo-00276-003', 'DEMO-00276-003', 3, 4, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-18 17:51:55'),
('demo-00276-004', 'DEMO-00276-004', 4, 5, 3, 3, 3, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-11-28 08:22:23'),
('demo-00276-005', 'DEMO-00276-005', 5, 3, 4, 4, 5, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-11-16 17:47:21'),
('demo-00276-006', 'DEMO-00276-006', 4, 5, 5, 4, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-25 12:22:36'),
('demo-00276-007', 'DEMO-00276-007', 4, 3, 4, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-07-03 11:50:56'),
('demo-00276-008', 'DEMO-00276-008', 5, 4, 4, 3, 5, 'TELEFONICO', '{NINGUNO}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-08-03 13:16:19'),
('demo-00276-009', 'DEMO-00276-009', 5, 4, 5, 3, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-05 08:30:00'),
('demo-00276-010', 'DEMO-00276-010', 5, 4, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-29 10:10:23'),
('demo-00276-011', 'DEMO-00276-011', 4, 4, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-07-11 09:43:50'),
('demo-00276-012', 'DEMO-00276-012', 4, 4, 3, 4, 4, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-11-27 08:39:00'),
('demo-00276-013', 'DEMO-00276-013', 4, 3, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-09-25 11:59:07'),
('demo-00276-014', 'DEMO-00276-014', 4, 4, 3, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-06 16:20:42'),
('demo-00276-015', 'DEMO-00276-015', 4, 4, 4, 5, 5, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-11-02 10:34:27'),
('demo-00276-016', 'DEMO-00276-016', 4, 4, 4, 4, 3, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-07-29 11:40:19'),
('demo-00276-017', 'DEMO-00276-017', 4, 3, 5, 3, 5, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-21 14:30:28'),
('demo-00276-018', 'DEMO-00276-018', 5, 3, 3, 4, 5, 'EN_LINEA', '{SIN_RESPUESTA,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-09 12:21:12'),
('demo-00276-019', 'DEMO-00276-019', 5, 4, 4, 3, 4, 'EN_LINEA', '{NINGUNO}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-07-04 11:21:13'),
('demo-00276-020', 'DEMO-00276-020', 4, 5, 4, 4, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-18 09:33:56'),
('demo-00276-021', 'DEMO-00276-021', 5, 4, 3, 3, 3, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-23 12:47:56'),
('demo-00276-022', 'DEMO-00276-022', 4, 4, 4, 5, 3, 'TELEFONICO', '{NINGUNO}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-08-01 14:42:05')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00276'
ON CONFLICT DO NOTHING;

-- HMO-00277 · 25 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00277-001', 'DEMO-00277-001', 5, 4, 5, 3, 4, 'TELEFONICO', '{}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-07-28 15:09:54'),
('demo-00277-002', 'DEMO-00277-002', 3, 4, 2, 4, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-05 10:17:46'),
('demo-00277-003', 'DEMO-00277-003', 3, 4, 3, 3, 5, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-03 09:53:25'),
('demo-00277-004', 'DEMO-00277-004', 4, 3, 4, 4, 5, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-20 13:49:39'),
('demo-00277-005', 'DEMO-00277-005', 4, 5, 4, 3, 3, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-10-21 11:05:20'),
('demo-00277-006', 'DEMO-00277-006', 5, 3, 4, 4, 4, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-01 13:32:16'),
('demo-00277-007', 'DEMO-00277-007', 5, 3, 2, 2, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-11-18 14:44:06'),
('demo-00277-008', 'DEMO-00277-008', 3, 3, 3, 3, 3, 'TELEFONICO', '{NO_CONTESTARON,SIN_RESPUESTA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-07 15:16:32'),
('demo-00277-009', 'DEMO-00277-009', 4, 4, 5, 4, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-08 11:44:30'),
('demo-00277-010', 'DEMO-00277-010', 5, 3, 3, 4, 4, 'TELEFONICO', '{NO_CONTESTARON,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-04 16:41:47'),
('demo-00277-011', 'DEMO-00277-011', 3, 5, 4, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-24 10:34:35'),
('demo-00277-012', 'DEMO-00277-012', 3, 3, 4, 3, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-31 13:42:25'),
('demo-00277-013', 'DEMO-00277-013', 3, 3, 4, 2, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-09-16 17:06:51'),
('demo-00277-014', 'DEMO-00277-014', 3, 4, 5, 3, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-19 17:07:13'),
('demo-00277-015', 'DEMO-00277-015', 5, 3, 3, 5, 5, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-08-21 10:39:23'),
('demo-00277-016', 'DEMO-00277-016', 4, 5, 4, 4, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-11-19 10:49:13'),
('demo-00277-017', 'DEMO-00277-017', 3, 3, 3, 3, 4, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-07 12:50:28'),
('demo-00277-018', 'DEMO-00277-018', 4, 4, 4, 4, 5, 'EN_LINEA', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-11-01 17:31:12'),
('demo-00277-019', 'DEMO-00277-019', 4, 3, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-13 08:44:35'),
('demo-00277-020', 'DEMO-00277-020', 3, 5, 3, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-08-12 14:49:04'),
('demo-00277-021', 'DEMO-00277-021', 3, 4, 4, 3, 4, 'TELEFONICO', '{NINGUNO}', true, NULL, 'SIN_COMENTARIO', '2026-09-28 09:26:12'),
('demo-00277-022', 'DEMO-00277-022', 3, 4, 2, 3, 5, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-22 16:48:08'),
('demo-00277-023', 'DEMO-00277-023', 3, 3, 4, 4, 5, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-24 09:25:59'),
('demo-00277-024', 'DEMO-00277-024', 5, 4, 5, 4, 5, 'EN_LINEA', '{REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-10-19 09:56:31'),
('demo-00277-025', 'DEMO-00277-025', 3, 4, 3, 3, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-25 11:51:39')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00277'
ON CONFLICT DO NOTHING;

-- HMO-00280 · 14 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00280-001', 'DEMO-00280-001', 4, 3, 4, 3, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-22 13:47:37'),
('demo-00280-002', 'DEMO-00280-002', 4, 5, 3, 5, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-25 17:55:28'),
('demo-00280-003', 'DEMO-00280-003', 5, 3, 4, 5, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-08-20 15:49:28'),
('demo-00280-004', 'DEMO-00280-004', 4, 3, 4, 5, 5, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-17 17:27:12'),
('demo-00280-005', 'DEMO-00280-005', 3, 5, 5, 3, 5, 'PRESENCIAL', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-07-29 08:48:02'),
('demo-00280-006', 'DEMO-00280-006', 5, 3, 4, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-04 17:22:04'),
('demo-00280-007', 'DEMO-00280-007', 5, 4, 3, 5, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-24 17:00:31'),
('demo-00280-008', 'DEMO-00280-008', 4, 5, 4, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-18 16:40:28'),
('demo-00280-009', 'DEMO-00280-009', 5, 5, 4, 5, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-07 09:16:55'),
('demo-00280-010', 'DEMO-00280-010', 4, 4, 3, 3, 4, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-07-05 14:59:57'),
('demo-00280-011', 'DEMO-00280-011', 5, 5, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-08 13:44:23'),
('demo-00280-012', 'DEMO-00280-012', 5, 5, 3, 3, 4, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-09 13:16:11'),
('demo-00280-013', 'DEMO-00280-013', 5, 4, 5, 5, 5, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-02 14:12:54'),
('demo-00280-014', 'DEMO-00280-014', 5, 4, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-29 08:53:39')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00280'
ON CONFLICT DO NOTHING;

-- HMO-00283 · 22 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00283-001', 'DEMO-00283-001', 5, 3, 4, 3, 5, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-31 17:05:02'),
('demo-00283-002', 'DEMO-00283-002', 5, 3, 4, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-09-03 14:12:35'),
('demo-00283-003', 'DEMO-00283-003', 3, 4, 3, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-08-06 09:13:45'),
('demo-00283-004', 'DEMO-00283-004', 4, 4, 3, 2, 3, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-11-01 09:44:53'),
('demo-00283-005', 'DEMO-00283-005', 4, 4, 2, 4, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-28 09:27:19'),
('demo-00283-006', 'DEMO-00283-006', 4, 4, 4, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-08-01 09:03:40'),
('demo-00283-007', 'DEMO-00283-007', 4, 4, 3, 4, 5, 'TELEFONICO', '{NO_CONTESTARON}', false, NULL, 'SIN_COMENTARIO', '2026-07-20 12:32:44'),
('demo-00283-008', 'DEMO-00283-008', 3, 3, 4, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-09-26 08:46:03'),
('demo-00283-009', 'DEMO-00283-009', 3, 4, 3, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-08 11:54:05'),
('demo-00283-010', 'DEMO-00283-010', 5, 5, 4, 2, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-20 14:08:11'),
('demo-00283-011', 'DEMO-00283-011', 3, 4, 3, 3, 4, 'TELEFONICO', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-27 14:06:15'),
('demo-00283-012', 'DEMO-00283-012', 4, 3, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-13 12:19:55'),
('demo-00283-013', 'DEMO-00283-013', 5, 4, 4, 4, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-24 12:52:26'),
('demo-00283-014', 'DEMO-00283-014', 4, 4, 3, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-03 09:33:29'),
('demo-00283-015', 'DEMO-00283-015', 4, 4, 3, 4, 5, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-16 14:30:40'),
('demo-00283-016', 'DEMO-00283-016', 4, 4, 3, 3, 5, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-21 12:22:28'),
('demo-00283-017', 'DEMO-00283-017', 4, 4, 3, 3, 5, 'EN_LINEA', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-07-30 10:52:03'),
('demo-00283-018', 'DEMO-00283-018', 4, 5, 4, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-27 09:50:35'),
('demo-00283-019', 'DEMO-00283-019', 5, 3, 2, 3, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', true, NULL, 'SIN_COMENTARIO', '2026-08-27 09:02:05'),
('demo-00283-020', 'DEMO-00283-020', 5, 5, 2, 3, 5, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-04 10:56:49'),
('demo-00283-021', 'DEMO-00283-021', 5, 5, 3, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-06 16:41:43'),
('demo-00283-022', 'DEMO-00283-022', 5, 4, 4, 3, 4, 'TELEFONICO', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-10-10 11:34:44')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00283'
ON CONFLICT DO NOTHING;

-- HMO-00286 · 8 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00286-001', 'DEMO-00286-001', 4, 4, 4, 5, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-11-06 16:47:10'),
('demo-00286-002', 'DEMO-00286-002', 4, 4, 2, 4, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,SIN_RESPUESTA}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-12-13 13:26:32'),
('demo-00286-003', 'DEMO-00286-003', 5, 5, 3, 3, 3, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-09 12:57:22'),
('demo-00286-004', 'DEMO-00286-004', 4, 3, 3, 4, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-27 17:19:46'),
('demo-00286-005', 'DEMO-00286-005', 5, 4, 5, 4, 3, 'TELEFONICO', '{HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-09-07 17:11:54'),
('demo-00286-006', 'DEMO-00286-006', 4, 3, 5, 2, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-21 08:56:12'),
('demo-00286-007', 'DEMO-00286-007', 5, 4, 4, 5, 5, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-14 16:17:30'),
('demo-00286-008', 'DEMO-00286-008', 4, 4, 4, 3, 5, 'EN_LINEA', '{NINGUNO}', true, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-08-29 17:19:12')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00286'
ON CONFLICT DO NOTHING;

-- HMO-00292 · 22 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00292-001', 'DEMO-00292-001', 4, 3, 5, 4, 5, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-06-26 12:29:51'),
('demo-00292-002', 'DEMO-00292-002', 5, 4, 5, 3, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-23 17:42:48'),
('demo-00292-003', 'DEMO-00292-003', 4, 5, 5, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-17 11:29:24'),
('demo-00292-004', 'DEMO-00292-004', 5, 5, 4, 3, 5, 'TELEFONICO', '{}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-07-07 15:05:44'),
('demo-00292-005', 'DEMO-00292-005', 5, 4, 3, 4, 5, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-28 08:17:55'),
('demo-00292-006', 'DEMO-00292-006', 4, 3, 3, 4, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-04 08:18:39'),
('demo-00292-007', 'DEMO-00292-007', 5, 3, 5, 4, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-28 14:06:48'),
('demo-00292-008', 'DEMO-00292-008', 4, 4, 4, 3, 4, 'TELEFONICO', '{NINGUNO}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-10-12 14:04:14'),
('demo-00292-009', 'DEMO-00292-009', 5, 4, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-08 08:29:53'),
('demo-00292-010', 'DEMO-00292-010', 4, 4, 3, 4, 3, 'EN_LINEA', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-07-13 08:24:04'),
('demo-00292-011', 'DEMO-00292-011', 4, 4, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-20 15:15:47'),
('demo-00292-012', 'DEMO-00292-012', 4, 5, 4, 3, 4, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-19 17:01:29'),
('demo-00292-013', 'DEMO-00292-013', 4, 5, 5, 4, 5, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-08 12:40:43'),
('demo-00292-014', 'DEMO-00292-014', 4, 3, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-15 14:44:30'),
('demo-00292-015', 'DEMO-00292-015', 5, 3, 3, 3, 5, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-09-06 11:03:30'),
('demo-00292-016', 'DEMO-00292-016', 4, 4, 4, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-16 10:40:53'),
('demo-00292-017', 'DEMO-00292-017', 5, 5, 4, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-15 17:20:34'),
('demo-00292-018', 'DEMO-00292-018', 5, 5, 3, 3, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-15 13:06:22'),
('demo-00292-019', 'DEMO-00292-019', 4, 3, 3, 4, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-29 12:52:35'),
('demo-00292-020', 'DEMO-00292-020', 5, 3, 3, 4, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-07 09:36:36'),
('demo-00292-021', 'DEMO-00292-021', 4, 5, 5, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-07-21 14:46:23'),
('demo-00292-022', 'DEMO-00292-022', 4, 3, 4, 5, 5, 'EN_LINEA', '{PLATAFORMA_FALLA}', false, NULL, 'SIN_COMENTARIO', '2026-12-13 16:02:22')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00292'
ON CONFLICT DO NOTHING;

-- HMO-00300 · 21 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00300-001', 'DEMO-00300-001', 3, 3, 3, 2, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-10 15:41:11'),
('demo-00300-002', 'DEMO-00300-002', 3, 3, 3, 2, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-08 14:47:19'),
('demo-00300-003', 'DEMO-00300-003', 5, 3, 2, 4, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-12 11:29:09'),
('demo-00300-004', 'DEMO-00300-004', 3, 4, 4, 3, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-11-08 09:46:48'),
('demo-00300-005', 'DEMO-00300-005', 2, 2, 3, 2, 2, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-05 15:00:49'),
('demo-00300-006', 'DEMO-00300-006', 3, 3, 4, 4, 3, 'TELEFONICO', '{SIN_RESPUESTA}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-04 17:18:25'),
('demo-00300-007', 'DEMO-00300-007', 3, 3, 2, 3, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-08-22 16:36:28'),
('demo-00300-008', 'DEMO-00300-008', 2, 4, 3, 2, 2, 'PRESENCIAL', '{FILAS_LARGAS}', true, NULL, 'SIN_COMENTARIO', '2026-08-17 11:06:48'),
('demo-00300-009', 'DEMO-00300-009', 4, 3, 2, 3, 2, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-16 09:33:55'),
('demo-00300-010', 'DEMO-00300-010', 3, 4, 2, 2, 2, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-15 08:26:32'),
('demo-00300-011', 'DEMO-00300-011', 2, 3, 3, 2, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-10-29 08:09:30'),
('demo-00300-012', 'DEMO-00300-012', 3, 4, 2, 1, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-07-08 11:46:41'),
('demo-00300-013', 'DEMO-00300-013', 4, 2, 3, 2, 2, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-07-08 09:35:13'),
('demo-00300-014', 'DEMO-00300-014', 3, 3, 3, 3, 3, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-07-31 11:43:25'),
('demo-00300-015', 'DEMO-00300-015', 4, 2, 4, 2, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-07 12:29:59'),
('demo-00300-016', 'DEMO-00300-016', 4, 3, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-11-09 12:19:14'),
('demo-00300-017', 'DEMO-00300-017', 4, 2, 2, 2, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-15 16:54:26'),
('demo-00300-018', 'DEMO-00300-018', 5, 3, 2, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-07 17:30:58'),
('demo-00300-019', 'DEMO-00300-019', 5, 2, 3, 2, 2, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-09-06 16:13:37'),
('demo-00300-020', 'DEMO-00300-020', 2, 4, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-18 14:52:02'),
('demo-00300-021', 'DEMO-00300-021', 3, 4, 3, 2, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-15 09:58:47')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00300'
ON CONFLICT DO NOTHING;

-- HMO-00314 · 14 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00314-001', 'DEMO-00314-001', 5, 2, 3, 1, 2, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-08-01 09:29:19'),
('demo-00314-002', 'DEMO-00314-002', 4, 2, 4, 2, 2, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-14 10:11:40'),
('demo-00314-003', 'DEMO-00314-003', 3, 3, 4, 1, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-14 14:38:26'),
('demo-00314-004', 'DEMO-00314-004', 2, 3, 4, 2, 2, 'TELEFONICO', '{}', true, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-08-26 11:02:02'),
('demo-00314-005', 'DEMO-00314-005', 3, 4, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-09 15:41:09'),
('demo-00314-006', 'DEMO-00314-006', 3, 4, 2, 3, 4, 'TELEFONICO', '{NO_CONTESTARON}', true, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-09-13 08:55:12'),
('demo-00314-007', 'DEMO-00314-007', 4, 2, 3, 2, 2, 'TELEFONICO', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-06-24 13:47:24'),
('demo-00314-008', 'DEMO-00314-008', 3, 2, 2, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-12-01 12:19:32'),
('demo-00314-009', 'DEMO-00314-009', 4, 3, 3, 3, 3, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-12-02 10:09:38'),
('demo-00314-010', 'DEMO-00314-010', 4, 2, 4, 3, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-14 16:51:54'),
('demo-00314-011', 'DEMO-00314-011', 3, 2, 3, 2, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-21 15:07:11'),
('demo-00314-012', 'DEMO-00314-012', 3, 3, 2, 3, 2, 'TELEFONICO', '{NO_CONTESTARON,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-18 15:54:11'),
('demo-00314-013', 'DEMO-00314-013', 4, 2, 2, 2, 2, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-20 14:50:55'),
('demo-00314-014', 'DEMO-00314-014', 2, 4, 1, 4, 2, 'TELEFONICO', '{NO_CONTESTARON,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-07-15 16:41:53')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00314'
ON CONFLICT DO NOTHING;

-- HMO-00316 · 8 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00316-001', 'DEMO-00316-001', 4, 3, 2, 1, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-11-19 17:43:42'),
('demo-00316-002', 'DEMO-00316-002', 3, 3, 2, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-11-26 10:20:59'),
('demo-00316-003', 'DEMO-00316-003', 4, 2, 3, 3, 3, 'TELEFONICO', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-07-30 17:00:41'),
('demo-00316-004', 'DEMO-00316-004', 3, 3, 2, 2, 3, 'EN_LINEA', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-12-07 12:55:29'),
('demo-00316-005', 'DEMO-00316-005', 4, 3, 4, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-15 16:04:40'),
('demo-00316-006', 'DEMO-00316-006', 3, 2, 2, 2, 2, 'EN_LINEA', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-26 15:34:42'),
('demo-00316-007', 'DEMO-00316-007', 3, 4, 2, 3, 3, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-12 08:59:53'),
('demo-00316-008', 'DEMO-00316-008', 3, 4, 2, 3, 2, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-07 16:19:05')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00316'
ON CONFLICT DO NOTHING;

-- HMO-00318 · 14 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00318-001', 'DEMO-00318-001', 4, 3, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-09-02 17:24:50'),
('demo-00318-002', 'DEMO-00318-002', 4, 4, 4, 2, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-16 13:47:42'),
('demo-00318-003', 'DEMO-00318-003', 3, 4, 3, 3, 5, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-10-07 12:18:23'),
('demo-00318-004', 'DEMO-00318-004', 4, 5, 3, 4, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-26 09:54:38'),
('demo-00318-005', 'DEMO-00318-005', 3, 3, 3, 3, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-02 08:15:28'),
('demo-00318-006', 'DEMO-00318-006', 4, 2, 4, 4, 5, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-19 16:17:18'),
('demo-00318-007', 'DEMO-00318-007', 4, 3, 3, 4, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-30 11:51:17'),
('demo-00318-008', 'DEMO-00318-008', 3, 4, 3, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-08-26 10:36:22'),
('demo-00318-009', 'DEMO-00318-009', 4, 4, 4, 2, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-24 10:33:55'),
('demo-00318-010', 'DEMO-00318-010', 3, 3, 2, 3, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-15 12:42:12'),
('demo-00318-011', 'DEMO-00318-011', 5, 3, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-06 11:37:20'),
('demo-00318-012', 'DEMO-00318-012', 3, 3, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-07-01 12:17:30'),
('demo-00318-013', 'DEMO-00318-013', 4, 5, 4, 4, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-03 17:12:37'),
('demo-00318-014', 'DEMO-00318-014', 4, 4, 3, 3, 3, 'EN_LINEA', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-22 14:11:27')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00318'
ON CONFLICT DO NOTHING;

-- HMO-00327 · 24 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00327-001', 'DEMO-00327-001', 3, 4, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-22 13:48:21'),
('demo-00327-002', 'DEMO-00327-002', 5, 4, 4, 4, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-11-18 14:38:42'),
('demo-00327-003', 'DEMO-00327-003', 5, 4, 3, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-19 11:39:22'),
('demo-00327-004', 'DEMO-00327-004', 4, 3, 3, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-02 13:25:30'),
('demo-00327-005', 'DEMO-00327-005', 5, 3, 2, 2, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-16 13:12:04'),
('demo-00327-006', 'DEMO-00327-006', 3, 3, 3, 4, 4, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-11-17 14:45:52'),
('demo-00327-007', 'DEMO-00327-007', 3, 2, 3, 3, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-16 14:44:54'),
('demo-00327-008', 'DEMO-00327-008', 3, 5, 3, 2, 3, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-08-23 15:02:32'),
('demo-00327-009', 'DEMO-00327-009', 5, 3, 4, 4, 5, 'EN_LINEA', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-23 15:48:14'),
('demo-00327-010', 'DEMO-00327-010', 5, 3, 4, 4, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-12-07 15:21:40'),
('demo-00327-011', 'DEMO-00327-011', 3, 4, 4, 4, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-28 16:22:39'),
('demo-00327-012', 'DEMO-00327-012', 3, 4, 4, 3, 4, 'EN_LINEA', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-20 09:48:11'),
('demo-00327-013', 'DEMO-00327-013', 5, 4, 3, 3, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR}', false, NULL, 'SIN_COMENTARIO', '2026-07-09 10:18:53'),
('demo-00327-014', 'DEMO-00327-014', 5, 3, 3, 3, 5, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-03 11:47:07'),
('demo-00327-015', 'DEMO-00327-015', 5, 3, 2, 4, 4, 'TELEFONICO', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-11-29 13:33:15'),
('demo-00327-016', 'DEMO-00327-016', 3, 4, 3, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-05 10:12:26'),
('demo-00327-017', 'DEMO-00327-017', 4, 3, 3, 4, 3, 'TELEFONICO', '{SIN_RESPUESTA,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-08-15 12:27:26'),
('demo-00327-018', 'DEMO-00327-018', 5, 3, 3, 4, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-07-10 17:38:59'),
('demo-00327-019', 'DEMO-00327-019', 5, 4, 3, 3, 5, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-11-01 14:26:41'),
('demo-00327-020', 'DEMO-00327-020', 4, 3, 3, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-22 15:34:59'),
('demo-00327-021', 'DEMO-00327-021', 5, 3, 2, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-20 09:27:12'),
('demo-00327-022', 'DEMO-00327-022', 3, 4, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-22 17:48:59'),
('demo-00327-023', 'DEMO-00327-023', 4, 3, 4, 4, 3, 'EN_LINEA', '{}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-06-29 17:59:55'),
('demo-00327-024', 'DEMO-00327-024', 4, 4, 4, 4, 3, 'TELEFONICO', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-07-24 15:10:36')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00327'
ON CONFLICT DO NOTHING;

-- HMO-00329 · 2 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00329-001', 'DEMO-00329-001', 4, 4, 3, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-12-14 12:20:22'),
('demo-00329-002', 'DEMO-00329-002', 4, 4, 2, 4, 4, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-08-31 12:07:46')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00329'
ON CONFLICT DO NOTHING;

-- HMO-00330 · 22 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00330-001', 'DEMO-00330-001', 4, 2, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-10-08 10:15:34'),
('demo-00330-002', 'DEMO-00330-002', 3, 3, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-07-02 13:54:03'),
('demo-00330-003', 'DEMO-00330-003', 4, 3, 4, 2, 4, 'TELEFONICO', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-10-22 17:32:10'),
('demo-00330-004', 'DEMO-00330-004', 4, 4, 2, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-28 09:27:10'),
('demo-00330-005', 'DEMO-00330-005', 3, 3, 4, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-09 12:40:37'),
('demo-00330-006', 'DEMO-00330-006', 5, 2, 2, 2, 3, 'EN_LINEA', '{}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-12-05 11:37:22'),
('demo-00330-007', 'DEMO-00330-007', 3, 4, 2, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-20 10:44:55'),
('demo-00330-008', 'DEMO-00330-008', 5, 4, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-11 10:19:52'),
('demo-00330-009', 'DEMO-00330-009', 5, 4, 3, 2, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-23 13:29:24'),
('demo-00330-010', 'DEMO-00330-010', 3, 4, 4, 3, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-09-19 11:34:05'),
('demo-00330-011', 'DEMO-00330-011', 3, 4, 3, 2, 2, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-23 15:44:06'),
('demo-00330-012', 'DEMO-00330-012', 3, 4, 3, 4, 3, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-20 17:14:20'),
('demo-00330-013', 'DEMO-00330-013', 4, 3, 4, 4, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-15 17:46:18'),
('demo-00330-014', 'DEMO-00330-014', 3, 4, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-18 12:57:44'),
('demo-00330-015', 'DEMO-00330-015', 4, 2, 2, 3, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-08 15:02:02'),
('demo-00330-016', 'DEMO-00330-016', 3, 2, 3, 3, 2, 'EN_LINEA', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-08-15 09:29:07'),
('demo-00330-017', 'DEMO-00330-017', 5, 3, 2, 3, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-31 13:08:28'),
('demo-00330-018', 'DEMO-00330-018', 5, 4, 3, 3, 3, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-14 16:27:25'),
('demo-00330-019', 'DEMO-00330-019', 4, 4, 4, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-07-20 10:05:19'),
('demo-00330-020', 'DEMO-00330-020', 3, 2, 4, 2, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-11-22 09:32:39'),
('demo-00330-021', 'DEMO-00330-021', 4, 4, 4, 4, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-09-15 14:12:22'),
('demo-00330-022', 'DEMO-00330-022', 3, 3, 4, 2, 5, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-25 12:59:46')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00330'
ON CONFLICT DO NOTHING;

-- HMO-00338 · 12 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00338-001', 'DEMO-00338-001', 4, 2, 2, 2, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-03 09:16:04'),
('demo-00338-002', 'DEMO-00338-002', 3, 2, 3, 2, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-05 11:01:37'),
('demo-00338-003', 'DEMO-00338-003', 4, 3, 2, 1, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-08 17:46:55'),
('demo-00338-004', 'DEMO-00338-004', 4, 3, 2, 2, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-27 13:14:23'),
('demo-00338-005', 'DEMO-00338-005', 4, 4, 2, 2, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-09-06 17:41:32'),
('demo-00338-006', 'DEMO-00338-006', 4, 3, 4, 3, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-11-27 16:38:18'),
('demo-00338-007', 'DEMO-00338-007', 4, 3, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-28 09:18:37'),
('demo-00338-008', 'DEMO-00338-008', 5, 3, 3, 4, 3, 'TELEFONICO', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-15 14:50:09'),
('demo-00338-009', 'DEMO-00338-009', 4, 4, 2, 2, 4, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-10-23 08:25:19'),
('demo-00338-010', 'DEMO-00338-010', 3, 2, 3, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-06 08:10:08'),
('demo-00338-011', 'DEMO-00338-011', 5, 2, 4, 2, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-07-09 11:19:02'),
('demo-00338-012', 'DEMO-00338-012', 3, 2, 2, 3, 2, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-11 10:39:16')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00338'
ON CONFLICT DO NOTHING;

-- HMO-00339 · 4 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00339-001', 'DEMO-00339-001', 3, 3, 2, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-17 16:00:32'),
('demo-00339-002', 'DEMO-00339-002', 5, 2, 4, 4, 4, 'TELEFONICO', '{NINGUNO}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-09-16 09:41:17'),
('demo-00339-003', 'DEMO-00339-003', 3, 4, 3, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-07-31 17:11:15'),
('demo-00339-004', 'DEMO-00339-004', 3, 4, 4, 3, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-04 16:17:30')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00339'
ON CONFLICT DO NOTHING;

-- HMO-00349 · 20 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00349-001', 'DEMO-00349-001', 3, 2, 2, 3, 3, 'EN_LINEA', '{}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-10-22 17:18:10'),
('demo-00349-002', 'DEMO-00349-002', 3, 3, 3, 4, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-11-18 13:53:52'),
('demo-00349-003', 'DEMO-00349-003', 4, 4, 2, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-07 09:34:28'),
('demo-00349-004', 'DEMO-00349-004', 4, 3, 4, 3, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-03 15:49:36'),
('demo-00349-005', 'DEMO-00349-005', 3, 3, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-11-17 15:18:08'),
('demo-00349-006', 'DEMO-00349-006', 4, 2, 4, 4, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-08-27 16:33:26'),
('demo-00349-007', 'DEMO-00349-007', 3, 2, 3, 3, 2, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-14 09:09:50'),
('demo-00349-008', 'DEMO-00349-008', 2, 3, 3, 4, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-16 11:27:12'),
('demo-00349-009', 'DEMO-00349-009', 4, 2, 2, 3, 3, 'TELEFONICO', '{NO_CONTESTARON,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-09-07 11:48:16'),
('demo-00349-010', 'DEMO-00349-010', 4, 3, 2, 4, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-09 09:00:11'),
('demo-00349-011', 'DEMO-00349-011', 3, 3, 3, 4, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-07-30 12:43:21'),
('demo-00349-012', 'DEMO-00349-012', 4, 3, 3, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-09-21 10:14:13'),
('demo-00349-013', 'DEMO-00349-013', 4, 4, 3, 4, 4, 'TELEFONICO', '{NO_CONTESTARON,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-11 16:18:03'),
('demo-00349-014', 'DEMO-00349-014', 5, 4, 2, 2, 3, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-04 15:09:37'),
('demo-00349-015', 'DEMO-00349-015', 3, 3, 2, 4, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-10 16:14:39'),
('demo-00349-016', 'DEMO-00349-016', 3, 3, 2, 4, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-08-21 16:56:55'),
('demo-00349-017', 'DEMO-00349-017', 4, 3, 2, 4, 2, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-16 16:37:53'),
('demo-00349-018', 'DEMO-00349-018', 4, 2, 2, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-17 09:05:24'),
('demo-00349-019', 'DEMO-00349-019', 3, 2, 3, 2, 3, 'EN_LINEA', '{COSTOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-11-24 17:07:29'),
('demo-00349-020', 'DEMO-00349-020', 3, 2, 2, 4, 4, 'EN_LINEA', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-07-04 08:07:43')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00349'
ON CONFLICT DO NOTHING;

-- HMO-00351 · 11 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00351-001', 'DEMO-00351-001', 5, 4, 3, 4, 4, 'TELEFONICO', '{NINGUNO}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-11-02 13:38:44'),
('demo-00351-002', 'DEMO-00351-002', 4, 4, 3, 3, 5, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-09-20 08:40:37'),
('demo-00351-003', 'DEMO-00351-003', 3, 3, 3, 4, 5, 'PRESENCIAL', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-07-07 09:04:22'),
('demo-00351-004', 'DEMO-00351-004', 4, 5, 2, 3, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-18 12:20:41'),
('demo-00351-005', 'DEMO-00351-005', 4, 4, 2, 4, 5, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-12-15 12:16:07'),
('demo-00351-006', 'DEMO-00351-006', 3, 3, 2, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-07-20 10:55:35'),
('demo-00351-007', 'DEMO-00351-007', 4, 4, 2, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-18 17:52:51'),
('demo-00351-008', 'DEMO-00351-008', 5, 4, 3, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-31 12:27:44'),
('demo-00351-009', 'DEMO-00351-009', 3, 3, 4, 3, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-23 16:29:07'),
('demo-00351-010', 'DEMO-00351-010', 3, 3, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-24 11:37:43'),
('demo-00351-011', 'DEMO-00351-011', 4, 3, 3, 3, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-25 11:18:03')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00351'
ON CONFLICT DO NOTHING;

-- HMO-00352 · 10 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00352-001', 'DEMO-00352-001', 5, 5, 5, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-20 09:24:54'),
('demo-00352-002', 'DEMO-00352-002', 4, 3, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-02 12:52:43'),
('demo-00352-003', 'DEMO-00352-003', 4, 5, 3, 5, 4, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-12-05 16:02:05'),
('demo-00352-004', 'DEMO-00352-004', 5, 4, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-22 11:18:38'),
('demo-00352-005', 'DEMO-00352-005', 4, 5, 3, 4, 5, 'TELEFONICO', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-11-18 10:12:02'),
('demo-00352-006', 'DEMO-00352-006', 4, 4, 3, 4, 5, 'TELEFONICO', '{HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-09-10 13:28:01'),
('demo-00352-007', 'DEMO-00352-007', 4, 3, 3, 4, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-14 16:56:50'),
('demo-00352-008', 'DEMO-00352-008', 4, 5, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-27 08:28:44'),
('demo-00352-009', 'DEMO-00352-009', 4, 3, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-06-24 16:02:21'),
('demo-00352-010', 'DEMO-00352-010', 3, 4, 4, 4, 3, 'TELEFONICO', '{}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-07-29 15:44:51')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00352'
ON CONFLICT DO NOTHING;

-- HMO-00357 · 13 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00357-001', 'DEMO-00357-001', 4, 4, 4, 2, 3, 'TELEFONICO', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-09-07 11:29:10'),
('demo-00357-002', 'DEMO-00357-002', 5, 3, 2, 4, 3, 'EN_LINEA', '{REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-07-26 15:44:11'),
('demo-00357-003', 'DEMO-00357-003', 5, 2, 4, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-08 17:41:19'),
('demo-00357-004', 'DEMO-00357-004', 3, 4, 2, 4, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', true, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-07-03 16:04:40'),
('demo-00357-005', 'DEMO-00357-005', 3, 4, 3, 2, 4, 'TELEFONICO', '{NINGUNO}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-09-24 10:27:39'),
('demo-00357-006', 'DEMO-00357-006', 3, 3, 3, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-13 15:13:44'),
('demo-00357-007', 'DEMO-00357-007', 5, 4, 3, 2, 4, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-08 15:09:56'),
('demo-00357-008', 'DEMO-00357-008', 2, 4, 3, 3, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-18 12:19:12'),
('demo-00357-009', 'DEMO-00357-009', 4, 3, 3, 2, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-11-03 10:20:38'),
('demo-00357-010', 'DEMO-00357-010', 3, 3, 2, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-07 12:02:24'),
('demo-00357-011', 'DEMO-00357-011', 4, 3, 3, 4, 3, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-19 11:06:55'),
('demo-00357-012', 'DEMO-00357-012', 4, 3, 3, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-06 11:32:46'),
('demo-00357-013', 'DEMO-00357-013', 5, 3, 4, 3, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-14 16:52:00')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00357'
ON CONFLICT DO NOTHING;

-- HMO-00358 · 17 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00358-001', 'DEMO-00358-001', 5, 2, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-06 14:16:57'),
('demo-00358-002', 'DEMO-00358-002', 3, 4, 3, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-10-18 08:15:53'),
('demo-00358-003', 'DEMO-00358-003', 3, 2, 3, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-13 12:00:28'),
('demo-00358-004', 'DEMO-00358-004', 4, 3, 4, 4, 4, 'TELEFONICO', '{SIN_RESPUESTA}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-20 12:40:18'),
('demo-00358-005', 'DEMO-00358-005', 4, 2, 2, 2, 3, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-17 15:05:20'),
('demo-00358-006', 'DEMO-00358-006', 4, 3, 3, 2, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', true, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-12-03 08:37:20'),
('demo-00358-007', 'DEMO-00358-007', 3, 4, 3, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-27 14:20:02'),
('demo-00358-008', 'DEMO-00358-008', 4, 2, 2, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-26 12:48:27'),
('demo-00358-009', 'DEMO-00358-009', 4, 2, 2, 2, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-17 11:13:09'),
('demo-00358-010', 'DEMO-00358-010', 3, 2, 3, 4, 4, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-06-24 16:02:12'),
('demo-00358-011', 'DEMO-00358-011', 4, 3, 4, 3, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-10 13:53:26'),
('demo-00358-012', 'DEMO-00358-012', 3, 3, 2, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-12 14:18:26'),
('demo-00358-013', 'DEMO-00358-013', 3, 3, 3, 3, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-11-16 14:54:25'),
('demo-00358-014', 'DEMO-00358-014', 5, 2, 3, 2, 3, 'TELEFONICO', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-07-19 08:13:03'),
('demo-00358-015', 'DEMO-00358-015', 3, 3, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-10 12:45:38'),
('demo-00358-016', 'DEMO-00358-016', 3, 4, 4, 3, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-24 17:37:55'),
('demo-00358-017', 'DEMO-00358-017', 5, 3, 2, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-12 14:34:15')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00358'
ON CONFLICT DO NOTHING;

-- HMO-00359 · 12 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00359-001', 'DEMO-00359-001', 4, 3, 4, 2, 5, 'EN_LINEA', '{REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-10-18 13:49:32'),
('demo-00359-002', 'DEMO-00359-002', 5, 4, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-31 14:18:46'),
('demo-00359-003', 'DEMO-00359-003', 4, 4, 3, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-12-13 15:53:24'),
('demo-00359-004', 'DEMO-00359-004', 4, 3, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-04 13:38:06'),
('demo-00359-005', 'DEMO-00359-005', 5, 4, 4, 3, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-26 15:11:58'),
('demo-00359-006', 'DEMO-00359-006', 4, 3, 4, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-13 13:23:40'),
('demo-00359-007', 'DEMO-00359-007', 3, 4, 3, 4, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-13 14:34:30'),
('demo-00359-008', 'DEMO-00359-008', 4, 3, 3, 2, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-15 13:33:51'),
('demo-00359-009', 'DEMO-00359-009', 5, 4, 3, 4, 5, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-26 14:13:06'),
('demo-00359-010', 'DEMO-00359-010', 3, 3, 3, 4, 4, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-08-25 12:46:59'),
('demo-00359-011', 'DEMO-00359-011', 4, 4, 4, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-09-21 13:42:28'),
('demo-00359-012', 'DEMO-00359-012', 4, 4, 3, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-03 12:11:51')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00359'
ON CONFLICT DO NOTHING;

-- HMO-00361 · 23 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00361-001', 'DEMO-00361-001', 3, 5, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-08-23 11:50:22'),
('demo-00361-002', 'DEMO-00361-002', 3, 4, 5, 2, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-06 15:14:31'),
('demo-00361-003', 'DEMO-00361-003', 5, 3, 3, 4, 5, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-15 16:25:00'),
('demo-00361-004', 'DEMO-00361-004', 4, 4, 4, 4, 5, 'EN_LINEA', '{SIN_RESPUESTA}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-09-09 17:32:20'),
('demo-00361-005', 'DEMO-00361-005', 4, 5, 2, 3, 5, 'EN_LINEA', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-11 13:35:24'),
('demo-00361-006', 'DEMO-00361-006', 4, 4, 4, 4, 4, 'TELEFONICO', '{NINGUNO}', true, NULL, 'SIN_COMENTARIO', '2026-11-11 10:54:18'),
('demo-00361-007', 'DEMO-00361-007', 4, 5, 3, 4, 5, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-31 15:26:58'),
('demo-00361-008', 'DEMO-00361-008', 5, 3, 3, 2, 4, 'TELEFONICO', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-09-04 17:16:38'),
('demo-00361-009', 'DEMO-00361-009', 4, 4, 3, 2, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-16 17:53:12'),
('demo-00361-010', 'DEMO-00361-010', 4, 3, 4, 3, 3, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-04 14:02:16'),
('demo-00361-011', 'DEMO-00361-011', 4, 4, 3, 4, 5, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-20 10:18:13'),
('demo-00361-012', 'DEMO-00361-012', 4, 4, 4, 3, 5, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-24 08:13:29'),
('demo-00361-013', 'DEMO-00361-013', 3, 5, 3, 3, 5, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-08 17:43:11'),
('demo-00361-014', 'DEMO-00361-014', 3, 3, 3, 4, 5, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-03 17:25:17'),
('demo-00361-015', 'DEMO-00361-015', 3, 4, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-05 08:07:45'),
('demo-00361-016', 'DEMO-00361-016', 5, 3, 4, 4, 3, 'PRESENCIAL', '{}', true, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-12-14 12:47:08'),
('demo-00361-017', 'DEMO-00361-017', 4, 2, 2, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-01 09:50:08'),
('demo-00361-018', 'DEMO-00361-018', 4, 3, 3, 3, 5, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-12 10:18:42'),
('demo-00361-019', 'DEMO-00361-019', 5, 4, 3, 4, 5, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-11-23 16:37:25'),
('demo-00361-020', 'DEMO-00361-020', 4, 5, 3, 3, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-19 11:34:35'),
('demo-00361-021', 'DEMO-00361-021', 5, 3, 4, 4, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-09-07 13:09:00'),
('demo-00361-022', 'DEMO-00361-022', 4, 4, 3, 2, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-30 15:46:07'),
('demo-00361-023', 'DEMO-00361-023', 4, 3, 3, 3, 4, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-10 13:20:49')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00361'
ON CONFLICT DO NOTHING;

-- HMO-00364 · 13 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00364-001', 'DEMO-00364-001', 2, 2, 4, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-27 17:21:42'),
('demo-00364-002', 'DEMO-00364-002', 3, 3, 3, 2, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-03 10:52:15'),
('demo-00364-003', 'DEMO-00364-003', 4, 2, 3, 1, 4, 'TELEFONICO', '{NO_CONTESTARON,SIN_RESPUESTA,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-10-14 11:32:21'),
('demo-00364-004', 'DEMO-00364-004', 2, 3, 2, 4, 4, 'EN_LINEA', '{COSTOS_EXCESIVOS}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-07-10 12:34:37'),
('demo-00364-005', 'DEMO-00364-005', 4, 4, 4, 2, 4, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-23 12:59:20'),
('demo-00364-006', 'DEMO-00364-006', 3, 2, 2, 2, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-06 13:30:57'),
('demo-00364-007', 'DEMO-00364-007', 3, 2, 4, 2, 2, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-14 12:43:38'),
('demo-00364-008', 'DEMO-00364-008', 4, 4, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-07-18 12:05:27'),
('demo-00364-009', 'DEMO-00364-009', 5, 3, 3, 2, 3, 'TELEFONICO', '{}', true, NULL, 'SIN_COMENTARIO', '2026-12-07 16:49:26'),
('demo-00364-010', 'DEMO-00364-010', 4, 2, 2, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-30 16:21:28'),
('demo-00364-011', 'DEMO-00364-011', 3, 3, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-09 11:38:44'),
('demo-00364-012', 'DEMO-00364-012', 3, 4, 4, 3, 3, 'EN_LINEA', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-07-08 09:30:28'),
('demo-00364-013', 'DEMO-00364-013', 4, 2, 3, 3, 2, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-11-20 16:23:21')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00364'
ON CONFLICT DO NOTHING;

-- HMO-00366 · 10 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00366-001', 'DEMO-00366-001', 4, 2, 2, 2, 3, 'TELEFONICO', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-07-30 13:30:38'),
('demo-00366-002', 'DEMO-00366-002', 2, 3, 4, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-10-17 12:52:14'),
('demo-00366-003', 'DEMO-00366-003', 4, 3, 4, 2, 2, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-12-14 09:44:12'),
('demo-00366-004', 'DEMO-00366-004', 3, 2, 3, 3, 4, 'EN_LINEA', '{}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-07-08 11:52:53'),
('demo-00366-005', 'DEMO-00366-005', 3, 2, 3, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-09 16:38:25'),
('demo-00366-006', 'DEMO-00366-006', 3, 4, 2, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-10-12 11:31:54'),
('demo-00366-007', 'DEMO-00366-007', 3, 2, 3, 2, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-17 08:53:55'),
('demo-00366-008', 'DEMO-00366-008', 4, 3, 3, 3, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-13 13:32:22'),
('demo-00366-009', 'DEMO-00366-009', 4, 3, 3, 3, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-08-24 10:51:54'),
('demo-00366-010', 'DEMO-00366-010', 3, 3, 3, 2, 4, 'TELEFONICO', '{NO_CONTESTARON,SIN_RESPUESTA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-25 14:24:13')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00366'
ON CONFLICT DO NOTHING;

-- HMO-00380 · 7 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00380-001', 'DEMO-00380-001', 3, 3, 2, 3, 4, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-10-14 13:58:50'),
('demo-00380-002', 'DEMO-00380-002', 4, 3, 3, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-25 15:16:41'),
('demo-00380-003', 'DEMO-00380-003', 4, 2, 3, 3, 4, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-07-24 09:56:08'),
('demo-00380-004', 'DEMO-00380-004', 4, 3, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-12-05 14:55:51'),
('demo-00380-005', 'DEMO-00380-005', 4, 3, 2, 3, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-11 16:45:31'),
('demo-00380-006', 'DEMO-00380-006', 3, 2, 4, 3, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-23 12:57:46'),
('demo-00380-007', 'DEMO-00380-007', 4, 3, 3, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-13 15:39:37')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00380'
ON CONFLICT DO NOTHING;

-- HMO-00381 · 4 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00381-001', 'DEMO-00381-001', 3, 2, 2, 2, 2, 'EN_LINEA', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-08 12:54:34'),
('demo-00381-002', 'DEMO-00381-002', 4, 2, 2, 2, 2, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-12 14:13:50'),
('demo-00381-003', 'DEMO-00381-003', 3, 3, 3, 3, 2, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-04 10:57:59'),
('demo-00381-004', 'DEMO-00381-004', 4, 3, 2, 2, 3, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-27 14:37:20')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00381'
ON CONFLICT DO NOTHING;

-- HMO-00382 · 19 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00382-001', 'DEMO-00382-001', 4, 3, 4, 4, 2, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-07-29 08:30:15'),
('demo-00382-002', 'DEMO-00382-002', 4, 2, 4, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-09-13 09:31:49'),
('demo-00382-003', 'DEMO-00382-003', 4, 3, 4, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-07-27 10:41:34'),
('demo-00382-004', 'DEMO-00382-004', 3, 3, 4, 3, 3, 'EN_LINEA', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-10-03 11:43:25'),
('demo-00382-005', 'DEMO-00382-005', 3, 3, 4, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-11-01 14:59:39'),
('demo-00382-006', 'DEMO-00382-006', 3, 2, 4, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-08-18 08:17:42'),
('demo-00382-007', 'DEMO-00382-007', 5, 4, 2, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-02 12:04:27'),
('demo-00382-008', 'DEMO-00382-008', 5, 3, 3, 3, 2, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-11-10 16:41:54'),
('demo-00382-009', 'DEMO-00382-009', 4, 3, 4, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-26 08:06:31'),
('demo-00382-010', 'DEMO-00382-010', 4, 3, 2, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-10-26 08:58:28'),
('demo-00382-011', 'DEMO-00382-011', 3, 2, 2, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-06-25 11:16:35'),
('demo-00382-012', 'DEMO-00382-012', 3, 3, 4, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-17 09:49:07'),
('demo-00382-013', 'DEMO-00382-013', 4, 3, 4, 2, 4, 'TELEFONICO', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-21 16:54:11'),
('demo-00382-014', 'DEMO-00382-014', 3, 4, 2, 3, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-29 13:16:06'),
('demo-00382-015', 'DEMO-00382-015', 3, 3, 4, 4, 2, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-01 16:17:18'),
('demo-00382-016', 'DEMO-00382-016', 4, 2, 4, 3, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-14 12:19:56'),
('demo-00382-017', 'DEMO-00382-017', 4, 2, 2, 2, 3, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-08-14 15:56:14'),
('demo-00382-018', 'DEMO-00382-018', 5, 3, 4, 2, 4, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-09-22 11:50:07'),
('demo-00382-019', 'DEMO-00382-019', 4, 3, 2, 2, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-07-09 17:01:49')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00382'
ON CONFLICT DO NOTHING;

-- HMO-00399 · 13 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00399-001', 'DEMO-00399-001', 5, 4, 4, 3, 4, 'EN_LINEA', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-03 16:59:04'),
('demo-00399-002', 'DEMO-00399-002', 5, 3, 3, 5, 5, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-14 08:27:05'),
('demo-00399-003', 'DEMO-00399-003', 5, 3, 5, 3, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-07 12:10:06'),
('demo-00399-004', 'DEMO-00399-004', 5, 5, 5, 3, 5, 'TELEFONICO', '{SIN_RESPUESTA,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-08-05 13:27:02'),
('demo-00399-005', 'DEMO-00399-005', 5, 5, 3, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-04 15:09:58'),
('demo-00399-006', 'DEMO-00399-006', 5, 4, 5, 3, 5, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-06 11:58:51'),
('demo-00399-007', 'DEMO-00399-007', 4, 5, 4, 5, 4, 'TELEFONICO', '{NO_CONTESTARON,HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-18 10:25:51'),
('demo-00399-008', 'DEMO-00399-008', 4, 5, 3, 3, 5, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-06-20 14:52:07'),
('demo-00399-009', 'DEMO-00399-009', 4, 5, 4, 3, 4, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-06 08:36:52'),
('demo-00399-010', 'DEMO-00399-010', 4, 3, 3, 3, 5, 'EN_LINEA', '{SIN_RESPUESTA,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-07-20 16:30:06'),
('demo-00399-011', 'DEMO-00399-011', 4, 4, 5, 4, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-08-11 14:32:56'),
('demo-00399-012', 'DEMO-00399-012', 3, 4, 5, 4, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-02 14:21:54'),
('demo-00399-013', 'DEMO-00399-013', 4, 5, 4, 3, 3, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-09-22 14:19:45')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00399'
ON CONFLICT DO NOTHING;

-- HMO-00400 · 22 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00400-001', 'DEMO-00400-001', 4, 3, 4, 3, 5, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-07 11:09:45'),
('demo-00400-002', 'DEMO-00400-002', 4, 4, 4, 4, 5, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-30 11:31:29'),
('demo-00400-003', 'DEMO-00400-003', 4, 4, 4, 4, 4, 'EN_LINEA', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-08-11 08:58:19'),
('demo-00400-004', 'DEMO-00400-004', 4, 3, 5, 4, 5, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-10 12:32:20'),
('demo-00400-005', 'DEMO-00400-005', 4, 3, 4, 5, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-26 10:43:38'),
('demo-00400-006', 'DEMO-00400-006', 4, 4, 4, 4, 5, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-27 11:57:06'),
('demo-00400-007', 'DEMO-00400-007', 5, 3, 3, 3, 5, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-08-23 12:41:50'),
('demo-00400-008', 'DEMO-00400-008', 3, 5, 4, 3, 5, 'TELEFONICO', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-09-06 17:26:59'),
('demo-00400-009', 'DEMO-00400-009', 4, 4, 4, 4, 4, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-08 15:42:24'),
('demo-00400-010', 'DEMO-00400-010', 5, 4, 3, 4, 5, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-18 12:15:09'),
('demo-00400-011', 'DEMO-00400-011', 5, 5, 4, 4, 5, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-07-16 16:56:36'),
('demo-00400-012', 'DEMO-00400-012', 5, 5, 4, 3, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-28 10:28:10'),
('demo-00400-013', 'DEMO-00400-013', 5, 4, 5, 5, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-18 13:57:03'),
('demo-00400-014', 'DEMO-00400-014', 5, 3, 5, 4, 5, 'EN_LINEA', '{DIFICIL_ENCONTRAR,TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-01 15:37:09'),
('demo-00400-015', 'DEMO-00400-015', 5, 4, 3, 3, 5, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-13 08:32:56'),
('demo-00400-016', 'DEMO-00400-016', 4, 4, 4, 4, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-23 15:20:46'),
('demo-00400-017', 'DEMO-00400-017', 5, 5, 5, 4, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-05 14:08:24'),
('demo-00400-018', 'DEMO-00400-018', 5, 5, 3, 4, 5, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-06 14:00:26'),
('demo-00400-019', 'DEMO-00400-019', 5, 4, 4, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-11-23 13:26:40'),
('demo-00400-020', 'DEMO-00400-020', 4, 4, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-06-21 15:46:29'),
('demo-00400-021', 'DEMO-00400-021', 5, 4, 4, 3, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-04 13:54:38'),
('demo-00400-022', 'DEMO-00400-022', 4, 4, 3, 3, 4, 'EN_LINEA', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-08-23 12:48:27')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00400'
ON CONFLICT DO NOTHING;

-- HMO-00402 · 17 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00402-001', 'DEMO-00402-001', 5, 3, 5, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-12-02 16:48:15'),
('demo-00402-002', 'DEMO-00402-002', 4, 3, 5, 3, 4, 'TELEFONICO', '{NO_CONTESTARON,HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-19 11:31:16'),
('demo-00402-003', 'DEMO-00402-003', 5, 4, 3, 4, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-25 13:26:38'),
('demo-00402-004', 'DEMO-00402-004', 4, 5, 5, 3, 4, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-16 16:21:50'),
('demo-00402-005', 'DEMO-00402-005', 3, 3, 3, 4, 5, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-09-03 15:52:20'),
('demo-00402-006', 'DEMO-00402-006', 5, 5, 3, 3, 5, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-07-29 12:04:41'),
('demo-00402-007', 'DEMO-00402-007', 4, 4, 4, 5, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-12-13 09:19:23'),
('demo-00402-008', 'DEMO-00402-008', 4, 4, 4, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-08-31 09:42:24'),
('demo-00402-009', 'DEMO-00402-009', 5, 5, 4, 3, 4, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-10-06 13:05:33'),
('demo-00402-010', 'DEMO-00402-010', 4, 5, 4, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-31 09:36:33'),
('demo-00402-011', 'DEMO-00402-011', 3, 4, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-02 14:06:45'),
('demo-00402-012', 'DEMO-00402-012', 4, 5, 5, 4, 3, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-12 10:08:05'),
('demo-00402-013', 'DEMO-00402-013', 4, 5, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-11 14:00:21'),
('demo-00402-014', 'DEMO-00402-014', 5, 5, 5, 5, 5, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-06-26 12:56:31'),
('demo-00402-015', 'DEMO-00402-015', 5, 5, 3, 3, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-13 11:48:18'),
('demo-00402-016', 'DEMO-00402-016', 4, 3, 3, 4, 4, 'EN_LINEA', '{}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-11-17 15:48:07'),
('demo-00402-017', 'DEMO-00402-017', 5, 3, 3, 4, 4, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-20 14:24:43')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00402'
ON CONFLICT DO NOTHING;

-- HMO-00403 · 26 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00403-001', 'DEMO-00403-001', 5, 3, 3, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-16 17:47:49'),
('demo-00403-002', 'DEMO-00403-002', 4, 3, 4, 3, 5, 'PRESENCIAL', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-09-02 11:42:22'),
('demo-00403-003', 'DEMO-00403-003', 5, 3, 4, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-06 11:54:37'),
('demo-00403-004', 'DEMO-00403-004', 5, 3, 4, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-09-05 16:28:09'),
('demo-00403-005', 'DEMO-00403-005', 4, 4, 5, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-08 16:53:00'),
('demo-00403-006', 'DEMO-00403-006', 4, 3, 3, 3, 5, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-24 14:13:43'),
('demo-00403-007', 'DEMO-00403-007', 5, 3, 5, 4, 5, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-02 16:53:05'),
('demo-00403-008', 'DEMO-00403-008', 5, 5, 3, 5, 5, 'TELEFONICO', '{NO_CONTESTARON}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-09-08 12:15:18'),
('demo-00403-009', 'DEMO-00403-009', 5, 4, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-12-14 10:38:50'),
('demo-00403-010', 'DEMO-00403-010', 5, 5, 3, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-09 16:10:13'),
('demo-00403-011', 'DEMO-00403-011', 4, 4, 5, 4, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-06-30 10:56:08'),
('demo-00403-012', 'DEMO-00403-012', 5, 5, 3, 4, 5, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-20 17:12:12'),
('demo-00403-013', 'DEMO-00403-013', 5, 4, 3, 5, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-08 13:43:57'),
('demo-00403-014', 'DEMO-00403-014', 5, 5, 3, 4, 4, 'TELEFONICO', '{SIN_RESPUESTA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-12 13:59:09'),
('demo-00403-015', 'DEMO-00403-015', 4, 4, 3, 5, 5, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-07 13:24:35'),
('demo-00403-016', 'DEMO-00403-016', 4, 3, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-28 11:14:50'),
('demo-00403-017', 'DEMO-00403-017', 5, 3, 5, 3, 5, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-01 15:52:50'),
('demo-00403-018', 'DEMO-00403-018', 5, 4, 5, 4, 5, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-07 15:14:50'),
('demo-00403-019', 'DEMO-00403-019', 5, 4, 5, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-12-05 16:04:39'),
('demo-00403-020', 'DEMO-00403-020', 4, 3, 5, 3, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-07-31 16:59:10'),
('demo-00403-021', 'DEMO-00403-021', 4, 4, 5, 5, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-26 12:27:13'),
('demo-00403-022', 'DEMO-00403-022', 3, 4, 5, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-02 09:39:54'),
('demo-00403-023', 'DEMO-00403-023', 4, 4, 5, 3, 5, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-14 11:29:47'),
('demo-00403-024', 'DEMO-00403-024', 5, 3, 3, 5, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-04 10:17:36'),
('demo-00403-025', 'DEMO-00403-025', 4, 3, 3, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-26 08:55:17'),
('demo-00403-026', 'DEMO-00403-026', 4, 5, 3, 5, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-22 11:48:41')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00403'
ON CONFLICT DO NOTHING;

-- HMO-00411 · 17 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00411-001', 'DEMO-00411-001', 5, 3, 5, 3, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-01 12:53:38'),
('demo-00411-002', 'DEMO-00411-002', 3, 4, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-05 17:03:23'),
('demo-00411-003', 'DEMO-00411-003', 4, 4, 3, 3, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-07 11:12:28'),
('demo-00411-004', 'DEMO-00411-004', 4, 4, 2, 5, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-09 17:06:12'),
('demo-00411-005', 'DEMO-00411-005', 4, 3, 2, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-07-01 17:26:14'),
('demo-00411-006', 'DEMO-00411-006', 4, 3, 4, 4, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-05 13:50:48'),
('demo-00411-007', 'DEMO-00411-007', 5, 3, 3, 3, 5, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-18 16:12:23'),
('demo-00411-008', 'DEMO-00411-008', 5, 2, 2, 4, 3, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-08-21 15:39:02'),
('demo-00411-009', 'DEMO-00411-009', 4, 5, 3, 4, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-05 17:36:51'),
('demo-00411-010', 'DEMO-00411-010', 4, 5, 4, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-09-25 15:08:14'),
('demo-00411-011', 'DEMO-00411-011', 3, 3, 3, 3, 5, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-22 12:07:47'),
('demo-00411-012', 'DEMO-00411-012', 3, 3, 4, 4, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-14 08:59:47'),
('demo-00411-013', 'DEMO-00411-013', 3, 5, 4, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-07-08 15:50:25'),
('demo-00411-014', 'DEMO-00411-014', 4, 2, 3, 3, 3, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-17 16:05:49'),
('demo-00411-015', 'DEMO-00411-015', 4, 4, 4, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-08-16 17:06:03'),
('demo-00411-016', 'DEMO-00411-016', 4, 4, 3, 3, 5, 'TELEFONICO', '{HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-10-05 17:44:08'),
('demo-00411-017', 'DEMO-00411-017', 4, 4, 3, 3, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-11-21 08:01:50')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00411'
ON CONFLICT DO NOTHING;

-- HMO-00412 · 11 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00412-001', 'DEMO-00412-001', 4, 3, 3, 4, 3, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-12-12 15:33:44'),
('demo-00412-002', 'DEMO-00412-002', 4, 4, 3, 2, 5, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-08-28 08:23:19'),
('demo-00412-003', 'DEMO-00412-003', 5, 4, 2, 5, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-28 13:07:22'),
('demo-00412-004', 'DEMO-00412-004', 3, 3, 2, 4, 5, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-11-15 12:55:54'),
('demo-00412-005', 'DEMO-00412-005', 4, 4, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-11-12 12:57:10'),
('demo-00412-006', 'DEMO-00412-006', 5, 3, 3, 4, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-20 12:31:10'),
('demo-00412-007', 'DEMO-00412-007', 4, 5, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-11 16:10:57'),
('demo-00412-008', 'DEMO-00412-008', 5, 4, 4, 3, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-11 13:37:14'),
('demo-00412-009', 'DEMO-00412-009', 4, 3, 5, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-04 10:49:35'),
('demo-00412-010', 'DEMO-00412-010', 5, 5, 3, 4, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-12 12:14:34'),
('demo-00412-011', 'DEMO-00412-011', 4, 5, 4, 4, 4, 'TELEFONICO', '{SIN_RESPUESTA,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-11-04 11:05:58')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00412'
ON CONFLICT DO NOTHING;

-- HMO-00413 · 25 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00413-001', 'DEMO-00413-001', 4, 3, 4, 2, 4, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-08-30 12:18:25'),
('demo-00413-002', 'DEMO-00413-002', 4, 3, 2, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-08-05 08:06:04'),
('demo-00413-003', 'DEMO-00413-003', 5, 3, 4, 4, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-25 16:41:50'),
('demo-00413-004', 'DEMO-00413-004', 4, 4, 4, 2, 4, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-08-06 14:20:23'),
('demo-00413-005', 'DEMO-00413-005', 4, 3, 4, 4, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-28 08:39:27'),
('demo-00413-006', 'DEMO-00413-006', 3, 5, 3, 3, 4, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-09 16:39:09'),
('demo-00413-007', 'DEMO-00413-007', 4, 3, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-24 12:13:00'),
('demo-00413-008', 'DEMO-00413-008', 4, 4, 4, 3, 4, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-07-02 09:37:20'),
('demo-00413-009', 'DEMO-00413-009', 5, 4, 5, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-09-14 13:11:57'),
('demo-00413-010', 'DEMO-00413-010', 4, 3, 4, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-10-26 08:47:53'),
('demo-00413-011', 'DEMO-00413-011', 5, 3, 5, 3, 5, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-07 13:30:53'),
('demo-00413-012', 'DEMO-00413-012', 4, 4, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-25 10:59:22'),
('demo-00413-013', 'DEMO-00413-013', 5, 4, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-17 10:17:02'),
('demo-00413-014', 'DEMO-00413-014', 3, 3, 3, 3, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-24 09:10:31'),
('demo-00413-015', 'DEMO-00413-015', 4, 3, 2, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-21 16:58:05'),
('demo-00413-016', 'DEMO-00413-016', 4, 5, 5, 4, 4, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-22 14:54:19'),
('demo-00413-017', 'DEMO-00413-017', 4, 3, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-24 09:31:21'),
('demo-00413-018', 'DEMO-00413-018', 3, 4, 4, 3, 5, 'EN_LINEA', '{DIFICIL_ENCONTRAR,SIN_RESPUESTA,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-26 14:16:56'),
('demo-00413-019', 'DEMO-00413-019', 3, 5, 4, 5, 4, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-06 14:11:18'),
('demo-00413-020', 'DEMO-00413-020', 5, 5, 2, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-19 17:46:23'),
('demo-00413-021', 'DEMO-00413-021', 5, 4, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-24 15:21:30'),
('demo-00413-022', 'DEMO-00413-022', 5, 5, 3, 3, 3, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-23 15:05:51'),
('demo-00413-023', 'DEMO-00413-023', 4, 3, 3, 4, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-08 17:51:51'),
('demo-00413-024', 'DEMO-00413-024', 5, 4, 3, 3, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-10-21 08:52:03'),
('demo-00413-025', 'DEMO-00413-025', 5, 4, 3, 4, 5, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-27 12:49:01')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00413'
ON CONFLICT DO NOTHING;

-- HMO-00420 · 18 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00420-001', 'DEMO-00420-001', 4, 4, 3, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-08-01 08:52:02'),
('demo-00420-002', 'DEMO-00420-002', 3, 3, 4, 2, 3, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-02 09:47:30'),
('demo-00420-003', 'DEMO-00420-003', 4, 2, 3, 3, 2, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-30 11:04:17'),
('demo-00420-004', 'DEMO-00420-004', 5, 2, 4, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-08-19 15:46:25'),
('demo-00420-005', 'DEMO-00420-005', 3, 2, 3, 2, 4, 'TELEFONICO', '{NO_CONTESTARON}', false, NULL, 'SIN_COMENTARIO', '2026-09-17 10:46:06'),
('demo-00420-006', 'DEMO-00420-006', 3, 3, 3, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-17 08:01:07'),
('demo-00420-007', 'DEMO-00420-007', 3, 4, 2, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-11-04 13:49:02'),
('demo-00420-008', 'DEMO-00420-008', 3, 3, 2, 2, 3, 'EN_LINEA', '{SIN_RESPUESTA,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-04 16:07:27'),
('demo-00420-009', 'DEMO-00420-009', 2, 4, 4, 2, 2, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-21 09:53:30'),
('demo-00420-010', 'DEMO-00420-010', 4, 3, 3, 3, 4, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-10-04 12:01:30'),
('demo-00420-011', 'DEMO-00420-011', 4, 3, 4, 2, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-12-01 15:01:46'),
('demo-00420-012', 'DEMO-00420-012', 5, 3, 3, 3, 2, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-16 08:22:04'),
('demo-00420-013', 'DEMO-00420-013', 3, 3, 3, 3, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-09-06 16:55:09'),
('demo-00420-014', 'DEMO-00420-014', 4, 2, 2, 3, 3, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-22 09:46:22'),
('demo-00420-015', 'DEMO-00420-015', 3, 4, 4, 3, 4, 'TELEFONICO', '{NINGUNO}', true, NULL, 'SIN_COMENTARIO', '2026-10-20 13:25:36'),
('demo-00420-016', 'DEMO-00420-016', 4, 2, 4, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-08 13:43:23'),
('demo-00420-017', 'DEMO-00420-017', 4, 2, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-10-11 13:54:08'),
('demo-00420-018', 'DEMO-00420-018', 4, 3, 2, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-10 14:13:10')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00420'
ON CONFLICT DO NOTHING;

-- HMO-00424 · 4 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00424-001', 'DEMO-00424-001', 5, 4, 4, 5, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-05 16:30:45'),
('demo-00424-002', 'DEMO-00424-002', 4, 4, 4, 2, 5, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-26 09:48:26'),
('demo-00424-003', 'DEMO-00424-003', 5, 5, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-24 09:26:17'),
('demo-00424-004', 'DEMO-00424-004', 5, 3, 4, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-23 17:06:59')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00424'
ON CONFLICT DO NOTHING;

-- HMO-00433 · 12 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00433-001', 'DEMO-00433-001', 3, 3, 5, 4, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-25 09:53:49'),
('demo-00433-002', 'DEMO-00433-002', 5, 4, 5, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-17 08:30:40'),
('demo-00433-003', 'DEMO-00433-003', 4, 4, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-19 16:30:31'),
('demo-00433-004', 'DEMO-00433-004', 5, 3, 3, 3, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-09-30 11:16:38'),
('demo-00433-005', 'DEMO-00433-005', 4, 3, 4, 3, 3, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-02 16:11:59'),
('demo-00433-006', 'DEMO-00433-006', 3, 3, 3, 3, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-13 09:40:46'),
('demo-00433-007', 'DEMO-00433-007', 4, 5, 4, 4, 4, 'TELEFONICO', '{NO_CONTESTARON,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-02 10:17:44'),
('demo-00433-008', 'DEMO-00433-008', 4, 3, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-29 10:14:38'),
('demo-00433-009', 'DEMO-00433-009', 4, 5, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-05 09:41:07'),
('demo-00433-010', 'DEMO-00433-010', 4, 3, 2, 3, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-05 14:56:16'),
('demo-00433-011', 'DEMO-00433-011', 5, 3, 4, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-30 12:31:03'),
('demo-00433-012', 'DEMO-00433-012', 4, 3, 4, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-11-11 13:28:07')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00433'
ON CONFLICT DO NOTHING;

-- HMO-00436 · 24 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00436-001', 'DEMO-00436-001', 4, 3, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-22 08:27:01'),
('demo-00436-002', 'DEMO-00436-002', 4, 4, 3, 4, 5, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-28 12:12:52'),
('demo-00436-003', 'DEMO-00436-003', 5, 4, 4, 3, 4, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA,HORARIO_RESTRINGIDO}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-09-09 08:51:41'),
('demo-00436-004', 'DEMO-00436-004', 5, 4, 4, 2, 5, 'EN_LINEA', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-11 12:17:21'),
('demo-00436-005', 'DEMO-00436-005', 4, 3, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-02 09:10:55'),
('demo-00436-006', 'DEMO-00436-006', 4, 2, 3, 4, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-07 17:15:31'),
('demo-00436-007', 'DEMO-00436-007', 3, 4, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-01 13:47:49'),
('demo-00436-008', 'DEMO-00436-008', 5, 4, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-02 10:42:28'),
('demo-00436-009', 'DEMO-00436-009', 5, 3, 3, 2, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-24 08:43:39'),
('demo-00436-010', 'DEMO-00436-010', 3, 3, 3, 3, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-18 09:27:58'),
('demo-00436-011', 'DEMO-00436-011', 4, 3, 4, 2, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-28 13:28:13'),
('demo-00436-012', 'DEMO-00436-012', 3, 4, 2, 2, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-11-06 13:40:30'),
('demo-00436-013', 'DEMO-00436-013', 3, 3, 3, 3, 3, 'EN_LINEA', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-10-03 12:17:02'),
('demo-00436-014', 'DEMO-00436-014', 3, 3, 2, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-06-19 12:58:43'),
('demo-00436-015', 'DEMO-00436-015', 3, 4, 2, 3, 3, 'TELEFONICO', '{NO_CONTESTARON,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-07-07 12:24:54'),
('demo-00436-016', 'DEMO-00436-016', 3, 3, 4, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-07 15:14:49'),
('demo-00436-017', 'DEMO-00436-017', 3, 3, 2, 2, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-28 12:51:04'),
('demo-00436-018', 'DEMO-00436-018', 3, 2, 2, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-10-28 12:22:59'),
('demo-00436-019', 'DEMO-00436-019', 3, 4, 2, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-30 13:47:15'),
('demo-00436-020', 'DEMO-00436-020', 3, 3, 2, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-07-21 14:36:04'),
('demo-00436-021', 'DEMO-00436-021', 3, 2, 4, 4, 4, 'EN_LINEA', '{PLATAFORMA_FALLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-06 17:17:25'),
('demo-00436-022', 'DEMO-00436-022', 5, 4, 4, 3, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-09-30 09:23:51'),
('demo-00436-023', 'DEMO-00436-023', 3, 4, 3, 2, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-15 09:17:11'),
('demo-00436-024', 'DEMO-00436-024', 5, 3, 3, 4, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-22 11:04:19')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00436'
ON CONFLICT DO NOTHING;

-- HMO-00438 · 26 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00438-001', 'DEMO-00438-001', 3, 3, 3, 3, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-09 08:30:06'),
('demo-00438-002', 'DEMO-00438-002', 3, 3, 4, 4, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-07 14:33:35'),
('demo-00438-003', 'DEMO-00438-003', 4, 3, 2, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-11-07 10:21:42'),
('demo-00438-004', 'DEMO-00438-004', 3, 3, 4, 2, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-07-27 13:55:59'),
('demo-00438-005', 'DEMO-00438-005', 4, 4, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-11 16:17:17'),
('demo-00438-006', 'DEMO-00438-006', 3, 3, 2, 2, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-14 15:04:10'),
('demo-00438-007', 'DEMO-00438-007', 3, 4, 3, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-09-01 13:17:25'),
('demo-00438-008', 'DEMO-00438-008', 4, 4, 2, 3, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-20 12:52:18'),
('demo-00438-009', 'DEMO-00438-009', 4, 3, 2, 3, 2, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-06 10:41:08'),
('demo-00438-010', 'DEMO-00438-010', 4, 4, 3, 2, 3, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-20 09:04:08'),
('demo-00438-011', 'DEMO-00438-011', 4, 4, 2, 3, 4, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-05 12:38:42'),
('demo-00438-012', 'DEMO-00438-012', 3, 2, 4, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-19 09:22:47'),
('demo-00438-013', 'DEMO-00438-013', 3, 2, 3, 3, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-05 10:57:42'),
('demo-00438-014', 'DEMO-00438-014', 3, 4, 2, 4, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-08 14:05:15'),
('demo-00438-015', 'DEMO-00438-015', 3, 4, 4, 3, 3, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-06-30 10:11:32'),
('demo-00438-016', 'DEMO-00438-016', 3, 3, 3, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-25 09:00:21'),
('demo-00438-017', 'DEMO-00438-017', 4, 4, 3, 3, 4, 'TELEFONICO', '{NINGUNO}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-10-21 10:28:47'),
('demo-00438-018', 'DEMO-00438-018', 4, 3, 3, 3, 2, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-06-24 10:58:02'),
('demo-00438-019', 'DEMO-00438-019', 3, 2, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-23 10:52:24'),
('demo-00438-020', 'DEMO-00438-020', 3, 4, 2, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-01 16:42:48'),
('demo-00438-021', 'DEMO-00438-021', 5, 4, 2, 2, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-14 13:47:36'),
('demo-00438-022', 'DEMO-00438-022', 4, 3, 2, 3, 4, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-09-11 10:02:37'),
('demo-00438-023', 'DEMO-00438-023', 3, 2, 2, 3, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-02 14:59:31'),
('demo-00438-024', 'DEMO-00438-024', 4, 3, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-09-05 09:01:43'),
('demo-00438-025', 'DEMO-00438-025', 4, 4, 2, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-26 09:29:38'),
('demo-00438-026', 'DEMO-00438-026', 4, 2, 3, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-29 09:26:25')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00438'
ON CONFLICT DO NOTHING;

-- HMO-00439 · 24 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00439-001', 'DEMO-00439-001', 4, 4, 2, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-19 11:12:17'),
('demo-00439-002', 'DEMO-00439-002', 4, 3, 3, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-16 10:37:08'),
('demo-00439-003', 'DEMO-00439-003', 5, 3, 3, 4, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-06 09:21:16'),
('demo-00439-004', 'DEMO-00439-004', 5, 4, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-01 08:42:11'),
('demo-00439-005', 'DEMO-00439-005', 3, 4, 4, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-10-30 08:45:42'),
('demo-00439-006', 'DEMO-00439-006', 4, 4, 4, 4, 3, 'TELEFONICO', '{}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-09-16 14:43:31'),
('demo-00439-007', 'DEMO-00439-007', 4, 4, 2, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-15 13:50:06'),
('demo-00439-008', 'DEMO-00439-008', 4, 4, 4, 3, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-09-13 12:18:21'),
('demo-00439-009', 'DEMO-00439-009', 4, 3, 4, 2, 4, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-05 15:34:31'),
('demo-00439-010', 'DEMO-00439-010', 4, 3, 3, 2, 2, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-09 12:46:32'),
('demo-00439-011', 'DEMO-00439-011', 4, 3, 4, 3, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-07 13:02:03'),
('demo-00439-012', 'DEMO-00439-012', 5, 4, 3, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-09-08 16:26:51'),
('demo-00439-013', 'DEMO-00439-013', 3, 3, 3, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-18 09:39:30'),
('demo-00439-014', 'DEMO-00439-014', 4, 4, 3, 4, 5, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-21 12:12:56'),
('demo-00439-015', 'DEMO-00439-015', 4, 4, 2, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-24 13:37:49'),
('demo-00439-016', 'DEMO-00439-016', 4, 4, 2, 4, 3, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-07 11:32:19'),
('demo-00439-017', 'DEMO-00439-017', 4, 2, 4, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-06 08:08:00'),
('demo-00439-018', 'DEMO-00439-018', 4, 3, 3, 2, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-07-19 10:22:11'),
('demo-00439-019', 'DEMO-00439-019', 5, 3, 3, 4, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-19 10:28:37'),
('demo-00439-020', 'DEMO-00439-020', 3, 2, 2, 4, 2, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-11 10:51:58'),
('demo-00439-021', 'DEMO-00439-021', 5, 4, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', true, NULL, 'SIN_COMENTARIO', '2026-10-18 10:05:44'),
('demo-00439-022', 'DEMO-00439-022', 4, 4, 4, 2, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-09-01 09:33:40'),
('demo-00439-023', 'DEMO-00439-023', 3, 2, 3, 3, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-07-24 09:07:22'),
('demo-00439-024', 'DEMO-00439-024', 3, 3, 3, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-10-31 08:09:58')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00439'
ON CONFLICT DO NOTHING;

-- HMO-00440 · 14 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00440-001', 'DEMO-00440-001', 4, 3, 4, 3, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-11 12:59:58'),
('demo-00440-002', 'DEMO-00440-002', 3, 3, 4, 4, 2, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-08-14 14:56:45'),
('demo-00440-003', 'DEMO-00440-003', 4, 4, 4, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-12-01 13:16:21'),
('demo-00440-004', 'DEMO-00440-004', 4, 4, 2, 3, 4, 'TELEFONICO', '{}', true, NULL, 'SIN_COMENTARIO', '2026-09-26 08:57:30'),
('demo-00440-005', 'DEMO-00440-005', 4, 3, 3, 2, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-26 16:43:37'),
('demo-00440-006', 'DEMO-00440-006', 3, 4, 2, 4, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-22 15:27:29'),
('demo-00440-007', 'DEMO-00440-007', 3, 3, 3, 3, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-09 09:02:22'),
('demo-00440-008', 'DEMO-00440-008', 3, 4, 3, 3, 2, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-24 10:22:13'),
('demo-00440-009', 'DEMO-00440-009', 3, 3, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-18 13:20:11'),
('demo-00440-010', 'DEMO-00440-010', 3, 3, 3, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-28 13:54:40'),
('demo-00440-011', 'DEMO-00440-011', 4, 3, 4, 3, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-12 10:57:20'),
('demo-00440-012', 'DEMO-00440-012', 2, 2, 3, 3, 3, 'EN_LINEA', '{PLATAFORMA_FALLA}', false, NULL, 'SIN_COMENTARIO', '2026-10-02 12:29:32'),
('demo-00440-013', 'DEMO-00440-013', 4, 2, 2, 4, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-05 08:42:06'),
('demo-00440-014', 'DEMO-00440-014', 4, 3, 2, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-06-26 17:58:54')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00440'
ON CONFLICT DO NOTHING;

-- HMO-00443 · 23 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00443-001', 'DEMO-00443-001', 4, 4, 2, 3, 3, 'TELEFONICO', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-08-29 15:59:38'),
('demo-00443-002', 'DEMO-00443-002', 3, 3, 2, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-07-25 08:41:09'),
('demo-00443-003', 'DEMO-00443-003', 4, 4, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-10-12 10:59:40'),
('demo-00443-004', 'DEMO-00443-004', 5, 5, 2, 4, 5, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-18 10:49:54'),
('demo-00443-005', 'DEMO-00443-005', 4, 2, 3, 4, 4, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-10-28 17:47:35'),
('demo-00443-006', 'DEMO-00443-006', 4, 2, 3, 2, 4, 'EN_LINEA', '{SIN_RESPUESTA}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-11-13 13:06:48'),
('demo-00443-007', 'DEMO-00443-007', 5, 4, 4, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-04 09:05:28'),
('demo-00443-008', 'DEMO-00443-008', 4, 4, 3, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-09 08:47:26'),
('demo-00443-009', 'DEMO-00443-009', 5, 4, 3, 2, 5, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-07-15 15:30:24'),
('demo-00443-010', 'DEMO-00443-010', 4, 4, 3, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-29 12:25:51'),
('demo-00443-011', 'DEMO-00443-011', 3, 4, 4, 2, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-16 10:18:06'),
('demo-00443-012', 'DEMO-00443-012', 4, 4, 4, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-19 10:22:10'),
('demo-00443-013', 'DEMO-00443-013', 4, 4, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-13 08:10:44'),
('demo-00443-014', 'DEMO-00443-014', 5, 3, 4, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-02 13:49:50'),
('demo-00443-015', 'DEMO-00443-015', 3, 3, 2, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-10-21 10:11:59'),
('demo-00443-016', 'DEMO-00443-016', 4, 3, 3, 3, 3, 'TELEFONICO', '{NO_CONTESTARON,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-02 08:11:01'),
('demo-00443-017', 'DEMO-00443-017', 5, 4, 4, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', true, NULL, 'SIN_COMENTARIO', '2026-09-27 12:07:56'),
('demo-00443-018', 'DEMO-00443-018', 3, 3, 3, 3, 5, 'EN_LINEA', '{NINGUNO}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-06-22 12:04:26'),
('demo-00443-019', 'DEMO-00443-019', 4, 4, 2, 4, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-15 14:47:28'),
('demo-00443-020', 'DEMO-00443-020', 3, 4, 4, 3, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-11-19 09:53:40'),
('demo-00443-021', 'DEMO-00443-021', 3, 4, 3, 3, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-18 14:07:54'),
('demo-00443-022', 'DEMO-00443-022', 4, 3, 2, 4, 3, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-07 14:47:34'),
('demo-00443-023', 'DEMO-00443-023', 4, 3, 3, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-11-21 11:30:53')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00443'
ON CONFLICT DO NOTHING;

-- HMO-00444 · 17 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00444-001', 'DEMO-00444-001', 4, 4, 2, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-28 12:58:44'),
('demo-00444-002', 'DEMO-00444-002', 4, 3, 3, 2, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-29 10:23:01'),
('demo-00444-003', 'DEMO-00444-003', 2, 4, 2, 1, 2, 'EN_LINEA', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-09-10 17:29:22'),
('demo-00444-004', 'DEMO-00444-004', 4, 3, 3, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-05 13:16:21'),
('demo-00444-005', 'DEMO-00444-005', 4, 3, 4, 2, 3, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-12-11 10:15:09'),
('demo-00444-006', 'DEMO-00444-006', 3, 4, 2, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-20 13:36:00'),
('demo-00444-007', 'DEMO-00444-007', 3, 3, 3, 1, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-09-21 17:27:13'),
('demo-00444-008', 'DEMO-00444-008', 3, 3, 2, 3, 3, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-18 11:46:39'),
('demo-00444-009', 'DEMO-00444-009', 3, 2, 3, 3, 4, 'EN_LINEA', '{SIN_RESPUESTA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-25 09:25:39'),
('demo-00444-010', 'DEMO-00444-010', 2, 3, 3, 2, 2, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-30 08:54:07'),
('demo-00444-011', 'DEMO-00444-011', 2, 3, 3, 4, 2, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-19 13:11:48'),
('demo-00444-012', 'DEMO-00444-012', 4, 3, 4, 4, 2, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-02 17:51:58'),
('demo-00444-013', 'DEMO-00444-013', 4, 2, 3, 3, 2, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-19 11:03:32'),
('demo-00444-014', 'DEMO-00444-014', 3, 3, 4, 3, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-16 11:05:14'),
('demo-00444-015', 'DEMO-00444-015', 4, 4, 2, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-01 09:36:47'),
('demo-00444-016', 'DEMO-00444-016', 4, 2, 2, 3, 2, 'EN_LINEA', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-09-21 09:03:27'),
('demo-00444-017', 'DEMO-00444-017', 4, 3, 3, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-27 10:42:47')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00444'
ON CONFLICT DO NOTHING;

-- HMO-00446 · 3 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00446-001', 'DEMO-00446-001', 2, 3, 3, 1, 2, 'PRESENCIAL', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-08-17 08:41:18'),
('demo-00446-002', 'DEMO-00446-002', 2, 2, 3, 3, 2, 'EN_LINEA', '{PLATAFORMA_FALLA,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-11 12:09:59'),
('demo-00446-003', 'DEMO-00446-003', 3, 3, 4, 2, 2, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-08-03 14:22:34')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00446'
ON CONFLICT DO NOTHING;

-- HMO-00447 · 2 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00447-001', 'DEMO-00447-001', 3, 3, 2, 3, 2, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-10-24 14:02:09'),
('demo-00447-002', 'DEMO-00447-002', 4, 3, 3, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-10-11 15:38:26')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00447'
ON CONFLICT DO NOTHING;

-- HMO-00448 · 12 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00448-001', 'DEMO-00448-001', 4, 3, 3, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-12 15:35:51'),
('demo-00448-002', 'DEMO-00448-002', 4, 4, 2, 2, 3, 'TELEFONICO', '{SIN_RESPUESTA}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-07-06 12:24:32'),
('demo-00448-003', 'DEMO-00448-003', 3, 3, 2, 2, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-11 17:40:30'),
('demo-00448-004', 'DEMO-00448-004', 3, 3, 2, 3, 2, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-12 13:59:56'),
('demo-00448-005', 'DEMO-00448-005', 4, 3, 2, 1, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-10-09 17:54:51'),
('demo-00448-006', 'DEMO-00448-006', 3, 3, 2, 1, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-11 09:36:02'),
('demo-00448-007', 'DEMO-00448-007', 2, 3, 3, 3, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-08 11:26:14'),
('demo-00448-008', 'DEMO-00448-008', 4, 3, 3, 3, 3, 'EN_LINEA', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-24 10:58:21'),
('demo-00448-009', 'DEMO-00448-009', 3, 2, 2, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-09 09:36:56'),
('demo-00448-010', 'DEMO-00448-010', 4, 2, 1, 3, 2, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-26 15:38:50'),
('demo-00448-011', 'DEMO-00448-011', 4, 4, 1, 3, 4, 'EN_LINEA', '{NINGUNO}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-10-08 17:40:28'),
('demo-00448-012', 'DEMO-00448-012', 4, 2, 4, 2, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-11-01 10:52:22')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00448'
ON CONFLICT DO NOTHING;

-- HMO-00449 · 11 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00449-001', 'DEMO-00449-001', 3, 3, 2, 3, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-12 08:04:09'),
('demo-00449-002', 'DEMO-00449-002', 2, 3, 2, 3, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-06-28 15:21:53'),
('demo-00449-003', 'DEMO-00449-003', 4, 2, 3, 3, 2, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-26 11:57:30'),
('demo-00449-004', 'DEMO-00449-004', 3, 3, 2, 4, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-11-05 12:06:01'),
('demo-00449-005', 'DEMO-00449-005', 3, 4, 2, 2, 4, 'TELEFONICO', '{NO_CONTESTARON,SIN_RESPUESTA,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-02 13:24:33'),
('demo-00449-006', 'DEMO-00449-006', 3, 4, 4, 3, 4, 'TELEFONICO', '{SIN_RESPUESTA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-11-26 15:41:24'),
('demo-00449-007', 'DEMO-00449-007', 3, 3, 3, 3, 2, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-08-06 17:38:35'),
('demo-00449-008', 'DEMO-00449-008', 5, 3, 2, 2, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-27 14:01:03'),
('demo-00449-009', 'DEMO-00449-009', 3, 2, 2, 3, 3, 'PRESENCIAL', '{}', true, NULL, 'SIN_COMENTARIO', '2026-08-12 12:57:47'),
('demo-00449-010', 'DEMO-00449-010', 3, 3, 2, 3, 2, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-10-11 12:38:12'),
('demo-00449-011', 'DEMO-00449-011', 3, 2, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-07-23 15:20:46')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00449'
ON CONFLICT DO NOTHING;

-- HMO-00450 · 17 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00450-001', 'DEMO-00450-001', 3, 3, 4, 3, 2, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-09-11 16:55:44'),
('demo-00450-002', 'DEMO-00450-002', 3, 3, 4, 2, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-14 08:45:10'),
('demo-00450-003', 'DEMO-00450-003', 5, 4, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-13 11:21:17'),
('demo-00450-004', 'DEMO-00450-004', 5, 4, 2, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-02 10:47:05'),
('demo-00450-005', 'DEMO-00450-005', 4, 4, 2, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-16 09:04:04'),
('demo-00450-006', 'DEMO-00450-006', 3, 3, 3, 2, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-02 15:49:27'),
('demo-00450-007', 'DEMO-00450-007', 3, 4, 3, 3, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-11 13:07:27'),
('demo-00450-008', 'DEMO-00450-008', 3, 3, 2, 4, 3, 'EN_LINEA', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-07-10 16:14:54'),
('demo-00450-009', 'DEMO-00450-009', 3, 3, 3, 4, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-21 09:43:16'),
('demo-00450-010', 'DEMO-00450-010', 4, 3, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-01 13:00:39'),
('demo-00450-011', 'DEMO-00450-011', 4, 3, 3, 2, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-26 14:48:41'),
('demo-00450-012', 'DEMO-00450-012', 5, 4, 3, 2, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-23 15:18:21'),
('demo-00450-013', 'DEMO-00450-013', 4, 4, 3, 3, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', true, NULL, 'SIN_COMENTARIO', '2026-12-01 17:50:20'),
('demo-00450-014', 'DEMO-00450-014', 3, 3, 2, 3, 3, 'TELEFONICO', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-31 13:49:06'),
('demo-00450-015', 'DEMO-00450-015', 4, 3, 4, 3, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-28 10:35:34'),
('demo-00450-016', 'DEMO-00450-016', 4, 4, 3, 4, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-16 15:28:30'),
('demo-00450-017', 'DEMO-00450-017', 3, 3, 3, 4, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-10-09 08:12:30')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00450'
ON CONFLICT DO NOTHING;

-- HMO-00455 · 14 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00455-001', 'DEMO-00455-001', 3, 2, 2, 3, 3, 'PRESENCIAL', '{}', true, NULL, 'SIN_COMENTARIO', '2026-09-19 16:03:53'),
('demo-00455-002', 'DEMO-00455-002', 2, 2, 3, 1, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-08-18 08:27:43'),
('demo-00455-003', 'DEMO-00455-003', 3, 3, 4, 3, 2, 'EN_LINEA', '{DIFICIL_ENCONTRAR}', false, NULL, 'SIN_COMENTARIO', '2026-10-30 15:28:03'),
('demo-00455-004', 'DEMO-00455-004', 2, 2, 2, 2, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-10-30 16:47:21'),
('demo-00455-005', 'DEMO-00455-005', 3, 3, 4, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-20 16:17:30'),
('demo-00455-006', 'DEMO-00455-006', 3, 2, 3, 1, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-18 14:48:51'),
('demo-00455-007', 'DEMO-00455-007', 2, 2, 1, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-25 11:48:36'),
('demo-00455-008', 'DEMO-00455-008', 3, 3, 3, 3, 3, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-09 11:19:59'),
('demo-00455-009', 'DEMO-00455-009', 2, 1, 3, 3, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-18 16:49:35'),
('demo-00455-010', 'DEMO-00455-010', 3, 1, 3, 2, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-08-21 17:15:57'),
('demo-00455-011', 'DEMO-00455-011', 2, 3, 1, 1, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-28 16:34:39'),
('demo-00455-012', 'DEMO-00455-012', 4, 2, 2, 3, 2, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-27 14:16:16'),
('demo-00455-013', 'DEMO-00455-013', 3, 2, 3, 3, 3, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-10-10 15:59:37'),
('demo-00455-014', 'DEMO-00455-014', 4, 1, 2, 3, 2, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-27 11:47:40')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00455'
ON CONFLICT DO NOTHING;

-- HMO-00456 · 22 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00456-001', 'DEMO-00456-001', 2, 1, 3, 3, 2, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-30 11:29:35'),
('demo-00456-002', 'DEMO-00456-002', 3, 3, 1, 3, 3, 'EN_LINEA', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-15 08:40:42'),
('demo-00456-003', 'DEMO-00456-003', 3, 2, 3, 2, 4, 'EN_LINEA', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-08-22 17:35:38'),
('demo-00456-004', 'DEMO-00456-004', 2, 4, 2, 1, 4, 'TELEFONICO', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-17 17:30:45'),
('demo-00456-005', 'DEMO-00456-005', 4, 3, 3, 1, 2, 'TELEFONICO', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-10-21 17:08:03'),
('demo-00456-006', 'DEMO-00456-006', 2, 2, 2, 1, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-28 08:42:32'),
('demo-00456-007', 'DEMO-00456-007', 2, 2, 2, 3, 2, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-09-13 17:43:18'),
('demo-00456-008', 'DEMO-00456-008', 4, 4, 1, 3, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-08-30 09:38:23'),
('demo-00456-009', 'DEMO-00456-009', 3, 3, 2, 1, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', true, NULL, 'SIN_COMENTARIO', '2026-09-30 11:26:34'),
('demo-00456-010', 'DEMO-00456-010', 3, 2, 2, 3, 3, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-25 10:45:04'),
('demo-00456-011', 'DEMO-00456-011', 4, 2, 3, 2, 2, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-31 11:40:27'),
('demo-00456-012', 'DEMO-00456-012', 3, 3, 2, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-30 15:29:27'),
('demo-00456-013', 'DEMO-00456-013', 4, 3, 2, 1, 2, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-07-01 17:17:38'),
('demo-00456-014', 'DEMO-00456-014', 4, 3, 3, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-16 16:53:04'),
('demo-00456-015', 'DEMO-00456-015', 2, 3, 3, 2, 2, 'PRESENCIAL', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-10-31 15:08:04'),
('demo-00456-016', 'DEMO-00456-016', 2, 2, 3, 2, 2, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-29 17:22:12'),
('demo-00456-017', 'DEMO-00456-017', 2, 2, 2, 1, 3, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-06 15:41:25'),
('demo-00456-018', 'DEMO-00456-018', 3, 3, 1, 1, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-06-25 08:32:28'),
('demo-00456-019', 'DEMO-00456-019', 3, 2, 1, 2, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-12-07 09:36:52'),
('demo-00456-020', 'DEMO-00456-020', 3, 4, 1, 3, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-15 08:08:18'),
('demo-00456-021', 'DEMO-00456-021', 2, 3, 3, 1, 2, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-06 11:02:29'),
('demo-00456-022', 'DEMO-00456-022', 4, 2, 2, 1, 3, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-07-17 16:26:59')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00456'
ON CONFLICT DO NOTHING;

-- HMO-00458 · 16 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00458-001', 'DEMO-00458-001', 4, 3, 2, 2, 4, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-25 15:31:24'),
('demo-00458-002', 'DEMO-00458-002', 3, 2, 3, 4, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-16 08:27:34'),
('demo-00458-003', 'DEMO-00458-003', 4, 4, 3, 2, 3, 'EN_LINEA', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-07 14:17:48'),
('demo-00458-004', 'DEMO-00458-004', 4, 3, 4, 4, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-18 12:13:46'),
('demo-00458-005', 'DEMO-00458-005', 5, 3, 2, 4, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-11 09:50:09'),
('demo-00458-006', 'DEMO-00458-006', 3, 3, 2, 2, 4, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-29 11:26:10'),
('demo-00458-007', 'DEMO-00458-007', 4, 4, 2, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-26 12:58:13'),
('demo-00458-008', 'DEMO-00458-008', 4, 4, 3, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-12 17:26:02'),
('demo-00458-009', 'DEMO-00458-009', 3, 3, 4, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-10-24 08:13:27'),
('demo-00458-010', 'DEMO-00458-010', 3, 3, 3, 2, 5, 'PRESENCIAL', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-09-11 14:19:47'),
('demo-00458-011', 'DEMO-00458-011', 4, 3, 4, 3, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-07-09 15:07:47'),
('demo-00458-012', 'DEMO-00458-012', 4, 4, 2, 4, 5, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-25 13:34:23'),
('demo-00458-013', 'DEMO-00458-013', 4, 4, 2, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-20 10:10:42'),
('demo-00458-014', 'DEMO-00458-014', 4, 3, 2, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-03 08:23:12'),
('demo-00458-015', 'DEMO-00458-015', 3, 2, 4, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-07-21 15:21:37'),
('demo-00458-016', 'DEMO-00458-016', 4, 4, 2, 2, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-20 16:26:21')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00458'
ON CONFLICT DO NOTHING;

-- HMO-00460 · 11 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00460-001', 'DEMO-00460-001', 5, 3, 4, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-20 12:14:40'),
('demo-00460-002', 'DEMO-00460-002', 3, 4, 4, 3, 4, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-08-18 17:31:48'),
('demo-00460-003', 'DEMO-00460-003', 5, 2, 3, 2, 5, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-11-20 14:28:19'),
('demo-00460-004', 'DEMO-00460-004', 4, 3, 2, 3, 3, 'TELEFONICO', '{}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-10-16 10:43:39'),
('demo-00460-005', 'DEMO-00460-005', 3, 2, 2, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-11 10:25:41'),
('demo-00460-006', 'DEMO-00460-006', 4, 3, 2, 4, 3, 'EN_LINEA', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-10-16 13:43:50'),
('demo-00460-007', 'DEMO-00460-007', 3, 4, 4, 2, 5, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-06 13:15:38'),
('demo-00460-008', 'DEMO-00460-008', 5, 4, 3, 2, 5, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-29 09:45:10'),
('demo-00460-009', 'DEMO-00460-009', 3, 3, 4, 3, 4, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-11-14 13:45:48'),
('demo-00460-010', 'DEMO-00460-010', 4, 3, 2, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-10-17 13:57:12'),
('demo-00460-011', 'DEMO-00460-011', 4, 4, 4, 3, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-11-09 12:09:46')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00460'
ON CONFLICT DO NOTHING;

-- HMO-00464 · 17 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00464-001', 'DEMO-00464-001', 3, 5, 3, 3, 5, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-08 17:12:23'),
('demo-00464-002', 'DEMO-00464-002', 5, 3, 4, 4, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-10 15:26:57'),
('demo-00464-003', 'DEMO-00464-003', 5, 3, 5, 3, 5, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-10-01 15:00:31'),
('demo-00464-004', 'DEMO-00464-004', 5, 5, 4, 5, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-01 15:26:09'),
('demo-00464-005', 'DEMO-00464-005', 3, 4, 3, 5, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-05 15:55:04'),
('demo-00464-006', 'DEMO-00464-006', 5, 4, 5, 5, 5, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-09-27 08:57:03'),
('demo-00464-007', 'DEMO-00464-007', 4, 4, 3, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-31 10:21:58'),
('demo-00464-008', 'DEMO-00464-008', 4, 3, 4, 3, 5, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-19 15:37:13'),
('demo-00464-009', 'DEMO-00464-009', 3, 4, 4, 4, 3, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-24 10:25:17'),
('demo-00464-010', 'DEMO-00464-010', 4, 3, 4, 4, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-15 12:49:42'),
('demo-00464-011', 'DEMO-00464-011', 4, 3, 4, 3, 4, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-07-21 14:17:17'),
('demo-00464-012', 'DEMO-00464-012', 4, 4, 4, 5, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-11 16:17:38'),
('demo-00464-013', 'DEMO-00464-013', 3, 4, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-08-16 14:50:57'),
('demo-00464-014', 'DEMO-00464-014', 4, 3, 4, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-04 16:44:24'),
('demo-00464-015', 'DEMO-00464-015', 5, 4, 4, 5, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-08-17 17:37:54'),
('demo-00464-016', 'DEMO-00464-016', 4, 5, 4, 3, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-02 13:07:40'),
('demo-00464-017', 'DEMO-00464-017', 4, 4, 4, 4, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-10 15:03:44')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00464'
ON CONFLICT DO NOTHING;

-- HMO-00465 · 8 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00465-001', 'DEMO-00465-001', 4, 3, 3, 3, 4, 'TELEFONICO', '{}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-09-23 08:38:25'),
('demo-00465-002', 'DEMO-00465-002', 4, 4, 4, 3, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-14 16:02:07'),
('demo-00465-003', 'DEMO-00465-003', 3, 3, 5, 3, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-10 12:34:05'),
('demo-00465-004', 'DEMO-00465-004', 4, 3, 3, 4, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-03 10:01:20'),
('demo-00465-005', 'DEMO-00465-005', 5, 4, 4, 4, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-03 09:16:34'),
('demo-00465-006', 'DEMO-00465-006', 4, 3, 3, 3, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-06 12:33:59'),
('demo-00465-007', 'DEMO-00465-007', 4, 4, 5, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-09-13 13:37:50'),
('demo-00465-008', 'DEMO-00465-008', 3, 4, 3, 5, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-02 10:28:34')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00465'
ON CONFLICT DO NOTHING;

-- HMO-00466 · 6 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00466-001', 'DEMO-00466-001', 4, 3, 3, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-24 17:55:18'),
('demo-00466-002', 'DEMO-00466-002', 4, 5, 5, 4, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-10 10:44:58'),
('demo-00466-003', 'DEMO-00466-003', 4, 4, 4, 4, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-06 10:05:55'),
('demo-00466-004', 'DEMO-00466-004', 4, 5, 4, 5, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-09-08 09:10:19'),
('demo-00466-005', 'DEMO-00466-005', 5, 3, 4, 3, 5, 'PRESENCIAL', '{NINGUNO}', true, NULL, 'SIN_COMENTARIO', '2026-07-26 16:48:44'),
('demo-00466-006', 'DEMO-00466-006', 4, 3, 4, 4, 5, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-08-09 15:43:27')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00466'
ON CONFLICT DO NOTHING;

-- HMO-00468 · 18 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00468-001', 'DEMO-00468-001', 5, 4, 4, 3, 5, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-09-10 12:43:02'),
('demo-00468-002', 'DEMO-00468-002', 3, 4, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-22 17:41:01'),
('demo-00468-003', 'DEMO-00468-003', 3, 5, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-08 16:56:34'),
('demo-00468-004', 'DEMO-00468-004', 5, 4, 4, 5, 5, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-27 13:06:43'),
('demo-00468-005', 'DEMO-00468-005', 5, 4, 3, 3, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-24 12:52:11'),
('demo-00468-006', 'DEMO-00468-006', 5, 4, 4, 3, 5, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-27 08:11:06'),
('demo-00468-007', 'DEMO-00468-007', 5, 5, 3, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-06 16:59:53'),
('demo-00468-008', 'DEMO-00468-008', 5, 3, 3, 5, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-10-16 14:41:18'),
('demo-00468-009', 'DEMO-00468-009', 4, 3, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-14 11:04:32'),
('demo-00468-010', 'DEMO-00468-010', 4, 3, 5, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-15 12:39:16'),
('demo-00468-011', 'DEMO-00468-011', 4, 5, 3, 5, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-16 12:41:19'),
('demo-00468-012', 'DEMO-00468-012', 4, 3, 4, 3, 5, 'EN_LINEA', '{NINGUNO}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-07-30 15:36:36'),
('demo-00468-013', 'DEMO-00468-013', 4, 3, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-26 08:38:19'),
('demo-00468-014', 'DEMO-00468-014', 5, 3, 4, 4, 4, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-06-28 10:23:48'),
('demo-00468-015', 'DEMO-00468-015', 5, 5, 4, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-29 08:40:26'),
('demo-00468-016', 'DEMO-00468-016', 5, 4, 3, 3, 5, 'TELEFONICO', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-11-05 09:11:37'),
('demo-00468-017', 'DEMO-00468-017', 3, 3, 5, 3, 5, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-06 08:21:52'),
('demo-00468-018', 'DEMO-00468-018', 5, 4, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-27 08:50:19')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00468'
ON CONFLICT DO NOTHING;

-- HMO-00469 · 19 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00469-001', 'DEMO-00469-001', 4, 5, 3, 3, 3, 'TELEFONICO', '{NO_CONTESTARON,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-08-21 12:58:46'),
('demo-00469-002', 'DEMO-00469-002', 5, 3, 3, 4, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-01 09:46:58'),
('demo-00469-003', 'DEMO-00469-003', 4, 4, 4, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-10 13:17:24'),
('demo-00469-004', 'DEMO-00469-004', 5, 5, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-22 09:44:36'),
('demo-00469-005', 'DEMO-00469-005', 4, 3, 4, 4, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-26 11:58:35'),
('demo-00469-006', 'DEMO-00469-006', 5, 5, 4, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-06 17:38:17'),
('demo-00469-007', 'DEMO-00469-007', 4, 3, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-13 14:28:09'),
('demo-00469-008', 'DEMO-00469-008', 5, 5, 5, 3, 3, 'TELEFONICO', '{NO_CONTESTARON,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-12-01 10:58:36'),
('demo-00469-009', 'DEMO-00469-009', 4, 4, 5, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-27 11:38:17'),
('demo-00469-010', 'DEMO-00469-010', 5, 3, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-09-14 12:03:48'),
('demo-00469-011', 'DEMO-00469-011', 5, 4, 4, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-30 11:35:17'),
('demo-00469-012', 'DEMO-00469-012', 5, 4, 5, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-11 17:25:31'),
('demo-00469-013', 'DEMO-00469-013', 5, 5, 4, 4, 5, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-09 09:55:05'),
('demo-00469-014', 'DEMO-00469-014', 5, 4, 4, 3, 5, 'PRESENCIAL', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-10-10 15:37:01'),
('demo-00469-015', 'DEMO-00469-015', 4, 5, 3, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-25 14:21:27'),
('demo-00469-016', 'DEMO-00469-016', 4, 3, 3, 5, 3, 'TELEFONICO', '{}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-12-12 13:10:33'),
('demo-00469-017', 'DEMO-00469-017', 4, 5, 4, 3, 5, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-12-09 10:06:45'),
('demo-00469-018', 'DEMO-00469-018', 5, 4, 4, 4, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-29 16:57:52'),
('demo-00469-019', 'DEMO-00469-019', 4, 4, 4, 3, 5, 'TELEFONICO', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-28 11:54:43')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00469'
ON CONFLICT DO NOTHING;

-- HMO-00470 · 24 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00470-001', 'DEMO-00470-001', 5, 4, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-16 13:48:50'),
('demo-00470-002', 'DEMO-00470-002', 5, 5, 3, 5, 5, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-10-03 14:45:40'),
('demo-00470-003', 'DEMO-00470-003', 4, 4, 4, 4, 5, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-18 17:33:24'),
('demo-00470-004', 'DEMO-00470-004', 3, 5, 4, 5, 3, 'TELEFONICO', '{}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-10-16 17:39:51'),
('demo-00470-005', 'DEMO-00470-005', 5, 4, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-25 08:44:02'),
('demo-00470-006', 'DEMO-00470-006', 4, 4, 4, 4, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-09 08:49:37'),
('demo-00470-007', 'DEMO-00470-007', 5, 4, 3, 4, 4, 'EN_LINEA', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-11-10 09:21:11'),
('demo-00470-008', 'DEMO-00470-008', 5, 5, 4, 3, 5, 'TELEFONICO', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-07-04 09:27:51'),
('demo-00470-009', 'DEMO-00470-009', 5, 4, 3, 4, 5, 'EN_LINEA', '{DIFICIL_ENCONTRAR,TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-28 13:24:09'),
('demo-00470-010', 'DEMO-00470-010', 4, 4, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-08-08 12:55:54'),
('demo-00470-011', 'DEMO-00470-011', 3, 4, 4, 4, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-21 13:49:12'),
('demo-00470-012', 'DEMO-00470-012', 5, 3, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-19 17:52:01'),
('demo-00470-013', 'DEMO-00470-013', 5, 3, 5, 5, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-07-13 09:57:55'),
('demo-00470-014', 'DEMO-00470-014', 5, 4, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-10-03 17:32:09'),
('demo-00470-015', 'DEMO-00470-015', 5, 3, 3, 3, 4, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-21 17:13:08'),
('demo-00470-016', 'DEMO-00470-016', 4, 4, 4, 5, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-08 15:54:45'),
('demo-00470-017', 'DEMO-00470-017', 5, 4, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-10-01 12:40:41'),
('demo-00470-018', 'DEMO-00470-018', 5, 5, 3, 3, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-09 10:46:01'),
('demo-00470-019', 'DEMO-00470-019', 5, 4, 3, 4, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-12 10:26:41'),
('demo-00470-020', 'DEMO-00470-020', 5, 4, 3, 3, 4, 'EN_LINEA', '{NINGUNO}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-08-06 09:04:09'),
('demo-00470-021', 'DEMO-00470-021', 5, 5, 4, 4, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-06-23 12:36:32'),
('demo-00470-022', 'DEMO-00470-022', 5, 3, 5, 3, 5, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-28 08:30:33'),
('demo-00470-023', 'DEMO-00470-023', 4, 3, 3, 5, 5, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-29 09:39:32'),
('demo-00470-024', 'DEMO-00470-024', 5, 3, 4, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,COSTOS_EXCESIVOS}', true, NULL, 'SIN_COMENTARIO', '2026-10-24 13:54:23')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00470'
ON CONFLICT DO NOTHING;

-- HMO-00471 · 22 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00471-001', 'DEMO-00471-001', 4, 3, 4, 3, 5, 'PRESENCIAL', '{}', true, NULL, 'SIN_COMENTARIO', '2026-07-06 13:49:19'),
('demo-00471-002', 'DEMO-00471-002', 3, 5, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-28 16:54:32'),
('demo-00471-003', 'DEMO-00471-003', 5, 3, 5, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-01 10:06:09'),
('demo-00471-004', 'DEMO-00471-004', 3, 4, 4, 3, 4, 'TELEFONICO', '{NINGUNO}', true, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-09-01 17:31:41'),
('demo-00471-005', 'DEMO-00471-005', 3, 3, 3, 3, 5, 'EN_LINEA', '{PLATAFORMA_FALLA,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-05 10:04:06'),
('demo-00471-006', 'DEMO-00471-006', 3, 4, 3, 3, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-16 09:09:55'),
('demo-00471-007', 'DEMO-00471-007', 5, 4, 4, 2, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-26 14:20:18'),
('demo-00471-008', 'DEMO-00471-008', 4, 4, 3, 3, 3, 'TELEFONICO', '{NO_CONTESTARON,HORARIO_RESTRINGIDO}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-08-31 09:47:41'),
('demo-00471-009', 'DEMO-00471-009', 4, 5, 3, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-13 11:47:27'),
('demo-00471-010', 'DEMO-00471-010', 5, 4, 4, 3, 4, 'TELEFONICO', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-11-12 09:06:17'),
('demo-00471-011', 'DEMO-00471-011', 4, 4, 3, 3, 3, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-10-19 08:54:29'),
('demo-00471-012', 'DEMO-00471-012', 5, 4, 4, 4, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-18 10:06:36'),
('demo-00471-013', 'DEMO-00471-013', 5, 4, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-07 14:13:01'),
('demo-00471-014', 'DEMO-00471-014', 5, 3, 3, 3, 3, 'TELEFONICO', '{SIN_RESPUESTA,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-27 11:34:00'),
('demo-00471-015', 'DEMO-00471-015', 5, 5, 3, 5, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-26 14:34:53'),
('demo-00471-016', 'DEMO-00471-016', 5, 4, 4, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-19 10:11:59'),
('demo-00471-017', 'DEMO-00471-017', 5, 3, 4, 3, 5, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-04 11:08:13'),
('demo-00471-018', 'DEMO-00471-018', 3, 4, 3, 4, 5, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-11-24 08:31:37'),
('demo-00471-019', 'DEMO-00471-019', 5, 3, 4, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-10-12 14:00:17'),
('demo-00471-020', 'DEMO-00471-020', 5, 3, 3, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-28 17:54:04'),
('demo-00471-021', 'DEMO-00471-021', 4, 4, 4, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-08-02 17:16:33'),
('demo-00471-022', 'DEMO-00471-022', 3, 4, 3, 3, 3, 'TELEFONICO', '{}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-10-26 15:47:21')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00471'
ON CONFLICT DO NOTHING;

-- HMO-00474 · 9 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00474-001', 'DEMO-00474-001', 5, 4, 2, 2, 3, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-08-11 09:04:55'),
('demo-00474-002', 'DEMO-00474-002', 3, 4, 3, 3, 3, 'EN_LINEA', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-08-22 13:43:49'),
('demo-00474-003', 'DEMO-00474-003', 4, 4, 3, 3, 3, 'EN_LINEA', '{PLATAFORMA_FALLA}', false, NULL, 'SIN_COMENTARIO', '2026-10-13 14:43:43'),
('demo-00474-004', 'DEMO-00474-004', 3, 4, 3, 3, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-07-18 13:56:39'),
('demo-00474-005', 'DEMO-00474-005', 5, 4, 3, 3, 4, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-07-27 15:57:31'),
('demo-00474-006', 'DEMO-00474-006', 3, 3, 3, 4, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-11-05 17:25:28'),
('demo-00474-007', 'DEMO-00474-007', 4, 3, 3, 4, 4, 'EN_LINEA', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-06-23 12:48:56'),
('demo-00474-008', 'DEMO-00474-008', 4, 4, 4, 4, 3, 'TELEFONICO', '{NO_CONTESTARON,SIN_RESPUESTA,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-02 14:41:22'),
('demo-00474-009', 'DEMO-00474-009', 5, 3, 2, 2, 4, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-09-01 08:25:06')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00474'
ON CONFLICT DO NOTHING;

-- HMO-00475 · 4 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00475-001', 'DEMO-00475-001', 5, 5, 4, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-11-26 12:50:50'),
('demo-00475-002', 'DEMO-00475-002', 4, 4, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-05 11:37:44'),
('demo-00475-003', 'DEMO-00475-003', 4, 5, 3, 4, 4, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-31 13:21:11'),
('demo-00475-004', 'DEMO-00475-004', 5, 4, 4, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-21 09:10:11')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00475'
ON CONFLICT DO NOTHING;

-- HMO-00476 · 6 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00476-001', 'DEMO-00476-001', 4, 3, 3, 4, 3, 'EN_LINEA', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-12-13 11:36:29'),
('demo-00476-002', 'DEMO-00476-002', 5, 2, 4, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-20 12:05:12'),
('demo-00476-003', 'DEMO-00476-003', 3, 5, 4, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-09-02 14:07:44'),
('demo-00476-004', 'DEMO-00476-004', 5, 5, 3, 4, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-18 08:51:03'),
('demo-00476-005', 'DEMO-00476-005', 3, 3, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-08 16:56:11'),
('demo-00476-006', 'DEMO-00476-006', 4, 3, 4, 3, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,SIN_RESPUESTA}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-10-21 16:26:44')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00476'
ON CONFLICT DO NOTHING;

-- HMO-00477 · 19 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00477-001', 'DEMO-00477-001', 5, 4, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', true, NULL, 'SIN_COMENTARIO', '2026-09-06 09:16:48'),
('demo-00477-002', 'DEMO-00477-002', 5, 4, 5, 2, 5, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-06 08:13:09'),
('demo-00477-003', 'DEMO-00477-003', 5, 3, 3, 4, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-02 13:02:43'),
('demo-00477-004', 'DEMO-00477-004', 4, 5, 3, 4, 5, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-02 12:25:00'),
('demo-00477-005', 'DEMO-00477-005', 4, 4, 3, 3, 4, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-08-23 15:07:27'),
('demo-00477-006', 'DEMO-00477-006', 4, 5, 4, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-23 17:45:47'),
('demo-00477-007', 'DEMO-00477-007', 5, 3, 4, 5, 4, 'EN_LINEA', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-09-11 14:47:06'),
('demo-00477-008', 'DEMO-00477-008', 4, 4, 4, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-15 12:52:21'),
('demo-00477-009', 'DEMO-00477-009', 3, 5, 3, 4, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-02 08:01:48'),
('demo-00477-010', 'DEMO-00477-010', 4, 3, 4, 3, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-06-30 12:13:17'),
('demo-00477-011', 'DEMO-00477-011', 3, 3, 4, 4, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-31 15:48:38'),
('demo-00477-012', 'DEMO-00477-012', 5, 3, 4, 4, 5, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-12 17:42:52'),
('demo-00477-013', 'DEMO-00477-013', 5, 5, 3, 3, 5, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-22 11:19:31'),
('demo-00477-014', 'DEMO-00477-014', 4, 3, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-17 13:04:42'),
('demo-00477-015', 'DEMO-00477-015', 5, 4, 4, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-08-13 09:00:24'),
('demo-00477-016', 'DEMO-00477-016', 5, 4, 4, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-29 10:37:51'),
('demo-00477-017', 'DEMO-00477-017', 5, 5, 5, 5, 4, 'EN_LINEA', '{NINGUNO}', true, NULL, 'SIN_COMENTARIO', '2026-09-09 11:22:32'),
('demo-00477-018', 'DEMO-00477-018', 5, 3, 5, 3, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-12 11:49:17'),
('demo-00477-019', 'DEMO-00477-019', 5, 4, 4, 5, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-21 09:41:00')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00477'
ON CONFLICT DO NOTHING;

-- HMO-00478 · 2 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00478-001', 'DEMO-00478-001', 4, 3, 3, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-11-15 15:22:10'),
('demo-00478-002', 'DEMO-00478-002', 4, 4, 3, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-07-31 15:09:27')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00478'
ON CONFLICT DO NOTHING;

-- HMO-00479 · 21 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00479-001', 'DEMO-00479-001', 3, 3, 4, 4, 3, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-07-19 14:56:56'),
('demo-00479-002', 'DEMO-00479-002', 4, 3, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-06 14:55:19'),
('demo-00479-003', 'DEMO-00479-003', 4, 3, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-09-26 09:26:28'),
('demo-00479-004', 'DEMO-00479-004', 3, 3, 3, 4, 5, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-10-10 10:57:35'),
('demo-00479-005', 'DEMO-00479-005', 4, 2, 2, 4, 4, 'EN_LINEA', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-09-11 09:30:01'),
('demo-00479-006', 'DEMO-00479-006', 4, 4, 4, 2, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-10-02 10:34:48'),
('demo-00479-007', 'DEMO-00479-007', 4, 4, 4, 3, 3, 'TELEFONICO', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-21 17:49:11'),
('demo-00479-008', 'DEMO-00479-008', 5, 4, 2, 3, 4, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-08-06 15:35:58'),
('demo-00479-009', 'DEMO-00479-009', 5, 4, 4, 3, 3, 'EN_LINEA', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-27 16:33:26'),
('demo-00479-010', 'DEMO-00479-010', 4, 3, 4, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-06-23 15:27:56'),
('demo-00479-011', 'DEMO-00479-011', 3, 4, 4, 2, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-04 08:17:23'),
('demo-00479-012', 'DEMO-00479-012', 5, 4, 3, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-25 16:24:13'),
('demo-00479-013', 'DEMO-00479-013', 3, 4, 3, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-08 11:31:26'),
('demo-00479-014', 'DEMO-00479-014', 5, 3, 4, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-28 15:06:41'),
('demo-00479-015', 'DEMO-00479-015', 5, 4, 4, 3, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-04 17:28:51'),
('demo-00479-016', 'DEMO-00479-016', 3, 3, 3, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-08 12:04:30'),
('demo-00479-017', 'DEMO-00479-017', 3, 4, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-25 17:43:12'),
('demo-00479-018', 'DEMO-00479-018', 4, 3, 2, 4, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-18 08:19:39'),
('demo-00479-019', 'DEMO-00479-019', 4, 3, 4, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-01 15:17:41'),
('demo-00479-020', 'DEMO-00479-020', 5, 2, 3, 3, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-20 17:26:34'),
('demo-00479-021', 'DEMO-00479-021', 3, 3, 3, 4, 5, 'EN_LINEA', '{PLATAFORMA_FALLA,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-09-02 12:15:07')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00479'
ON CONFLICT DO NOTHING;

-- HMO-00481 · 18 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00481-001', 'DEMO-00481-001', 3, 3, 3, 2, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-11-08 09:36:40'),
('demo-00481-002', 'DEMO-00481-002', 2, 2, 3, 2, 3, 'EN_LINEA', '{PLATAFORMA_FALLA}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-12-08 10:30:22'),
('demo-00481-003', 'DEMO-00481-003', 4, 4, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-27 16:29:00'),
('demo-00481-004', 'DEMO-00481-004', 4, 4, 4, 2, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-28 08:42:57'),
('demo-00481-005', 'DEMO-00481-005', 4, 3, 4, 3, 4, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-09 12:55:38'),
('demo-00481-006', 'DEMO-00481-006', 3, 3, 3, 3, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-09-03 16:20:53'),
('demo-00481-007', 'DEMO-00481-007', 4, 4, 3, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-13 09:19:32'),
('demo-00481-008', 'DEMO-00481-008', 4, 3, 3, 3, 3, 'TELEFONICO', '{NO_CONTESTARON,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-11-25 13:07:51'),
('demo-00481-009', 'DEMO-00481-009', 5, 4, 3, 4, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-15 15:42:22'),
('demo-00481-010', 'DEMO-00481-010', 3, 2, 4, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-17 16:28:25'),
('demo-00481-011', 'DEMO-00481-011', 4, 4, 4, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-09-10 14:44:22'),
('demo-00481-012', 'DEMO-00481-012', 4, 4, 2, 3, 4, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-11 17:26:57'),
('demo-00481-013', 'DEMO-00481-013', 3, 3, 2, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-26 10:10:12'),
('demo-00481-014', 'DEMO-00481-014', 5, 4, 3, 2, 4, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-10-12 09:29:49'),
('demo-00481-015', 'DEMO-00481-015', 3, 4, 3, 4, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-27 08:17:32'),
('demo-00481-016', 'DEMO-00481-016', 3, 3, 3, 4, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-10 08:35:44'),
('demo-00481-017', 'DEMO-00481-017', 5, 3, 2, 2, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-05 15:20:58'),
('demo-00481-018', 'DEMO-00481-018', 3, 4, 2, 4, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-23 11:25:05')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00481'
ON CONFLICT DO NOTHING;

-- HMO-00482 · 17 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00482-001', 'DEMO-00482-001', 4, 3, 3, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-24 08:44:17'),
('demo-00482-002', 'DEMO-00482-002', 3, 2, 2, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-07-02 11:20:27'),
('demo-00482-003', 'DEMO-00482-003', 4, 3, 2, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-01 08:15:18'),
('demo-00482-004', 'DEMO-00482-004', 4, 2, 2, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-14 09:20:39'),
('demo-00482-005', 'DEMO-00482-005', 5, 2, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-29 17:57:23'),
('demo-00482-006', 'DEMO-00482-006', 3, 3, 4, 3, 2, 'TELEFONICO', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-06 17:40:16'),
('demo-00482-007', 'DEMO-00482-007', 3, 4, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-08-17 17:00:08'),
('demo-00482-008', 'DEMO-00482-008', 3, 2, 3, 4, 3, 'EN_LINEA', '{NINGUNO}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-07-03 10:40:36'),
('demo-00482-009', 'DEMO-00482-009', 3, 4, 2, 2, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-07 08:28:40'),
('demo-00482-010', 'DEMO-00482-010', 4, 3, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-27 09:03:11'),
('demo-00482-011', 'DEMO-00482-011', 3, 2, 3, 4, 2, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-25 17:26:54'),
('demo-00482-012', 'DEMO-00482-012', 5, 3, 3, 2, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-08 12:09:54'),
('demo-00482-013', 'DEMO-00482-013', 4, 2, 2, 2, 4, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-10-19 11:26:49'),
('demo-00482-014', 'DEMO-00482-014', 4, 3, 2, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-15 13:22:43'),
('demo-00482-015', 'DEMO-00482-015', 3, 3, 2, 2, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,COSTOS_EXCESIVOS}', true, NULL, 'SIN_COMENTARIO', '2026-07-01 17:37:35'),
('demo-00482-016', 'DEMO-00482-016', 3, 3, 3, 3, 2, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-25 12:28:22'),
('demo-00482-017', 'DEMO-00482-017', 3, 2, 3, 4, 3, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-07 12:19:02')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00482'
ON CONFLICT DO NOTHING;

-- HMO-00483 · 16 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00483-001', 'DEMO-00483-001', 5, 3, 3, 3, 5, 'PRESENCIAL', '{NINGUNO}', true, NULL, 'SIN_COMENTARIO', '2026-07-11 10:34:03'),
('demo-00483-002', 'DEMO-00483-002', 4, 3, 3, 4, 3, 'EN_LINEA', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-12-08 16:07:08'),
('demo-00483-003', 'DEMO-00483-003', 3, 3, 4, 3, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-03 10:16:14'),
('demo-00483-004', 'DEMO-00483-004', 4, 5, 3, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-02 10:41:38'),
('demo-00483-005', 'DEMO-00483-005', 5, 5, 3, 4, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-03 14:03:22'),
('demo-00483-006', 'DEMO-00483-006', 4, 3, 3, 4, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-05 10:34:44'),
('demo-00483-007', 'DEMO-00483-007', 5, 3, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-23 15:34:00'),
('demo-00483-008', 'DEMO-00483-008', 3, 3, 4, 2, 3, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-17 17:02:49'),
('demo-00483-009', 'DEMO-00483-009', 3, 4, 2, 4, 5, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-07-28 09:01:26'),
('demo-00483-010', 'DEMO-00483-010', 4, 3, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-07-27 10:52:27'),
('demo-00483-011', 'DEMO-00483-011', 4, 5, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-24 13:38:08'),
('demo-00483-012', 'DEMO-00483-012', 4, 4, 3, 2, 4, 'TELEFONICO', '{NO_CONTESTARON,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-11-19 14:29:32'),
('demo-00483-013', 'DEMO-00483-013', 4, 3, 4, 4, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-05 15:18:26'),
('demo-00483-014', 'DEMO-00483-014', 4, 3, 3, 3, 5, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-07-17 17:38:04'),
('demo-00483-015', 'DEMO-00483-015', 5, 3, 3, 3, 4, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-14 15:04:34'),
('demo-00483-016', 'DEMO-00483-016', 3, 4, 2, 4, 5, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-08 15:51:36')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00483'
ON CONFLICT DO NOTHING;

-- HMO-00484 · 21 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00484-001', 'DEMO-00484-001', 5, 4, 2, 4, 4, 'EN_LINEA', '{SIN_RESPUESTA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-30 16:38:17'),
('demo-00484-002', 'DEMO-00484-002', 4, 3, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-07 12:18:49'),
('demo-00484-003', 'DEMO-00484-003', 5, 2, 4, 4, 4, 'EN_LINEA', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-10-08 13:18:37'),
('demo-00484-004', 'DEMO-00484-004', 4, 3, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-03 17:59:59'),
('demo-00484-005', 'DEMO-00484-005', 4, 3, 3, 3, 4, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-17 12:32:51'),
('demo-00484-006', 'DEMO-00484-006', 5, 5, 3, 3, 3, 'EN_LINEA', '{}', true, NULL, 'SIN_COMENTARIO', '2026-07-16 09:05:10'),
('demo-00484-007', 'DEMO-00484-007', 3, 5, 3, 2, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-27 17:44:59'),
('demo-00484-008', 'DEMO-00484-008', 5, 3, 4, 3, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-04 13:32:11'),
('demo-00484-009', 'DEMO-00484-009', 3, 4, 3, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-29 17:31:00'),
('demo-00484-010', 'DEMO-00484-010', 4, 4, 3, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-19 14:27:21'),
('demo-00484-011', 'DEMO-00484-011', 4, 3, 3, 2, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-26 12:23:33'),
('demo-00484-012', 'DEMO-00484-012', 4, 3, 3, 3, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-04 08:18:10'),
('demo-00484-013', 'DEMO-00484-013', 4, 4, 3, 4, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-07-01 12:21:00'),
('demo-00484-014', 'DEMO-00484-014', 4, 4, 3, 4, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR,SIN_RESPUESTA,REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-09-01 11:18:29'),
('demo-00484-015', 'DEMO-00484-015', 4, 4, 4, 3, 5, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-20 14:59:47'),
('demo-00484-016', 'DEMO-00484-016', 5, 4, 4, 3, 5, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-11-20 09:50:30'),
('demo-00484-017', 'DEMO-00484-017', 5, 3, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-10 17:17:17'),
('demo-00484-018', 'DEMO-00484-018', 4, 3, 4, 4, 4, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-21 17:35:00'),
('demo-00484-019', 'DEMO-00484-019', 4, 4, 5, 4, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-26 15:08:14'),
('demo-00484-020', 'DEMO-00484-020', 4, 4, 3, 3, 5, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-05 09:04:06'),
('demo-00484-021', 'DEMO-00484-021', 5, 5, 3, 2, 4, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-23 15:45:07')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00484'
ON CONFLICT DO NOTHING;

-- HMO-00485 · 13 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00485-001', 'DEMO-00485-001', 4, 2, 4, 3, 4, 'EN_LINEA', '{REQUISITOS_EXCESIVOS}', true, NULL, 'SIN_COMENTARIO', '2026-07-08 11:53:11'),
('demo-00485-002', 'DEMO-00485-002', 3, 3, 4, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-10-29 12:52:34'),
('demo-00485-003', 'DEMO-00485-003', 3, 4, 3, 4, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-02 17:06:51'),
('demo-00485-004', 'DEMO-00485-004', 4, 4, 3, 4, 2, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-08 15:33:14'),
('demo-00485-005', 'DEMO-00485-005', 3, 3, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-09-16 11:16:05'),
('demo-00485-006', 'DEMO-00485-006', 3, 4, 4, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-09-12 17:33:15'),
('demo-00485-007', 'DEMO-00485-007', 3, 2, 3, 2, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-15 12:51:57'),
('demo-00485-008', 'DEMO-00485-008', 4, 3, 3, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-05 10:06:02'),
('demo-00485-009', 'DEMO-00485-009', 3, 3, 2, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-10 09:14:30'),
('demo-00485-010', 'DEMO-00485-010', 4, 2, 3, 3, 4, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-25 14:29:07'),
('demo-00485-011', 'DEMO-00485-011', 3, 2, 3, 4, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-26 13:01:59'),
('demo-00485-012', 'DEMO-00485-012', 4, 3, 4, 2, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-11-29 12:32:33'),
('demo-00485-013', 'DEMO-00485-013', 4, 3, 3, 4, 2, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-11-05 10:29:41')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00485'
ON CONFLICT DO NOTHING;

-- HMO-00486 · 19 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00486-001', 'DEMO-00486-001', 2, 4, 3, 3, 3, 'TELEFONICO', '{SIN_RESPUESTA,HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-25 08:41:22'),
('demo-00486-002', 'DEMO-00486-002', 4, 2, 4, 2, 3, 'EN_LINEA', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-07-28 13:52:52'),
('demo-00486-003', 'DEMO-00486-003', 4, 3, 2, 1, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-23 17:22:47'),
('demo-00486-004', 'DEMO-00486-004', 4, 3, 3, 1, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-05 15:13:24'),
('demo-00486-005', 'DEMO-00486-005', 2, 3, 3, 4, 3, 'EN_LINEA', '{SIN_RESPUESTA}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-08-13 14:32:11'),
('demo-00486-006', 'DEMO-00486-006', 3, 4, 2, 1, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-29 13:30:08'),
('demo-00486-007', 'DEMO-00486-007', 4, 2, 3, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-09-03 15:58:52'),
('demo-00486-008', 'DEMO-00486-008', 2, 3, 3, 2, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-07 09:10:01'),
('demo-00486-009', 'DEMO-00486-009', 4, 2, 2, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-28 17:51:33'),
('demo-00486-010', 'DEMO-00486-010', 4, 4, 2, 3, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-07-01 17:26:08'),
('demo-00486-011', 'DEMO-00486-011', 4, 4, 3, 4, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-10-23 10:08:39'),
('demo-00486-012', 'DEMO-00486-012', 3, 2, 3, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-18 08:31:15'),
('demo-00486-013', 'DEMO-00486-013', 4, 3, 1, 3, 4, 'TELEFONICO', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-10-31 14:06:37'),
('demo-00486-014', 'DEMO-00486-014', 4, 4, 3, 1, 2, 'EN_LINEA', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-23 08:17:21'),
('demo-00486-015', 'DEMO-00486-015', 4, 3, 2, 2, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-14 11:01:02'),
('demo-00486-016', 'DEMO-00486-016', 4, 4, 3, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-25 17:19:14'),
('demo-00486-017', 'DEMO-00486-017', 4, 2, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-08-05 17:59:07'),
('demo-00486-018', 'DEMO-00486-018', 4, 4, 4, 1, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-17 11:48:43'),
('demo-00486-019', 'DEMO-00486-019', 3, 2, 3, 2, 2, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-22 11:51:14')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00486'
ON CONFLICT DO NOTHING;

-- HMO-00487 · 19 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00487-001', 'DEMO-00487-001', 3, 3, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-22 17:03:31'),
('demo-00487-002', 'DEMO-00487-002', 4, 3, 2, 3, 5, 'EN_LINEA', '{PLATAFORMA_FALLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-20 13:03:13'),
('demo-00487-003', 'DEMO-00487-003', 4, 4, 3, 2, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-12 11:40:18'),
('demo-00487-004', 'DEMO-00487-004', 3, 3, 2, 3, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,SIN_RESPUESTA}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-18 15:33:59'),
('demo-00487-005', 'DEMO-00487-005', 4, 4, 3, 3, 4, 'TELEFONICO', '{NO_CONTESTARON,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-06 12:22:00'),
('demo-00487-006', 'DEMO-00487-006', 4, 3, 2, 2, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-09-02 15:18:54'),
('demo-00487-007', 'DEMO-00487-007', 3, 2, 4, 3, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-10 08:55:09'),
('demo-00487-008', 'DEMO-00487-008', 4, 4, 3, 4, 3, 'TELEFONICO', '{SIN_RESPUESTA,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-12-01 15:49:10'),
('demo-00487-009', 'DEMO-00487-009', 4, 3, 4, 2, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-21 14:17:28'),
('demo-00487-010', 'DEMO-00487-010', 4, 2, 3, 3, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-22 15:44:56'),
('demo-00487-011', 'DEMO-00487-011', 4, 3, 4, 3, 5, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-08-08 16:57:48'),
('demo-00487-012', 'DEMO-00487-012', 3, 3, 3, 3, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-12 16:59:02'),
('demo-00487-013', 'DEMO-00487-013', 4, 2, 4, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-11 16:48:05'),
('demo-00487-014', 'DEMO-00487-014', 4, 4, 4, 2, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-30 10:44:20'),
('demo-00487-015', 'DEMO-00487-015', 4, 2, 4, 3, 5, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-02 08:29:25'),
('demo-00487-016', 'DEMO-00487-016', 4, 4, 2, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-02 08:03:35'),
('demo-00487-017', 'DEMO-00487-017', 5, 4, 3, 3, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-19 11:15:57'),
('demo-00487-018', 'DEMO-00487-018', 4, 4, 3, 4, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-10 12:18:51'),
('demo-00487-019', 'DEMO-00487-019', 4, 2, 3, 3, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-01 11:41:11')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00487'
ON CONFLICT DO NOTHING;

-- HMO-00489 · 16 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00489-001', 'DEMO-00489-001', 5, 3, 4, 2, 3, 'TELEFONICO', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-08-21 14:21:41'),
('demo-00489-002', 'DEMO-00489-002', 5, 3, 3, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-10 11:46:04'),
('demo-00489-003', 'DEMO-00489-003', 5, 4, 4, 3, 3, 'TELEFONICO', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-10-19 17:35:53'),
('demo-00489-004', 'DEMO-00489-004', 4, 2, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-06-22 10:45:59'),
('demo-00489-005', 'DEMO-00489-005', 4, 3, 2, 4, 2, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-14 17:08:34'),
('demo-00489-006', 'DEMO-00489-006', 3, 3, 3, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-21 14:21:10'),
('demo-00489-007', 'DEMO-00489-007', 5, 3, 2, 2, 3, 'EN_LINEA', '{}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-07-01 13:24:20'),
('demo-00489-008', 'DEMO-00489-008', 4, 2, 2, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-04 13:51:47'),
('demo-00489-009', 'DEMO-00489-009', 4, 4, 4, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-05 13:10:43'),
('demo-00489-010', 'DEMO-00489-010', 4, 3, 2, 3, 3, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-26 08:19:44'),
('demo-00489-011', 'DEMO-00489-011', 5, 3, 4, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-02 08:39:27'),
('demo-00489-012', 'DEMO-00489-012', 4, 4, 2, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-20 15:09:43'),
('demo-00489-013', 'DEMO-00489-013', 4, 3, 4, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-21 11:41:10'),
('demo-00489-014', 'DEMO-00489-014', 4, 3, 2, 4, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-26 14:41:54'),
('demo-00489-015', 'DEMO-00489-015', 3, 3, 3, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-13 17:12:54'),
('demo-00489-016', 'DEMO-00489-016', 3, 3, 3, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-09 17:47:56')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00489'
ON CONFLICT DO NOTHING;

-- HMO-00490 · 20 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00490-001', 'DEMO-00490-001', 3, 3, 4, 4, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-15 15:24:43'),
('demo-00490-002', 'DEMO-00490-002', 5, 2, 4, 4, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-31 15:16:49'),
('demo-00490-003', 'DEMO-00490-003', 4, 3, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-09 15:39:31'),
('demo-00490-004', 'DEMO-00490-004', 3, 3, 4, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-06-26 15:56:58'),
('demo-00490-005', 'DEMO-00490-005', 5, 4, 4, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-25 10:12:43'),
('demo-00490-006', 'DEMO-00490-006', 4, 4, 4, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-07 16:33:58'),
('demo-00490-007', 'DEMO-00490-007', 3, 4, 4, 4, 4, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-09-17 09:24:26'),
('demo-00490-008', 'DEMO-00490-008', 3, 4, 3, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-10 10:04:04'),
('demo-00490-009', 'DEMO-00490-009', 5, 4, 3, 4, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-23 09:29:58'),
('demo-00490-010', 'DEMO-00490-010', 5, 3, 4, 3, 5, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-25 09:20:22'),
('demo-00490-011', 'DEMO-00490-011', 3, 3, 4, 3, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-11-16 08:33:07'),
('demo-00490-012', 'DEMO-00490-012', 5, 5, 3, 3, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-08-22 15:09:44'),
('demo-00490-013', 'DEMO-00490-013', 4, 2, 2, 3, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-01 17:39:25'),
('demo-00490-014', 'DEMO-00490-014', 4, 3, 4, 4, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-24 09:42:04'),
('demo-00490-015', 'DEMO-00490-015', 3, 3, 3, 4, 4, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-17 09:56:37'),
('demo-00490-016', 'DEMO-00490-016', 3, 4, 2, 4, 5, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-03 17:49:25'),
('demo-00490-017', 'DEMO-00490-017', 3, 4, 3, 4, 3, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-08-27 16:44:54'),
('demo-00490-018', 'DEMO-00490-018', 3, 3, 3, 4, 4, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-08-21 08:55:20'),
('demo-00490-019', 'DEMO-00490-019', 3, 4, 4, 4, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-17 09:59:00'),
('demo-00490-020', 'DEMO-00490-020', 4, 4, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-04 08:07:20')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00490'
ON CONFLICT DO NOTHING;

-- HMO-00491 · 21 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00491-001', 'DEMO-00491-001', 3, 4, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-19 16:17:09'),
('demo-00491-002', 'DEMO-00491-002', 4, 5, 3, 3, 5, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-13 13:29:24'),
('demo-00491-003', 'DEMO-00491-003', 4, 3, 3, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-21 08:09:29'),
('demo-00491-004', 'DEMO-00491-004', 4, 3, 3, 4, 5, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-06 08:49:19'),
('demo-00491-005', 'DEMO-00491-005', 5, 4, 4, 3, 5, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-08-21 15:48:15'),
('demo-00491-006', 'DEMO-00491-006', 3, 2, 3, 2, 4, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-11-21 16:23:17'),
('demo-00491-007', 'DEMO-00491-007', 4, 5, 4, 3, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-16 12:40:30'),
('demo-00491-008', 'DEMO-00491-008', 4, 4, 4, 3, 3, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-03 14:53:21'),
('demo-00491-009', 'DEMO-00491-009', 5, 4, 3, 2, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-29 14:15:17'),
('demo-00491-010', 'DEMO-00491-010', 4, 4, 3, 2, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-26 09:57:51'),
('demo-00491-011', 'DEMO-00491-011', 5, 4, 2, 3, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-02 13:00:19'),
('demo-00491-012', 'DEMO-00491-012', 3, 4, 3, 3, 4, 'EN_LINEA', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-31 17:48:51'),
('demo-00491-013', 'DEMO-00491-013', 5, 3, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-09 11:24:42'),
('demo-00491-014', 'DEMO-00491-014', 3, 4, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-22 12:34:39'),
('demo-00491-015', 'DEMO-00491-015', 5, 3, 4, 4, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-11 08:42:32'),
('demo-00491-016', 'DEMO-00491-016', 3, 4, 3, 4, 4, 'EN_LINEA', '{NINGUNO}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-11-06 12:44:39'),
('demo-00491-017', 'DEMO-00491-017', 3, 4, 4, 3, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-18 09:28:29'),
('demo-00491-018', 'DEMO-00491-018', 3, 4, 3, 4, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-03 10:00:39'),
('demo-00491-019', 'DEMO-00491-019', 3, 4, 3, 3, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-12 12:35:11'),
('demo-00491-020', 'DEMO-00491-020', 5, 4, 4, 2, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-06-23 16:52:16'),
('demo-00491-021', 'DEMO-00491-021', 5, 3, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-08-11 11:37:46')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00491'
ON CONFLICT DO NOTHING;

-- HMO-00492 · 25 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00492-001', 'DEMO-00492-001', 5, 3, 2, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-04 16:58:21'),
('demo-00492-002', 'DEMO-00492-002', 3, 5, 5, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-16 14:22:41'),
('demo-00492-003', 'DEMO-00492-003', 4, 3, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-07-01 14:12:23'),
('demo-00492-004', 'DEMO-00492-004', 4, 4, 4, 3, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-19 16:41:06'),
('demo-00492-005', 'DEMO-00492-005', 4, 3, 3, 4, 4, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-12 09:32:07'),
('demo-00492-006', 'DEMO-00492-006', 4, 4, 5, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-04 09:28:31'),
('demo-00492-007', 'DEMO-00492-007', 3, 4, 2, 2, 5, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-05 11:57:36'),
('demo-00492-008', 'DEMO-00492-008', 3, 4, 5, 4, 4, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-08-20 15:16:54'),
('demo-00492-009', 'DEMO-00492-009', 5, 3, 4, 4, 3, 'TELEFONICO', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-08-14 14:09:40'),
('demo-00492-010', 'DEMO-00492-010', 5, 4, 4, 3, 3, 'TELEFONICO', '{SIN_RESPUESTA}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-11-12 17:13:11'),
('demo-00492-011', 'DEMO-00492-011', 3, 4, 4, 3, 5, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-27 11:48:06'),
('demo-00492-012', 'DEMO-00492-012', 4, 5, 4, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-04 09:31:04'),
('demo-00492-013', 'DEMO-00492-013', 5, 4, 5, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-09 11:13:20'),
('demo-00492-014', 'DEMO-00492-014', 5, 4, 3, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-26 12:24:53'),
('demo-00492-015', 'DEMO-00492-015', 4, 4, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-07 11:32:10'),
('demo-00492-016', 'DEMO-00492-016', 5, 4, 3, 2, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-05 10:26:39'),
('demo-00492-017', 'DEMO-00492-017', 4, 4, 3, 3, 4, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-10-07 15:17:58'),
('demo-00492-018', 'DEMO-00492-018', 4, 3, 4, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-03 12:15:55'),
('demo-00492-019', 'DEMO-00492-019', 4, 5, 5, 3, 4, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-28 15:30:25'),
('demo-00492-020', 'DEMO-00492-020', 4, 3, 3, 3, 4, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-13 12:46:15'),
('demo-00492-021', 'DEMO-00492-021', 4, 3, 3, 3, 5, 'EN_LINEA', '{DIFICIL_ENCONTRAR}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-11 09:51:29'),
('demo-00492-022', 'DEMO-00492-022', 3, 4, 4, 4, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-07 09:07:24'),
('demo-00492-023', 'DEMO-00492-023', 5, 3, 3, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-10-30 11:35:29'),
('demo-00492-024', 'DEMO-00492-024', 3, 4, 3, 3, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-12 14:40:08'),
('demo-00492-025', 'DEMO-00492-025', 4, 3, 5, 3, 5, 'EN_LINEA', '{DIFICIL_ENCONTRAR}', false, NULL, 'SIN_COMENTARIO', '2026-11-14 14:25:56')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00492'
ON CONFLICT DO NOTHING;

-- HMO-00493 · 3 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00493-001', 'DEMO-00493-001', 3, 4, 2, 3, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-09-16 11:38:24'),
('demo-00493-002', 'DEMO-00493-002', 4, 3, 3, 4, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-25 09:25:20'),
('demo-00493-003', 'DEMO-00493-003', 3, 2, 4, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-13 11:27:55')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00493'
ON CONFLICT DO NOTHING;

-- HMO-00494 · 2 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00494-001', 'DEMO-00494-001', 4, 4, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-07-12 10:01:05'),
('demo-00494-002', 'DEMO-00494-002', 4, 4, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-04 09:14:04')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00494'
ON CONFLICT DO NOTHING;

-- HMO-00495 · 7 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00495-001', 'DEMO-00495-001', 4, 3, 3, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-11-17 14:32:41'),
('demo-00495-002', 'DEMO-00495-002', 4, 4, 3, 3, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-10 09:51:51'),
('demo-00495-003', 'DEMO-00495-003', 3, 5, 4, 2, 4, 'TELEFONICO', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-11-26 09:54:21'),
('demo-00495-004', 'DEMO-00495-004', 3, 4, 4, 3, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-11-19 14:31:38'),
('demo-00495-005', 'DEMO-00495-005', 3, 3, 3, 4, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-17 08:01:23'),
('demo-00495-006', 'DEMO-00495-006', 3, 4, 2, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-12-03 16:27:01'),
('demo-00495-007', 'DEMO-00495-007', 5, 3, 4, 4, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-25 17:22:01')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00495'
ON CONFLICT DO NOTHING;

-- HMO-00496 · 21 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00496-001', 'DEMO-00496-001', 5, 3, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-09 16:19:33'),
('demo-00496-002', 'DEMO-00496-002', 4, 4, 4, 3, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-06 15:55:59'),
('demo-00496-003', 'DEMO-00496-003', 4, 4, 4, 4, 5, 'TELEFONICO', '{NO_CONTESTARON}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-06-20 15:36:23'),
('demo-00496-004', 'DEMO-00496-004', 3, 3, 4, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-25 11:10:58'),
('demo-00496-005', 'DEMO-00496-005', 3, 3, 3, 4, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-23 16:50:12'),
('demo-00496-006', 'DEMO-00496-006', 5, 4, 3, 4, 3, 'TELEFONICO', '{NO_CONTESTARON,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-18 08:58:56'),
('demo-00496-007', 'DEMO-00496-007', 3, 4, 4, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-31 09:21:17'),
('demo-00496-008', 'DEMO-00496-008', 5, 3, 3, 2, 3, 'EN_LINEA', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-02 17:52:03'),
('demo-00496-009', 'DEMO-00496-009', 3, 4, 4, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-14 17:16:49'),
('demo-00496-010', 'DEMO-00496-010', 3, 3, 2, 4, 3, 'EN_LINEA', '{}', true, NULL, 'SIN_COMENTARIO', '2026-09-14 11:36:05'),
('demo-00496-011', 'DEMO-00496-011', 4, 3, 3, 2, 4, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-29 12:45:41'),
('demo-00496-012', 'DEMO-00496-012', 3, 3, 3, 4, 2, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-30 12:40:32'),
('demo-00496-013', 'DEMO-00496-013', 4, 3, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-07-03 10:42:01'),
('demo-00496-014', 'DEMO-00496-014', 5, 3, 4, 2, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-19 14:51:16'),
('demo-00496-015', 'DEMO-00496-015', 4, 3, 4, 2, 3, 'EN_LINEA', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-07-15 16:50:57'),
('demo-00496-016', 'DEMO-00496-016', 4, 2, 4, 4, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-30 09:35:31'),
('demo-00496-017', 'DEMO-00496-017', 5, 4, 3, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-11-05 14:01:48'),
('demo-00496-018', 'DEMO-00496-018', 4, 4, 4, 3, 4, 'TELEFONICO', '{NO_CONTESTARON,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-07-24 14:55:40'),
('demo-00496-019', 'DEMO-00496-019', 4, 4, 3, 4, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-03 16:06:56'),
('demo-00496-020', 'DEMO-00496-020', 3, 4, 3, 2, 5, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-07 08:12:36'),
('demo-00496-021', 'DEMO-00496-021', 4, 4, 3, 2, 4, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-18 11:09:22')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00496'
ON CONFLICT DO NOTHING;

-- HMO-00497 · 8 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00497-001', 'DEMO-00497-001', 4, 4, 4, 4, 5, 'TELEFONICO', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-06 12:04:19'),
('demo-00497-002', 'DEMO-00497-002', 3, 4, 2, 4, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-03 17:32:36'),
('demo-00497-003', 'DEMO-00497-003', 5, 2, 3, 3, 3, 'EN_LINEA', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-11-29 15:26:50'),
('demo-00497-004', 'DEMO-00497-004', 5, 3, 4, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-15 16:09:03'),
('demo-00497-005', 'DEMO-00497-005', 3, 4, 3, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-06-22 13:26:38'),
('demo-00497-006', 'DEMO-00497-006', 3, 4, 3, 2, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-10-11 13:03:08'),
('demo-00497-007', 'DEMO-00497-007', 4, 4, 4, 2, 4, 'EN_LINEA', '{SIN_RESPUESTA,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-15 09:18:41'),
('demo-00497-008', 'DEMO-00497-008', 5, 3, 4, 3, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-12-14 17:20:19')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00497'
ON CONFLICT DO NOTHING;

-- HMO-00498 · 12 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00498-001', 'DEMO-00498-001', 3, 4, 2, 3, 2, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-14 14:27:09'),
('demo-00498-002', 'DEMO-00498-002', 4, 3, 3, 2, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-24 09:02:12'),
('demo-00498-003', 'DEMO-00498-003', 3, 3, 3, 4, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-10-17 15:20:25'),
('demo-00498-004', 'DEMO-00498-004', 3, 2, 4, 3, 2, 'PRESENCIAL', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-09-19 16:06:30'),
('demo-00498-005', 'DEMO-00498-005', 5, 3, 3, 4, 2, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-11-11 12:17:22'),
('demo-00498-006', 'DEMO-00498-006', 3, 2, 3, 2, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-06 09:19:42'),
('demo-00498-007', 'DEMO-00498-007', 5, 2, 3, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-14 12:54:16'),
('demo-00498-008', 'DEMO-00498-008', 4, 3, 2, 3, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-26 09:12:03'),
('demo-00498-009', 'DEMO-00498-009', 4, 3, 3, 3, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-11 10:10:22'),
('demo-00498-010', 'DEMO-00498-010', 3, 2, 3, 3, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-05 09:35:38'),
('demo-00498-011', 'DEMO-00498-011', 3, 4, 4, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-24 08:11:06'),
('demo-00498-012', 'DEMO-00498-012', 4, 4, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-11-23 08:39:48')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00498'
ON CONFLICT DO NOTHING;

-- HMO-00502 · 7 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00502-001', 'DEMO-00502-001', 5, 3, 3, 4, 5, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-17 11:16:06'),
('demo-00502-002', 'DEMO-00502-002', 5, 5, 4, 4, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-22 09:45:35'),
('demo-00502-003', 'DEMO-00502-003', 5, 5, 4, 4, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,TUVO_QUE_IR_EN_PERSONA}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-09-10 14:39:54'),
('demo-00502-004', 'DEMO-00502-004', 4, 3, 3, 3, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-28 10:06:13'),
('demo-00502-005', 'DEMO-00502-005', 4, 3, 3, 5, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-08 15:34:32'),
('demo-00502-006', 'DEMO-00502-006', 4, 5, 4, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-12-02 11:06:56'),
('demo-00502-007', 'DEMO-00502-007', 3, 3, 3, 4, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR,SIN_RESPUESTA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-17 12:22:21')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00502'
ON CONFLICT DO NOTHING;

-- HMO-00503 · 14 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00503-001', 'DEMO-00503-001', 5, 4, 3, 3, 4, 'EN_LINEA', '{COSTOS_EXCESIVOS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-11-25 09:11:50'),
('demo-00503-002', 'DEMO-00503-002', 4, 2, 2, 2, 3, 'TELEFONICO', '{NO_CONTESTARON,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-10-25 14:41:03'),
('demo-00503-003', 'DEMO-00503-003', 4, 4, 3, 4, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-22 10:29:03'),
('demo-00503-004', 'DEMO-00503-004', 4, 4, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-08-08 15:06:38'),
('demo-00503-005', 'DEMO-00503-005', 4, 3, 2, 2, 4, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-24 16:51:38'),
('demo-00503-006', 'DEMO-00503-006', 3, 4, 4, 4, 4, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-10-19 10:30:05'),
('demo-00503-007', 'DEMO-00503-007', 3, 4, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-03 10:03:09'),
('demo-00503-008', 'DEMO-00503-008', 4, 4, 3, 4, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-13 17:20:01'),
('demo-00503-009', 'DEMO-00503-009', 3, 2, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-08-20 10:49:24'),
('demo-00503-010', 'DEMO-00503-010', 3, 4, 3, 4, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-13 14:34:09'),
('demo-00503-011', 'DEMO-00503-011', 5, 4, 4, 4, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-07 14:48:03'),
('demo-00503-012', 'DEMO-00503-012', 5, 3, 2, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-05 08:31:44'),
('demo-00503-013', 'DEMO-00503-013', 3, 3, 3, 4, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-04 15:33:08'),
('demo-00503-014', 'DEMO-00503-014', 5, 4, 2, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-08-12 15:23:11')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00503'
ON CONFLICT DO NOTHING;

-- HMO-00504 · 18 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00504-001', 'DEMO-00504-001', 4, 5, 4, 5, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-04 14:23:54'),
('demo-00504-002', 'DEMO-00504-002', 5, 3, 4, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-25 15:59:09'),
('demo-00504-003', 'DEMO-00504-003', 5, 4, 5, 4, 5, 'TELEFONICO', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-07-27 15:26:26'),
('demo-00504-004', 'DEMO-00504-004', 4, 5, 4, 3, 3, 'TELEFONICO', '{HORARIO_RESTRINGIDO}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-11-23 12:42:24'),
('demo-00504-005', 'DEMO-00504-005', 4, 3, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-12 13:19:12'),
('demo-00504-006', 'DEMO-00504-006', 4, 5, 3, 4, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-08-24 14:24:50'),
('demo-00504-007', 'DEMO-00504-007', 4, 4, 4, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-21 17:54:24'),
('demo-00504-008', 'DEMO-00504-008', 4, 4, 3, 2, 5, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-25 14:08:40'),
('demo-00504-009', 'DEMO-00504-009', 4, 3, 3, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-15 14:00:07'),
('demo-00504-010', 'DEMO-00504-010', 5, 3, 4, 3, 4, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-06-30 11:09:17'),
('demo-00504-011', 'DEMO-00504-011', 3, 5, 4, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-08 10:19:17'),
('demo-00504-012', 'DEMO-00504-012', 5, 3, 4, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-07 09:43:28'),
('demo-00504-013', 'DEMO-00504-013', 4, 3, 4, 3, 5, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-08-19 12:52:30'),
('demo-00504-014', 'DEMO-00504-014', 4, 4, 4, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-01 15:51:18'),
('demo-00504-015', 'DEMO-00504-015', 3, 5, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-11 17:14:29'),
('demo-00504-016', 'DEMO-00504-016', 5, 4, 4, 4, 5, 'TELEFONICO', '{NO_CONTESTARON,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-07-19 14:13:23'),
('demo-00504-017', 'DEMO-00504-017', 5, 4, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-04 10:43:25'),
('demo-00504-018', 'DEMO-00504-018', 5, 4, 5, 3, 5, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-23 14:01:25')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00504'
ON CONFLICT DO NOTHING;

-- HMO-00505 · 2 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00505-001', 'DEMO-00505-001', 3, 5, 4, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-22 11:30:23'),
('demo-00505-002', 'DEMO-00505-002', 5, 5, 4, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-09-03 12:30:48')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00505'
ON CONFLICT DO NOTHING;

-- HMO-00506 · 3 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00506-001', 'DEMO-00506-001', 4, 4, 3, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-06-24 10:10:05'),
('demo-00506-002', 'DEMO-00506-002', 5, 3, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-30 11:53:33'),
('demo-00506-003', 'DEMO-00506-003', 3, 3, 3, 4, 3, 'TELEFONICO', '{NO_CONTESTARON,HORARIO_RESTRINGIDO}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-08-05 08:49:07')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00506'
ON CONFLICT DO NOTHING;

-- HMO-00507 · 2 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00507-001', 'DEMO-00507-001', 5, 3, 2, 4, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-09 12:29:04'),
('demo-00507-002', 'DEMO-00507-002', 4, 2, 3, 2, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-30 08:49:50')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00507'
ON CONFLICT DO NOTHING;

-- HMO-00508 · 18 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00508-001', 'DEMO-00508-001', 3, 4, 2, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-07-25 14:33:31'),
('demo-00508-002', 'DEMO-00508-002', 3, 5, 3, 3, 5, 'EN_LINEA', '{COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-12-04 15:07:00'),
('demo-00508-003', 'DEMO-00508-003', 4, 4, 4, 2, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-19 10:45:31'),
('demo-00508-004', 'DEMO-00508-004', 3, 3, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-07 15:16:20'),
('demo-00508-005', 'DEMO-00508-005', 3, 4, 3, 4, 5, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-26 08:33:19'),
('demo-00508-006', 'DEMO-00508-006', 4, 2, 2, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-27 14:25:20'),
('demo-00508-007', 'DEMO-00508-007', 3, 5, 4, 4, 5, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-15 11:44:54'),
('demo-00508-008', 'DEMO-00508-008', 5, 4, 3, 3, 4, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-07-24 12:03:10'),
('demo-00508-009', 'DEMO-00508-009', 4, 2, 3, 2, 4, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-19 14:47:07'),
('demo-00508-010', 'DEMO-00508-010', 4, 4, 3, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-10-21 08:30:49'),
('demo-00508-011', 'DEMO-00508-011', 4, 4, 2, 4, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-13 10:36:19'),
('demo-00508-012', 'DEMO-00508-012', 4, 3, 3, 4, 4, 'TELEFONICO', '{}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-10-27 09:32:27'),
('demo-00508-013', 'DEMO-00508-013', 5, 2, 3, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-09 17:48:07'),
('demo-00508-014', 'DEMO-00508-014', 4, 4, 3, 4, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-07-29 13:57:28'),
('demo-00508-015', 'DEMO-00508-015', 3, 4, 2, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-12-07 14:08:51'),
('demo-00508-016', 'DEMO-00508-016', 5, 3, 3, 4, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-07-23 12:45:03'),
('demo-00508-017', 'DEMO-00508-017', 5, 4, 4, 4, 4, 'TELEFONICO', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-12-13 09:51:29'),
('demo-00508-018', 'DEMO-00508-018', 5, 4, 3, 3, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-08-06 14:04:23')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00508'
ON CONFLICT DO NOTHING;

-- HMO-00509 · 19 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00509-001', 'DEMO-00509-001', 5, 3, 2, 3, 3, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-12-04 08:18:09'),
('demo-00509-002', 'DEMO-00509-002', 3, 4, 4, 4, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-29 16:39:09'),
('demo-00509-003', 'DEMO-00509-003', 3, 5, 4, 4, 5, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-15 15:17:51'),
('demo-00509-004', 'DEMO-00509-004', 4, 3, 3, 4, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-10-04 17:21:15'),
('demo-00509-005', 'DEMO-00509-005', 5, 5, 3, 2, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-07 08:40:06'),
('demo-00509-006', 'DEMO-00509-006', 4, 3, 3, 2, 3, 'TELEFONICO', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-07 15:26:01'),
('demo-00509-007', 'DEMO-00509-007', 5, 3, 2, 4, 3, 'EN_LINEA', '{NINGUNO}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-08-04 16:17:27'),
('demo-00509-008', 'DEMO-00509-008', 3, 4, 3, 2, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-04 08:09:34'),
('demo-00509-009', 'DEMO-00509-009', 4, 3, 4, 3, 4, 'TELEFONICO', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-11-11 11:27:30'),
('demo-00509-010', 'DEMO-00509-010', 5, 3, 3, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-07 12:14:37'),
('demo-00509-011', 'DEMO-00509-011', 3, 2, 3, 3, 5, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-10-06 10:54:16'),
('demo-00509-012', 'DEMO-00509-012', 4, 4, 4, 2, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-12 17:12:24'),
('demo-00509-013', 'DEMO-00509-013', 4, 3, 2, 4, 5, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-22 11:19:06'),
('demo-00509-014', 'DEMO-00509-014', 5, 4, 4, 3, 4, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-17 12:34:07'),
('demo-00509-015', 'DEMO-00509-015', 4, 3, 3, 2, 5, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-07-20 14:16:57'),
('demo-00509-016', 'DEMO-00509-016', 4, 2, 4, 2, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-08 16:41:53'),
('demo-00509-017', 'DEMO-00509-017', 5, 4, 2, 3, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-30 14:00:50'),
('demo-00509-018', 'DEMO-00509-018', 5, 5, 4, 3, 5, 'EN_LINEA', '{PLATAFORMA_FALLA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-04 11:22:44'),
('demo-00509-019', 'DEMO-00509-019', 4, 3, 4, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-18 15:24:24')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00509'
ON CONFLICT DO NOTHING;

-- HMO-00510 · 26 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00510-001', 'DEMO-00510-001', 5, 3, 3, 3, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-29 12:48:02'),
('demo-00510-002', 'DEMO-00510-002', 5, 4, 5, 4, 5, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-09-28 12:10:57'),
('demo-00510-003', 'DEMO-00510-003', 3, 3, 3, 2, 5, 'TELEFONICO', '{NO_CONTESTARON}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-08-09 17:57:22'),
('demo-00510-004', 'DEMO-00510-004', 3, 4, 4, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-08-24 11:03:23'),
('demo-00510-005', 'DEMO-00510-005', 5, 5, 5, 3, 5, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-29 15:26:56'),
('demo-00510-006', 'DEMO-00510-006', 3, 4, 4, 2, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-12-04 17:33:12'),
('demo-00510-007', 'DEMO-00510-007', 5, 3, 3, 4, 5, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-10-19 11:54:44'),
('demo-00510-008', 'DEMO-00510-008', 5, 3, 4, 4, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-09-05 10:59:27'),
('demo-00510-009', 'DEMO-00510-009', 4, 3, 5, 5, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-09 11:07:55'),
('demo-00510-010', 'DEMO-00510-010', 5, 3, 5, 5, 5, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-23 15:38:53'),
('demo-00510-011', 'DEMO-00510-011', 4, 4, 4, 3, 5, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-04 11:08:28'),
('demo-00510-012', 'DEMO-00510-012', 4, 3, 5, 4, 4, 'EN_LINEA', '{}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-12-09 09:51:42'),
('demo-00510-013', 'DEMO-00510-013', 5, 4, 4, 5, 4, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-17 12:35:30'),
('demo-00510-014', 'DEMO-00510-014', 4, 4, 3, 4, 5, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-01 10:11:27'),
('demo-00510-015', 'DEMO-00510-015', 3, 4, 3, 3, 5, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-09 16:03:17'),
('demo-00510-016', 'DEMO-00510-016', 3, 4, 3, 4, 5, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-25 12:39:41'),
('demo-00510-017', 'DEMO-00510-017', 5, 4, 3, 4, 5, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-13 08:57:48'),
('demo-00510-018', 'DEMO-00510-018', 5, 4, 4, 2, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-08-25 13:57:34'),
('demo-00510-019', 'DEMO-00510-019', 5, 4, 4, 3, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-21 10:35:17'),
('demo-00510-020', 'DEMO-00510-020', 3, 3, 5, 4, 4, 'TELEFONICO', '{NO_CONTESTARON,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-06-27 14:21:50'),
('demo-00510-021', 'DEMO-00510-021', 5, 4, 5, 4, 3, 'TELEFONICO', '{HORARIO_RESTRINGIDO}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-08-12 17:47:40'),
('demo-00510-022', 'DEMO-00510-022', 5, 3, 5, 4, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-26 09:53:38'),
('demo-00510-023', 'DEMO-00510-023', 3, 4, 4, 3, 5, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-16 15:13:47'),
('demo-00510-024', 'DEMO-00510-024', 5, 5, 3, 5, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-14 14:35:34'),
('demo-00510-025', 'DEMO-00510-025', 3, 4, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-11-26 12:55:17'),
('demo-00510-026', 'DEMO-00510-026', 4, 3, 5, 3, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-23 17:36:31')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00510'
ON CONFLICT DO NOTHING;

-- HMO-00511 · 3 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00511-001', 'DEMO-00511-001', 5, 3, 3, 3, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-27 16:31:22'),
('demo-00511-002', 'DEMO-00511-002', 4, 3, 4, 4, 3, 'TELEFONICO', '{NINGUNO}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-11-08 13:31:54'),
('demo-00511-003', 'DEMO-00511-003', 5, 5, 3, 4, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-19 14:13:45')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00511'
ON CONFLICT DO NOTHING;

-- HMO-00512 · 18 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00512-001', 'DEMO-00512-001', 5, 5, 5, 2, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-15 14:29:27'),
('demo-00512-002', 'DEMO-00512-002', 5, 4, 5, 4, 5, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-07 10:38:20'),
('demo-00512-003', 'DEMO-00512-003', 5, 5, 5, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-26 17:06:03'),
('demo-00512-004', 'DEMO-00512-004', 4, 3, 3, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-23 16:57:41'),
('demo-00512-005', 'DEMO-00512-005', 4, 3, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-16 13:24:59'),
('demo-00512-006', 'DEMO-00512-006', 3, 4, 3, 4, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-12 14:22:01'),
('demo-00512-007', 'DEMO-00512-007', 4, 3, 5, 2, 3, 'PRESENCIAL', '{NINGUNO}', true, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-07-08 13:18:40'),
('demo-00512-008', 'DEMO-00512-008', 5, 5, 3, 5, 5, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-22 12:18:49'),
('demo-00512-009', 'DEMO-00512-009', 4, 3, 4, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-27 15:50:58'),
('demo-00512-010', 'DEMO-00512-010', 4, 4, 3, 4, 4, 'EN_LINEA', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-06-19 08:34:42'),
('demo-00512-011', 'DEMO-00512-011', 5, 5, 4, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-17 11:32:25'),
('demo-00512-012', 'DEMO-00512-012', 4, 4, 4, 2, 4, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-14 14:32:53'),
('demo-00512-013', 'DEMO-00512-013', 5, 4, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-09 11:52:55'),
('demo-00512-014', 'DEMO-00512-014', 3, 4, 3, 3, 4, 'TELEFONICO', '{NINGUNO}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-11-06 13:53:40'),
('demo-00512-015', 'DEMO-00512-015', 5, 3, 4, 4, 5, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-03 15:59:25'),
('demo-00512-016', 'DEMO-00512-016', 5, 4, 3, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-09-09 16:01:35'),
('demo-00512-017', 'DEMO-00512-017', 5, 4, 3, 3, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-08-16 11:15:17'),
('demo-00512-018', 'DEMO-00512-018', 5, 3, 3, 2, 5, 'TELEFONICO', '{NINGUNO}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-12-13 14:05:39')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00512'
ON CONFLICT DO NOTHING;

-- HMO-00513 · 13 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00513-001', 'DEMO-00513-001', 4, 3, 2, 4, 5, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-07-27 15:14:51'),
('demo-00513-002', 'DEMO-00513-002', 4, 3, 4, 4, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-10 17:05:39'),
('demo-00513-003', 'DEMO-00513-003', 4, 3, 2, 4, 5, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', true, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-11-28 12:58:56'),
('demo-00513-004', 'DEMO-00513-004', 4, 4, 2, 4, 4, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-07-28 14:29:05'),
('demo-00513-005', 'DEMO-00513-005', 4, 5, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-10-25 09:46:47'),
('demo-00513-006', 'DEMO-00513-006', 4, 3, 3, 2, 5, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-07-23 10:42:20'),
('demo-00513-007', 'DEMO-00513-007', 3, 3, 3, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-16 08:49:44'),
('demo-00513-008', 'DEMO-00513-008', 3, 3, 3, 3, 4, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-10-30 10:22:53'),
('demo-00513-009', 'DEMO-00513-009', 5, 3, 3, 3, 3, 'TELEFONICO', '{NINGUNO}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-07-08 17:57:49'),
('demo-00513-010', 'DEMO-00513-010', 4, 3, 4, 3, 5, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-28 08:07:00'),
('demo-00513-011', 'DEMO-00513-011', 4, 3, 3, 2, 3, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-22 14:49:25'),
('demo-00513-012', 'DEMO-00513-012', 5, 5, 4, 3, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', true, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-10-01 08:34:09'),
('demo-00513-013', 'DEMO-00513-013', 4, 5, 4, 4, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-27 17:43:34')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00513'
ON CONFLICT DO NOTHING;

-- HMO-00514 · 3 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00514-001', 'DEMO-00514-001', 4, 3, 2, 2, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-11-23 17:40:50'),
('demo-00514-002', 'DEMO-00514-002', 4, 3, 3, 3, 5, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', true, NULL, 'SIN_COMENTARIO', '2026-07-10 10:26:22'),
('demo-00514-003', 'DEMO-00514-003', 3, 4, 3, 2, 2, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-04 12:28:10')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00514'
ON CONFLICT DO NOTHING;

-- HMO-00515 · 18 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00515-001', 'DEMO-00515-001', 4, 3, 3, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-29 08:37:29'),
('demo-00515-002', 'DEMO-00515-002', 3, 4, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-12-06 14:22:02'),
('demo-00515-003', 'DEMO-00515-003', 3, 4, 2, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-09-19 14:03:07'),
('demo-00515-004', 'DEMO-00515-004', 3, 3, 4, 3, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-25 16:15:52'),
('demo-00515-005', 'DEMO-00515-005', 5, 4, 4, 2, 4, 'EN_LINEA', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-07-20 10:38:31'),
('demo-00515-006', 'DEMO-00515-006', 5, 4, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-29 13:55:22'),
('demo-00515-007', 'DEMO-00515-007', 4, 4, 2, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-08 08:36:09'),
('demo-00515-008', 'DEMO-00515-008', 3, 4, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-03 09:20:32'),
('demo-00515-009', 'DEMO-00515-009', 3, 4, 3, 4, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-10 10:45:02'),
('demo-00515-010', 'DEMO-00515-010', 4, 3, 4, 3, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-11-19 11:09:05'),
('demo-00515-011', 'DEMO-00515-011', 5, 4, 4, 4, 5, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-12-12 08:58:21'),
('demo-00515-012', 'DEMO-00515-012', 3, 2, 4, 3, 4, 'TELEFONICO', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-15 08:02:13'),
('demo-00515-013', 'DEMO-00515-013', 3, 4, 4, 3, 2, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-12-01 17:16:44'),
('demo-00515-014', 'DEMO-00515-014', 3, 3, 3, 4, 3, 'EN_LINEA', '{COSTOS_EXCESIVOS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-11-08 08:10:05'),
('demo-00515-015', 'DEMO-00515-015', 4, 3, 2, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-06-22 08:31:21'),
('demo-00515-016', 'DEMO-00515-016', 4, 4, 2, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-24 09:43:06'),
('demo-00515-017', 'DEMO-00515-017', 4, 4, 3, 3, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-14 08:50:52'),
('demo-00515-018', 'DEMO-00515-018', 3, 3, 3, 2, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-30 13:38:26')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00515'
ON CONFLICT DO NOTHING;

-- HMO-00516 · 23 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00516-001', 'DEMO-00516-001', 5, 4, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-04 14:28:07'),
('demo-00516-002', 'DEMO-00516-002', 4, 4, 4, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-24 09:25:19'),
('demo-00516-003', 'DEMO-00516-003', 4, 4, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-11-05 14:36:11'),
('demo-00516-004', 'DEMO-00516-004', 5, 5, 2, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-23 10:37:31'),
('demo-00516-005', 'DEMO-00516-005', 3, 2, 4, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-26 10:52:05'),
('demo-00516-006', 'DEMO-00516-006', 5, 4, 3, 4, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-29 13:57:04'),
('demo-00516-007', 'DEMO-00516-007', 3, 3, 4, 3, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-10-22 11:39:57'),
('demo-00516-008', 'DEMO-00516-008', 3, 4, 4, 4, 4, 'TELEFONICO', '{NO_CONTESTARON}', true, NULL, 'SIN_COMENTARIO', '2026-08-03 09:45:02'),
('demo-00516-009', 'DEMO-00516-009', 3, 3, 4, 2, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-17 15:24:51'),
('demo-00516-010', 'DEMO-00516-010', 5, 3, 3, 2, 4, 'EN_LINEA', '{SIN_RESPUESTA,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-27 13:49:27'),
('demo-00516-011', 'DEMO-00516-011', 3, 4, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-08-01 15:59:21'),
('demo-00516-012', 'DEMO-00516-012', 4, 4, 4, 3, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-22 15:42:32'),
('demo-00516-013', 'DEMO-00516-013', 5, 4, 3, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-09-04 08:30:31'),
('demo-00516-014', 'DEMO-00516-014', 4, 4, 3, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-01 12:52:44'),
('demo-00516-015', 'DEMO-00516-015', 3, 3, 3, 4, 4, 'TELEFONICO', '{SIN_RESPUESTA}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-20 16:01:47'),
('demo-00516-016', 'DEMO-00516-016', 5, 4, 2, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-10-11 16:08:43'),
('demo-00516-017', 'DEMO-00516-017', 5, 3, 3, 4, 5, 'TELEFONICO', '{HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-09-02 08:44:56'),
('demo-00516-018', 'DEMO-00516-018', 3, 4, 3, 2, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-24 10:48:29'),
('demo-00516-019', 'DEMO-00516-019', 4, 3, 3, 3, 5, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-16 11:10:09'),
('demo-00516-020', 'DEMO-00516-020', 4, 3, 2, 2, 4, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-20 12:05:14'),
('demo-00516-021', 'DEMO-00516-021', 3, 4, 4, 2, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-22 15:48:10'),
('demo-00516-022', 'DEMO-00516-022', 4, 4, 4, 4, 4, 'TELEFONICO', '{NO_CONTESTARON}', false, NULL, 'SIN_COMENTARIO', '2026-09-12 09:46:55'),
('demo-00516-023', 'DEMO-00516-023', 3, 3, 4, 3, 3, 'TELEFONICO', '{SIN_RESPUESTA,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-19 15:29:59')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00516'
ON CONFLICT DO NOTHING;

-- HMO-00517 · 4 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00517-001', 'DEMO-00517-001', 4, 3, 3, 4, 4, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-27 15:50:29'),
('demo-00517-002', 'DEMO-00517-002', 5, 3, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-11 13:31:05'),
('demo-00517-003', 'DEMO-00517-003', 4, 4, 4, 3, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-31 12:37:20'),
('demo-00517-004', 'DEMO-00517-004', 3, 4, 4, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-09-30 09:40:13')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00517'
ON CONFLICT DO NOTHING;

-- HMO-00518 · 15 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00518-001', 'DEMO-00518-001', 5, 3, 2, 3, 4, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-04 08:52:23'),
('demo-00518-002', 'DEMO-00518-002', 4, 3, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-20 13:57:26'),
('demo-00518-003', 'DEMO-00518-003', 3, 3, 2, 4, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-06-27 10:08:54'),
('demo-00518-004', 'DEMO-00518-004', 4, 2, 4, 3, 4, 'EN_LINEA', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-06-30 09:10:09'),
('demo-00518-005', 'DEMO-00518-005', 3, 2, 2, 2, 2, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-11 17:15:27'),
('demo-00518-006', 'DEMO-00518-006', 3, 3, 2, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-17 16:21:29'),
('demo-00518-007', 'DEMO-00518-007', 5, 3, 2, 3, 2, 'EN_LINEA', '{SIN_RESPUESTA,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-12 09:06:22'),
('demo-00518-008', 'DEMO-00518-008', 3, 2, 3, 2, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-29 15:10:57'),
('demo-00518-009', 'DEMO-00518-009', 3, 2, 2, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-05 13:15:32'),
('demo-00518-010', 'DEMO-00518-010', 3, 2, 3, 2, 3, 'TELEFONICO', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-03 17:12:08'),
('demo-00518-011', 'DEMO-00518-011', 4, 3, 3, 3, 2, 'TELEFONICO', '{HORARIO_RESTRINGIDO}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-06-28 09:08:17'),
('demo-00518-012', 'DEMO-00518-012', 3, 4, 4, 2, 3, 'TELEFONICO', '{SIN_RESPUESTA}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-07-20 16:13:47'),
('demo-00518-013', 'DEMO-00518-013', 2, 3, 2, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-01 10:03:36'),
('demo-00518-014', 'DEMO-00518-014', 2, 4, 2, 3, 3, 'TELEFONICO', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-07 10:04:22'),
('demo-00518-015', 'DEMO-00518-015', 2, 2, 3, 2, 2, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-02 15:33:41')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00518'
ON CONFLICT DO NOTHING;

-- HMO-00519 · 21 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00519-001', 'DEMO-00519-001', 3, 4, 2, 3, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-09 08:31:40'),
('demo-00519-002', 'DEMO-00519-002', 4, 2, 3, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-26 15:13:18'),
('demo-00519-003', 'DEMO-00519-003', 2, 3, 4, 3, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-12-08 16:04:06'),
('demo-00519-004', 'DEMO-00519-004', 3, 2, 2, 4, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR}', false, NULL, 'SIN_COMENTARIO', '2026-11-29 11:54:12'),
('demo-00519-005', 'DEMO-00519-005', 4, 3, 4, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-26 17:42:44'),
('demo-00519-006', 'DEMO-00519-006', 4, 2, 3, 2, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-10-29 15:50:29'),
('demo-00519-007', 'DEMO-00519-007', 4, 4, 1, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-09-12 15:48:29'),
('demo-00519-008', 'DEMO-00519-008', 3, 3, 2, 1, 3, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-06 14:44:36'),
('demo-00519-009', 'DEMO-00519-009', 2, 2, 3, 3, 2, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-06 15:21:41'),
('demo-00519-010', 'DEMO-00519-010', 2, 2, 4, 3, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-31 10:28:45'),
('demo-00519-011', 'DEMO-00519-011', 2, 3, 2, 2, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-25 10:19:27'),
('demo-00519-012', 'DEMO-00519-012', 3, 2, 3, 3, 4, 'TELEFONICO', '{NO_CONTESTARON,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-09-21 09:27:32'),
('demo-00519-013', 'DEMO-00519-013', 3, 2, 3, 4, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-06 15:35:09'),
('demo-00519-014', 'DEMO-00519-014', 3, 4, 2, 3, 2, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-06-29 12:49:47'),
('demo-00519-015', 'DEMO-00519-015', 4, 2, 4, 2, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-26 17:17:14'),
('demo-00519-016', 'DEMO-00519-016', 3, 2, 2, 2, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-08 14:57:20'),
('demo-00519-017', 'DEMO-00519-017', 4, 3, 3, 3, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-11-05 08:35:47'),
('demo-00519-018', 'DEMO-00519-018', 3, 2, 2, 3, 4, 'TELEFONICO', '{NO_CONTESTARON,VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-12-06 09:56:59'),
('demo-00519-019', 'DEMO-00519-019', 3, 3, 3, 3, 3, 'TELEFONICO', '{NO_CONTESTARON,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-23 15:08:36'),
('demo-00519-020', 'DEMO-00519-020', 3, 3, 2, 4, 2, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-11-13 16:59:06'),
('demo-00519-021', 'DEMO-00519-021', 4, 2, 1, 2, 3, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-18 14:58:24')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00519'
ON CONFLICT DO NOTHING;

-- HMO-00520 · 14 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00520-001', 'DEMO-00520-001', 4, 2, 2, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-15 08:39:55'),
('demo-00520-002', 'DEMO-00520-002', 4, 4, 3, 3, 3, 'EN_LINEA', '{PLATAFORMA_FALLA,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-14 17:41:17'),
('demo-00520-003', 'DEMO-00520-003', 4, 2, 2, 3, 4, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-05 17:15:22'),
('demo-00520-004', 'DEMO-00520-004', 3, 4, 2, 3, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-06-22 15:00:01'),
('demo-00520-005', 'DEMO-00520-005', 2, 4, 3, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-08-26 17:22:30'),
('demo-00520-006', 'DEMO-00520-006', 3, 3, 3, 4, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-19 13:53:16'),
('demo-00520-007', 'DEMO-00520-007', 3, 3, 2, 3, 2, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-18 12:34:53'),
('demo-00520-008', 'DEMO-00520-008', 4, 3, 4, 4, 2, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-11-09 13:24:14'),
('demo-00520-009', 'DEMO-00520-009', 4, 3, 3, 3, 3, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-03 16:03:51'),
('demo-00520-010', 'DEMO-00520-010', 4, 3, 3, 3, 2, 'EN_LINEA', '{PLATAFORMA_FALLA,TUVO_QUE_IR_EN_PERSONA}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-06-25 13:09:15'),
('demo-00520-011', 'DEMO-00520-011', 2, 2, 3, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-25 11:28:06'),
('demo-00520-012', 'DEMO-00520-012', 4, 4, 4, 2, 2, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'RECHAZADO', '2026-09-05 14:06:37'),
('demo-00520-013', 'DEMO-00520-013', 4, 4, 3, 3, 2, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-10 09:29:26'),
('demo-00520-014', 'DEMO-00520-014', 3, 3, 3, 4, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-08-24 15:18:52')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00520'
ON CONFLICT DO NOTHING;

-- HMO-00521 · 12 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00521-001', 'DEMO-00521-001', 3, 3, 3, 4, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-16 15:59:50'),
('demo-00521-002', 'DEMO-00521-002', 4, 3, 3, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-01 10:28:17'),
('demo-00521-003', 'DEMO-00521-003', 2, 4, 2, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-16 17:58:28'),
('demo-00521-004', 'DEMO-00521-004', 4, 2, 3, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-15 17:11:25'),
('demo-00521-005', 'DEMO-00521-005', 4, 4, 3, 1, 4, 'TELEFONICO', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-09-22 08:24:48'),
('demo-00521-006', 'DEMO-00521-006', 2, 2, 2, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-25 12:31:07'),
('demo-00521-007', 'DEMO-00521-007', 3, 3, 2, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-10 16:58:33'),
('demo-00521-008', 'DEMO-00521-008', 4, 2, 3, 3, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-29 11:49:42'),
('demo-00521-009', 'DEMO-00521-009', 4, 3, 3, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-21 10:48:33'),
('demo-00521-010', 'DEMO-00521-010', 2, 3, 3, 2, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-18 10:22:31'),
('demo-00521-011', 'DEMO-00521-011', 3, 4, 2, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-11-25 17:09:51'),
('demo-00521-012', 'DEMO-00521-012', 4, 3, 2, 3, 2, 'EN_LINEA', '{PLATAFORMA_FALLA}', false, NULL, 'SIN_COMENTARIO', '2026-10-10 16:29:23')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00521'
ON CONFLICT DO NOTHING;

-- HMO-00522 · 12 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00522-001', 'DEMO-00522-001', 4, 2, 1, 2, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-10 08:19:33'),
('demo-00522-002', 'DEMO-00522-002', 4, 4, 2, 2, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-10-16 12:22:07'),
('demo-00522-003', 'DEMO-00522-003', 3, 2, 3, 2, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-18 13:44:30'),
('demo-00522-004', 'DEMO-00522-004', 4, 3, 1, 2, 3, 'TELEFONICO', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-11-03 14:54:46'),
('demo-00522-005', 'DEMO-00522-005', 3, 2, 2, 2, 2, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-10-14 11:38:39'),
('demo-00522-006', 'DEMO-00522-006', 4, 2, 2, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-25 14:46:11'),
('demo-00522-007', 'DEMO-00522-007', 2, 2, 2, 2, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-04 14:40:56'),
('demo-00522-008', 'DEMO-00522-008', 4, 2, 2, 1, 2, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-17 08:57:53'),
('demo-00522-009', 'DEMO-00522-009', 3, 3, 2, 3, 3, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-30 08:56:32'),
('demo-00522-010', 'DEMO-00522-010', 3, 3, 2, 1, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-11-17 13:19:30'),
('demo-00522-011', 'DEMO-00522-011', 4, 2, 3, 4, 3, 'TELEFONICO', '{}', true, NULL, 'SIN_COMENTARIO', '2026-07-04 14:12:15'),
('demo-00522-012', 'DEMO-00522-012', 3, 2, 3, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-07 13:42:02')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00522'
ON CONFLICT DO NOTHING;

-- HMO-00523 · 19 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00523-001', 'DEMO-00523-001', 3, 2, 2, 4, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-05 08:18:52'),
('demo-00523-002', 'DEMO-00523-002', 3, 3, 2, 3, 2, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-07-29 13:48:07'),
('demo-00523-003', 'DEMO-00523-003', 3, 2, 3, 2, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-08-21 12:23:56'),
('demo-00523-004', 'DEMO-00523-004', 4, 3, 3, 4, 4, 'TELEFONICO', '{SIN_RESPUESTA,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-25 14:09:02'),
('demo-00523-005', 'DEMO-00523-005', 5, 4, 3, 3, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-09-25 11:48:06'),
('demo-00523-006', 'DEMO-00523-006', 5, 2, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-17 12:09:13'),
('demo-00523-007', 'DEMO-00523-007', 3, 3, 4, 4, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-14 11:38:50'),
('demo-00523-008', 'DEMO-00523-008', 5, 4, 2, 3, 5, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-07 11:00:20'),
('demo-00523-009', 'DEMO-00523-009', 4, 4, 4, 2, 3, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-11-25 11:20:14'),
('demo-00523-010', 'DEMO-00523-010', 4, 3, 3, 4, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-24 11:22:20'),
('demo-00523-011', 'DEMO-00523-011', 3, 4, 4, 3, 4, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', NULL, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-08-06 14:13:19'),
('demo-00523-012', 'DEMO-00523-012', 4, 2, 2, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-09-21 08:21:24'),
('demo-00523-013', 'DEMO-00523-013', 3, 2, 3, 2, 3, 'TELEFONICO', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-29 16:33:15'),
('demo-00523-014', 'DEMO-00523-014', 5, 4, 3, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-26 15:05:16'),
('demo-00523-015', 'DEMO-00523-015', 4, 3, 3, 4, 4, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-05 14:25:13'),
('demo-00523-016', 'DEMO-00523-016', 4, 3, 3, 2, 3, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-03 15:44:34'),
('demo-00523-017', 'DEMO-00523-017', 4, 4, 3, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-01 14:29:51'),
('demo-00523-018', 'DEMO-00523-018', 3, 4, 3, 2, 2, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-07-01 09:08:13'),
('demo-00523-019', 'DEMO-00523-019', 5, 3, 2, 2, 4, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-16 14:22:43')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00523'
ON CONFLICT DO NOTHING;

-- HMO-00524 · 18 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00524-001', 'DEMO-00524-001', 2, 3, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-26 12:12:52'),
('demo-00524-002', 'DEMO-00524-002', 2, 3, 3, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-20 08:49:45'),
('demo-00524-003', 'DEMO-00524-003', 4, 2, 2, 2, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-08-16 08:38:36'),
('demo-00524-004', 'DEMO-00524-004', 3, 3, 2, 2, 2, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-24 09:46:53'),
('demo-00524-005', 'DEMO-00524-005', 3, 3, 2, 3, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-26 16:00:16'),
('demo-00524-006', 'DEMO-00524-006', 4, 3, 2, 1, 4, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-24 12:07:50'),
('demo-00524-007', 'DEMO-00524-007', 3, 4, 2, 4, 3, 'TELEFONICO', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-07-26 17:09:54'),
('demo-00524-008', 'DEMO-00524-008', 4, 3, 3, 2, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-25 16:43:02'),
('demo-00524-009', 'DEMO-00524-009', 4, 2, 3, 1, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-04 12:42:47'),
('demo-00524-010', 'DEMO-00524-010', 2, 3, 4, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-08-11 15:43:51'),
('demo-00524-011', 'DEMO-00524-011', 3, 3, 3, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-17 13:55:13'),
('demo-00524-012', 'DEMO-00524-012', 4, 3, 2, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-24 10:43:25'),
('demo-00524-013', 'DEMO-00524-013', 3, 4, 2, 2, 2, 'TELEFONICO', '{NINGUNO}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-09-20 12:01:57'),
('demo-00524-014', 'DEMO-00524-014', 2, 4, 2, 1, 4, 'PRESENCIAL', '{FILAS_LARGAS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-04 10:11:00'),
('demo-00524-015', 'DEMO-00524-015', 2, 3, 2, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-27 14:13:24'),
('demo-00524-016', 'DEMO-00524-016', 4, 4, 2, 3, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-14 09:33:59'),
('demo-00524-017', 'DEMO-00524-017', 4, 4, 3, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-21 09:01:49'),
('demo-00524-018', 'DEMO-00524-018', 3, 3, 2, 3, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-28 13:31:58')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00524'
ON CONFLICT DO NOTHING;

-- HMO-00525 · 26 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00525-001', 'DEMO-00525-001', 3, 4, 2, 1, 3, 'PRESENCIAL', '{FILAS_LARGAS,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-03 12:03:13'),
('demo-00525-002', 'DEMO-00525-002', 3, 3, 3, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-17 13:31:08'),
('demo-00525-003', 'DEMO-00525-003', 3, 2, 3, 3, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-11-20 13:05:55'),
('demo-00525-004', 'DEMO-00525-004', 3, 2, 3, 2, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-09-24 08:50:32'),
('demo-00525-005', 'DEMO-00525-005', 3, 2, 2, 2, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-01 14:28:43'),
('demo-00525-006', 'DEMO-00525-006', 3, 3, 3, 2, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'RECHAZADO', '2026-11-20 08:11:19'),
('demo-00525-007', 'DEMO-00525-007', 3, 2, 2, 2, 4, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-23 15:26:57'),
('demo-00525-008', 'DEMO-00525-008', 3, 4, 2, 4, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-09 10:03:25'),
('demo-00525-009', 'DEMO-00525-009', 4, 2, 2, 1, 3, 'TELEFONICO', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-23 12:19:32'),
('demo-00525-010', 'DEMO-00525-010', 3, 4, 3, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-04 14:03:18'),
('demo-00525-011', 'DEMO-00525-011', 3, 4, 3, 2, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-11 16:37:29'),
('demo-00525-012', 'DEMO-00525-012', 3, 4, 2, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-10-29 11:51:00'),
('demo-00525-013', 'DEMO-00525-013', 3, 2, 2, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-22 11:32:18'),
('demo-00525-014', 'DEMO-00525-014', 4, 4, 2, 2, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-12-09 09:20:38'),
('demo-00525-015', 'DEMO-00525-015', 4, 3, 2, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-06-24 10:23:50'),
('demo-00525-016', 'DEMO-00525-016', 3, 3, 4, 3, 2, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-11-29 17:29:21'),
('demo-00525-017', 'DEMO-00525-017', 3, 3, 4, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-13 08:53:45'),
('demo-00525-018', 'DEMO-00525-018', 4, 2, 2, 1, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-06-22 16:10:15'),
('demo-00525-019', 'DEMO-00525-019', 4, 3, 4, 1, 3, 'TELEFONICO', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-11-09 17:26:44'),
('demo-00525-020', 'DEMO-00525-020', 3, 2, 2, 4, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-22 09:54:23'),
('demo-00525-021', 'DEMO-00525-021', 4, 2, 3, 2, 3, 'TELEFONICO', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-10 14:06:56'),
('demo-00525-022', 'DEMO-00525-022', 3, 2, 3, 3, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-18 12:04:17'),
('demo-00525-023', 'DEMO-00525-023', 4, 3, 2, 3, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-08-13 15:07:32'),
('demo-00525-024', 'DEMO-00525-024', 4, 2, 2, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-11 10:55:13'),
('demo-00525-025', 'DEMO-00525-025', 4, 3, 4, 3, 2, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-08-16 13:10:10'),
('demo-00525-026', 'DEMO-00525-026', 3, 2, 2, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-22 10:39:02')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00525'
ON CONFLICT DO NOTHING;

-- HMO-00526 · 10 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00526-001', 'DEMO-00526-001', 3, 4, 2, 4, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-18 15:20:33'),
('demo-00526-002', 'DEMO-00526-002', 4, 2, 3, 3, 2, 'EN_LINEA', '{PLATAFORMA_FALLA,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-22 15:18:32'),
('demo-00526-003', 'DEMO-00526-003', 3, 3, 3, 3, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-22 09:57:01'),
('demo-00526-004', 'DEMO-00526-004', 3, 3, 2, 2, 3, 'TELEFONICO', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-08-09 10:13:37'),
('demo-00526-005', 'DEMO-00526-005', 5, 3, 2, 2, 3, 'EN_LINEA', '{}', true, NULL, 'SIN_COMENTARIO', '2026-10-13 09:29:54'),
('demo-00526-006', 'DEMO-00526-006', 3, 2, 2, 2, 4, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-11-22 09:17:54'),
('demo-00526-007', 'DEMO-00526-007', 5, 4, 2, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-18 16:49:58'),
('demo-00526-008', 'DEMO-00526-008', 3, 3, 3, 2, 3, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-08-15 17:53:03'),
('demo-00526-009', 'DEMO-00526-009', 4, 4, 3, 3, 3, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-07-03 14:34:28'),
('demo-00526-010', 'DEMO-00526-010', 3, 2, 2, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-10-25 13:49:37')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00526'
ON CONFLICT DO NOTHING;

-- HMO-00527 · 23 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00527-001', 'DEMO-00527-001', 4, 4, 2, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-09-14 15:58:32'),
('demo-00527-002', 'DEMO-00527-002', 5, 2, 3, 4, 4, 'EN_LINEA', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-12-12 15:52:04'),
('demo-00527-003', 'DEMO-00527-003', 4, 3, 3, 3, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-12-09 11:35:26'),
('demo-00527-004', 'DEMO-00527-004', 4, 4, 3, 4, 5, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-01 12:47:41'),
('demo-00527-005', 'DEMO-00527-005', 3, 2, 2, 3, 5, 'EN_LINEA', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-07 12:29:30'),
('demo-00527-006', 'DEMO-00527-006', 3, 4, 4, 4, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-15 11:13:09'),
('demo-00527-007', 'DEMO-00527-007', 5, 4, 4, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-10-14 17:24:22'),
('demo-00527-008', 'DEMO-00527-008', 3, 3, 3, 2, 4, 'PRESENCIAL', '{NINGUNO}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-06-23 15:52:14'),
('demo-00527-009', 'DEMO-00527-009', 3, 2, 3, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-29 09:42:49'),
('demo-00527-010', 'DEMO-00527-010', 3, 4, 2, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-25 15:43:49'),
('demo-00527-011', 'DEMO-00527-011', 5, 3, 4, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-09-08 14:43:27'),
('demo-00527-012', 'DEMO-00527-012', 3, 4, 3, 2, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-14 08:47:23'),
('demo-00527-013', 'DEMO-00527-013', 3, 4, 2, 4, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-15 09:25:41'),
('demo-00527-014', 'DEMO-00527-014', 5, 3, 4, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-08 10:19:15'),
('demo-00527-015', 'DEMO-00527-015', 5, 2, 3, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-12 17:50:17'),
('demo-00527-016', 'DEMO-00527-016', 5, 3, 4, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-07-16 13:20:07'),
('demo-00527-017', 'DEMO-00527-017', 3, 4, 4, 2, 2, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-26 12:20:06'),
('demo-00527-018', 'DEMO-00527-018', 4, 4, 4, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-05 12:07:41'),
('demo-00527-019', 'DEMO-00527-019', 3, 4, 3, 3, 4, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-09-20 11:57:34'),
('demo-00527-020', 'DEMO-00527-020', 3, 3, 3, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-11-02 09:01:18'),
('demo-00527-021', 'DEMO-00527-021', 5, 4, 4, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-06 11:07:26'),
('demo-00527-022', 'DEMO-00527-022', 4, 2, 3, 4, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'RECHAZADO', '2026-10-29 16:14:47'),
('demo-00527-023', 'DEMO-00527-023', 5, 3, 2, 2, 2, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-08-10 13:22:54')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00527'
ON CONFLICT DO NOTHING;

-- HMO-00528 · 20 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00528-001', 'DEMO-00528-001', 4, 2, 2, 3, 4, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-11 16:42:33'),
('demo-00528-002', 'DEMO-00528-002', 4, 4, 3, 2, 2, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-26 12:39:56'),
('demo-00528-003', 'DEMO-00528-003', 3, 4, 2, 3, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'PENDIENTE', '2026-10-28 10:45:17'),
('demo-00528-004', 'DEMO-00528-004', 4, 3, 3, 3, 2, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-25 17:17:43'),
('demo-00528-005', 'DEMO-00528-005', 4, 3, 2, 2, 2, 'PRESENCIAL', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-11-17 11:34:07'),
('demo-00528-006', 'DEMO-00528-006', 3, 3, 3, 3, 3, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'RECHAZADO', '2026-10-10 11:25:53'),
('demo-00528-007', 'DEMO-00528-007', 5, 3, 2, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-03 10:56:28'),
('demo-00528-008', 'DEMO-00528-008', 4, 3, 3, 4, 4, 'EN_LINEA', '{NINGUNO}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-06-28 15:04:37'),
('demo-00528-009', 'DEMO-00528-009', 4, 2, 3, 4, 4, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-07-11 14:34:09'),
('demo-00528-010', 'DEMO-00528-010', 4, 3, 4, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-09 14:20:13'),
('demo-00528-011', 'DEMO-00528-011', 4, 4, 3, 3, 3, 'EN_LINEA', '{SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-07-21 12:28:25'),
('demo-00528-012', 'DEMO-00528-012', 4, 3, 4, 3, 3, 'TELEFONICO', '{NO_CONTESTARON,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-03 16:33:07'),
('demo-00528-013', 'DEMO-00528-013', 4, 4, 4, 3, 4, 'TELEFONICO', '{NO_CONTESTARON}', false, NULL, 'SIN_COMENTARIO', '2026-07-10 16:40:15'),
('demo-00528-014', 'DEMO-00528-014', 3, 3, 3, 4, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-09 15:19:43'),
('demo-00528-015', 'DEMO-00528-015', 4, 2, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-22 08:00:50'),
('demo-00528-016', 'DEMO-00528-016', 3, 4, 2, 4, 3, 'TELEFONICO', '{NO_CONTESTARON,SIN_RESPUESTA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-03 17:01:48'),
('demo-00528-017', 'DEMO-00528-017', 3, 3, 3, 2, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-03 08:45:47'),
('demo-00528-018', 'DEMO-00528-018', 4, 4, 3, 4, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-04 10:57:34'),
('demo-00528-019', 'DEMO-00528-019', 3, 3, 3, 2, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-19 12:00:16'),
('demo-00528-020', 'DEMO-00528-020', 3, 4, 4, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-09 14:46:36')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00528'
ON CONFLICT DO NOTHING;

-- HMO-00529 · 22 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00529-001', 'DEMO-00529-001', 4, 3, 2, 2, 3, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-12 16:44:03'),
('demo-00529-002', 'DEMO-00529-002', 4, 3, 2, 4, 4, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-05 10:12:17'),
('demo-00529-003', 'DEMO-00529-003', 3, 3, 3, 3, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-14 17:56:39'),
('demo-00529-004', 'DEMO-00529-004', 4, 3, 2, 2, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-12-07 17:06:56'),
('demo-00529-005', 'DEMO-00529-005', 2, 3, 3, 3, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'PENDIENTE', '2026-10-12 11:12:08'),
('demo-00529-006', 'DEMO-00529-006', 4, 2, 4, 2, 2, 'EN_LINEA', '{PLATAFORMA_FALLA,DIFICIL_ENCONTRAR,SIN_RESPUESTA}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-11-20 13:14:33'),
('demo-00529-007', 'DEMO-00529-007', 3, 2, 3, 3, 2, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-05 17:01:47'),
('demo-00529-008', 'DEMO-00529-008', 3, 3, 3, 3, 3, 'EN_LINEA', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-08 17:41:45'),
('demo-00529-009', 'DEMO-00529-009', 3, 2, 3, 3, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-09 12:32:02'),
('demo-00529-010', 'DEMO-00529-010', 3, 2, 3, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-18 14:19:02'),
('demo-00529-011', 'DEMO-00529-011', 4, 3, 2, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-09-14 17:23:13'),
('demo-00529-012', 'DEMO-00529-012', 4, 4, 2, 4, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-20 10:25:30'),
('demo-00529-013', 'DEMO-00529-013', 4, 2, 3, 3, 3, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-07-20 13:51:20'),
('demo-00529-014', 'DEMO-00529-014', 5, 2, 3, 2, 3, 'EN_LINEA', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-18 08:26:11'),
('demo-00529-015', 'DEMO-00529-015', 3, 4, 3, 2, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-28 16:22:45'),
('demo-00529-016', 'DEMO-00529-016', 4, 3, 2, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'PENDIENTE', '2026-08-24 17:47:06'),
('demo-00529-017', 'DEMO-00529-017', 3, 2, 3, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-10-19 12:45:36'),
('demo-00529-018', 'DEMO-00529-018', 3, 3, 2, 3, 4, 'TELEFONICO', '{NINGUNO}', NULL, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-09-06 15:23:31'),
('demo-00529-019', 'DEMO-00529-019', 2, 3, 2, 4, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-30 12:28:27'),
('demo-00529-020', 'DEMO-00529-020', 2, 2, 4, 2, 4, 'EN_LINEA', '{COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-25 15:38:05'),
('demo-00529-021', 'DEMO-00529-021', 3, 2, 3, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,HORARIO_RESTRINGIDO}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-12-09 10:23:21'),
('demo-00529-022', 'DEMO-00529-022', 3, 2, 3, 4, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-18 11:48:35')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00529'
ON CONFLICT DO NOTHING;

-- HMO-00530 · 11 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00530-001', 'DEMO-00530-001', 5, 4, 4, 2, 3, 'EN_LINEA', '{REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-09-15 10:56:48'),
('demo-00530-002', 'DEMO-00530-002', 4, 4, 4, 3, 3, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-25 15:29:01'),
('demo-00530-003', 'DEMO-00530-003', 5, 4, 2, 3, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-15 12:09:23'),
('demo-00530-004', 'DEMO-00530-004', 3, 4, 2, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-10-04 10:37:26'),
('demo-00530-005', 'DEMO-00530-005', 4, 3, 3, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-14 14:56:56'),
('demo-00530-006', 'DEMO-00530-006', 5, 3, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-08-24 14:18:13'),
('demo-00530-007', 'DEMO-00530-007', 4, 4, 3, 2, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-21 16:32:21'),
('demo-00530-008', 'DEMO-00530-008', 3, 4, 3, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-31 12:46:52'),
('demo-00530-009', 'DEMO-00530-009', 4, 3, 2, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-27 08:54:25'),
('demo-00530-010', 'DEMO-00530-010', 3, 4, 3, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-24 13:28:28'),
('demo-00530-011', 'DEMO-00530-011', 5, 2, 4, 4, 3, 'EN_LINEA', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-07-08 09:43:48')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00530'
ON CONFLICT DO NOTHING;

-- HMO-00531 · 16 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00531-001', 'DEMO-00531-001', 4, 4, 3, 2, 3, 'EN_LINEA', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-20 16:24:04'),
('demo-00531-002', 'DEMO-00531-002', 2, 3, 3, 4, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-30 17:24:45'),
('demo-00531-003', 'DEMO-00531-003', 5, 3, 3, 3, 2, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-09-06 13:30:30'),
('demo-00531-004', 'DEMO-00531-004', 3, 4, 2, 2, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-07 08:59:37'),
('demo-00531-005', 'DEMO-00531-005', 3, 2, 3, 3, 3, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-11-16 16:47:14'),
('demo-00531-006', 'DEMO-00531-006', 4, 2, 2, 3, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-23 08:54:44'),
('demo-00531-007', 'DEMO-00531-007', 3, 2, 4, 2, 3, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-01 12:35:06'),
('demo-00531-008', 'DEMO-00531-008', 4, 3, 3, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-03 10:04:22'),
('demo-00531-009', 'DEMO-00531-009', 4, 4, 2, 3, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-20 11:19:57'),
('demo-00531-010', 'DEMO-00531-010', 4, 2, 3, 2, 2, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-09 16:14:40'),
('demo-00531-011', 'DEMO-00531-011', 3, 2, 2, 2, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,SIN_RESPUESTA,HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-07-19 16:49:19'),
('demo-00531-012', 'DEMO-00531-012', 2, 4, 3, 2, 2, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-14 17:00:08'),
('demo-00531-013', 'DEMO-00531-013', 4, 2, 4, 2, 4, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-10 14:25:10'),
('demo-00531-014', 'DEMO-00531-014', 3, 4, 2, 4, 4, 'TELEFONICO', '{SIN_RESPUESTA}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-23 09:32:57'),
('demo-00531-015', 'DEMO-00531-015', 5, 3, 2, 2, 2, 'TELEFONICO', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-11-03 08:23:20'),
('demo-00531-016', 'DEMO-00531-016', 4, 3, 3, 3, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-15 13:50:59')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00531'
ON CONFLICT DO NOTHING;

-- HMO-00533 · 12 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00533-001', 'DEMO-00533-001', 3, 4, 2, 1, 4, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-25 09:52:49'),
('demo-00533-002', 'DEMO-00533-002', 4, 4, 4, 2, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-29 13:08:49'),
('demo-00533-003', 'DEMO-00533-003', 4, 3, 3, 2, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-10-31 11:48:09'),
('demo-00533-004', 'DEMO-00533-004', 4, 4, 3, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-11-06 14:00:19'),
('demo-00533-005', 'DEMO-00533-005', 4, 4, 2, 4, 2, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-12-10 12:34:58'),
('demo-00533-006', 'DEMO-00533-006', 3, 2, 4, 3, 3, 'TELEFONICO', '{SIN_RESPUESTA,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-27 12:50:42'),
('demo-00533-007', 'DEMO-00533-007', 3, 4, 2, 2, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-30 15:53:29'),
('demo-00533-008', 'DEMO-00533-008', 3, 4, 4, 3, 3, 'PRESENCIAL', '{}', true, NULL, 'SIN_COMENTARIO', '2026-10-28 16:30:25'),
('demo-00533-009', 'DEMO-00533-009', 4, 2, 4, 2, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-26 13:46:24'),
('demo-00533-010', 'DEMO-00533-010', 3, 4, 3, 2, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-09 11:50:54'),
('demo-00533-011', 'DEMO-00533-011', 4, 3, 4, 2, 4, 'EN_LINEA', '{DIFICIL_ENCONTRAR,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-10-02 15:28:52'),
('demo-00533-012', 'DEMO-00533-012', 2, 2, 3, 3, 3, 'TELEFONICO', '{SIN_RESPUESTA,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-12-03 10:19:24')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00533'
ON CONFLICT DO NOTHING;

-- HMO-00534 · 7 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00534-001', 'DEMO-00534-001', 4, 3, 4, 2, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-06-29 13:01:55'),
('demo-00534-002', 'DEMO-00534-002', 5, 3, 3, 2, 2, 'PRESENCIAL', '{}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-10-02 09:30:33'),
('demo-00534-003', 'DEMO-00534-003', 2, 4, 4, 2, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-10-11 11:47:11'),
('demo-00534-004', 'DEMO-00534-004', 3, 3, 2, 3, 2, 'PRESENCIAL', '{FILAS_LARGAS}', false, NULL, 'SIN_COMENTARIO', '2026-07-04 16:01:09'),
('demo-00534-005', 'DEMO-00534-005', 4, 4, 2, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-11-28 10:09:17'),
('demo-00534-006', 'DEMO-00534-006', 3, 4, 3, 2, 3, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-08-28 09:53:43'),
('demo-00534-007', 'DEMO-00534-007', 3, 3, 2, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-09-28 10:44:44')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00534'
ON CONFLICT DO NOTHING;

-- HMO-00535 · 7 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00535-001', 'DEMO-00535-001', 4, 4, 4, 3, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-07-30 12:55:21'),
('demo-00535-002', 'DEMO-00535-002', 4, 3, 3, 2, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-15 14:04:59'),
('demo-00535-003', 'DEMO-00535-003', 4, 4, 2, 3, 3, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-15 16:42:44'),
('demo-00535-004', 'DEMO-00535-004', 3, 4, 2, 3, 2, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-08-03 12:11:28'),
('demo-00535-005', 'DEMO-00535-005', 4, 2, 3, 4, 3, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-11 09:45:45'),
('demo-00535-006', 'DEMO-00535-006', 5, 4, 3, 4, 3, 'TELEFONICO', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-10-12 12:03:01'),
('demo-00535-007', 'DEMO-00535-007', 3, 4, 4, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-01 09:20:38')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00535'
ON CONFLICT DO NOTHING;

-- HMO-00536 · 15 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00536-001', 'DEMO-00536-001', 3, 2, 2, 3, 2, 'EN_LINEA', '{PLATAFORMA_FALLA,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-20 15:49:52'),
('demo-00536-002', 'DEMO-00536-002', 3, 3, 2, 4, 2, 'PRESENCIAL', '{FILAS_LARGAS,VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-25 10:26:12'),
('demo-00536-003', 'DEMO-00536-003', 3, 2, 3, 4, 3, 'TELEFONICO', '{HORARIO_RESTRINGIDO}', false, NULL, 'SIN_COMENTARIO', '2026-09-27 11:49:16'),
('demo-00536-004', 'DEMO-00536-004', 3, 4, 3, 3, 2, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-10 14:44:06'),
('demo-00536-005', 'DEMO-00536-005', 5, 3, 2, 3, 3, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-02 16:19:54'),
('demo-00536-006', 'DEMO-00536-006', 3, 3, 3, 2, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-22 16:14:15'),
('demo-00536-007', 'DEMO-00536-007', 3, 3, 2, 4, 3, 'TELEFONICO', '{SIN_RESPUESTA,HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-19 12:24:30'),
('demo-00536-008', 'DEMO-00536-008', 5, 3, 2, 3, 4, 'PRESENCIAL', '{COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-23 15:44:05'),
('demo-00536-009', 'DEMO-00536-009', 4, 3, 3, 3, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-12 17:24:42'),
('demo-00536-010', 'DEMO-00536-010', 4, 4, 3, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES}', false, NULL, 'SIN_COMENTARIO', '2026-11-23 11:44:52'),
('demo-00536-011', 'DEMO-00536-011', 4, 3, 4, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-25 13:54:43'),
('demo-00536-012', 'DEMO-00536-012', 3, 2, 3, 3, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-07-01 16:39:22'),
('demo-00536-013', 'DEMO-00536-013', 5, 3, 2, 4, 2, 'TELEFONICO', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-10-01 17:21:56'),
('demo-00536-014', 'DEMO-00536-014', 4, 3, 2, 2, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-20 14:42:41'),
('demo-00536-015', 'DEMO-00536-015', 4, 4, 4, 4, 4, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-11 09:42:30')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00536'
ON CONFLICT DO NOTHING;

-- HMO-00543 · 9 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00543-001', 'DEMO-00543-001', 5, 3, 3, 2, 4, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-02 08:01:09'),
('demo-00543-002', 'DEMO-00543-002', 5, 3, 2, 3, 5, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-29 13:51:10'),
('demo-00543-003', 'DEMO-00543-003', 4, 4, 3, 3, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-05 11:09:51'),
('demo-00543-004', 'DEMO-00543-004', 3, 3, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-06 10:49:24'),
('demo-00543-005', 'DEMO-00543-005', 5, 2, 4, 4, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-22 15:53:56'),
('demo-00543-006', 'DEMO-00543-006', 3, 4, 4, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-09-03 14:52:58'),
('demo-00543-007', 'DEMO-00543-007', 3, 2, 3, 2, 3, 'PRESENCIAL', '{REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-19 16:06:26'),
('demo-00543-008', 'DEMO-00543-008', 4, 4, 3, 2, 3, 'EN_LINEA', '{}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-10-25 11:42:00'),
('demo-00543-009', 'DEMO-00543-009', 3, 3, 4, 3, 3, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-01 08:35:47')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00543'
ON CONFLICT DO NOTHING;

-- HMO-00544 · 13 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00544-001', 'DEMO-00544-001', 3, 5, 5, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-11-05 08:56:06'),
('demo-00544-002', 'DEMO-00544-002', 5, 5, 4, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-20 14:37:01'),
('demo-00544-003', 'DEMO-00544-003', 5, 4, 5, 4, 5, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-28 13:42:45'),
('demo-00544-004', 'DEMO-00544-004', 4, 3, 5, 3, 5, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,COSTOS_EXCESIVOS}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-30 16:04:16'),
('demo-00544-005', 'DEMO-00544-005', 4, 5, 5, 5, 5, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-08 10:40:18'),
('demo-00544-006', 'DEMO-00544-006', 5, 4, 4, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-09-01 15:08:38'),
('demo-00544-007', 'DEMO-00544-007', 5, 4, 4, 3, 4, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', NULL, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'APROBADO', '2026-08-31 08:01:42'),
('demo-00544-008', 'DEMO-00544-008', 4, 5, 5, 3, 5, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-10-19 14:28:04'),
('demo-00544-009', 'DEMO-00544-009', 5, 5, 4, 5, 5, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-08-31 10:21:04'),
('demo-00544-010', 'DEMO-00544-010', 5, 5, 5, 4, 4, 'PRESENCIAL', '{FILAS_LARGAS}', NULL, NULL, 'SIN_COMENTARIO', '2026-06-28 12:02:31'),
('demo-00544-011', 'DEMO-00544-011', 4, 4, 5, 3, 5, 'EN_LINEA', '{}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-09-01 09:53:18'),
('demo-00544-012', 'DEMO-00544-012', 4, 3, 4, 3, 5, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'RECHAZADO', '2026-11-07 16:18:53'),
('demo-00544-013', 'DEMO-00544-013', 3, 4, 3, 3, 5, 'EN_LINEA', '{PLATAFORMA_FALLA,SIN_RESPUESTA,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'APROBADO', '2026-07-21 09:02:29')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00544'
ON CONFLICT DO NOTHING;

-- HMO-00545 · 15 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00545-001', 'DEMO-00545-001', 3, 3, 4, 3, 4, 'TELEFONICO', '{VENTANILLA_EN_VENTANILLA,HORARIO_RESTRINGIDO,TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-06-29 13:37:39'),
('demo-00545-002', 'DEMO-00545-002', 4, 4, 4, 3, 2, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-10 15:03:59'),
('demo-00545-003', 'DEMO-00545-003', 4, 4, 2, 3, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-05 15:34:43'),
('demo-00545-004', 'DEMO-00545-004', 4, 2, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: sería útil poder hacer este trámite en línea.', 'APROBADO', '2026-11-28 12:47:59'),
('demo-00545-005', 'DEMO-00545-005', 4, 5, 4, 4, 4, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-07 16:58:40'),
('demo-00545-006', 'DEMO-00545-006', 4, 4, 4, 4, 2, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-10-24 11:14:32'),
('demo-00545-007', 'DEMO-00545-007', 3, 3, 4, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-13 12:24:06'),
('demo-00545-008', 'DEMO-00545-008', 4, 2, 3, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-07-04 11:32:02'),
('demo-00545-009', 'DEMO-00545-009', 5, 4, 3, 2, 5, 'TELEFONICO', '{}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'PENDIENTE', '2026-09-05 12:55:13'),
('demo-00545-010', 'DEMO-00545-010', 4, 4, 3, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-06-29 17:08:09'),
('demo-00545-011', 'DEMO-00545-011', 3, 4, 3, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-13 14:38:19'),
('demo-00545-012', 'DEMO-00545-012', 5, 4, 2, 4, 3, 'EN_LINEA', '{DIFICIL_ENCONTRAR,SIN_RESPUESTA}', NULL, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-09-24 15:11:46'),
('demo-00545-013', 'DEMO-00545-013', 3, 2, 4, 3, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-24 16:07:02'),
('demo-00545-014', 'DEMO-00545-014', 3, 4, 4, 2, 2, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-10-11 15:29:07'),
('demo-00545-015', 'DEMO-00545-015', 4, 2, 4, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'APROBADO', '2026-09-11 08:53:05')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00545'
ON CONFLICT DO NOTHING;

-- HMO-00546 · 19 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00546-001', 'DEMO-00546-001', 4, 2, 4, 4, 4, 'TELEFONICO', '{TUVO_QUE_IR_EN_PERSONA}', false, NULL, 'SIN_COMENTARIO', '2026-10-14 14:46:24'),
('demo-00546-002', 'DEMO-00546-002', 5, 4, 3, 4, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-08-08 15:45:51'),
('demo-00546-003', 'DEMO-00546-003', 5, 3, 4, 2, 5, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-26 16:59:45'),
('demo-00546-004', 'DEMO-00546-004', 5, 3, 3, 3, 4, 'PRESENCIAL', '{}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-10 13:08:39'),
('demo-00546-005', 'DEMO-00546-005', 3, 3, 4, 2, 3, 'TELEFONICO', '{NO_CONTESTARON,SIN_RESPUESTA}', false, NULL, 'SIN_COMENTARIO', '2026-11-02 13:10:30'),
('demo-00546-006', 'DEMO-00546-006', 3, 3, 3, 3, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-14 09:06:55'),
('demo-00546-007', 'DEMO-00546-007', 4, 3, 2, 3, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-06-25 08:28:17'),
('demo-00546-008', 'DEMO-00546-008', 5, 4, 4, 3, 4, 'EN_LINEA', '{TUVO_QUE_IR_EN_PERSONA,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-21 09:30:48'),
('demo-00546-009', 'DEMO-00546-009', 3, 4, 4, 2, 4, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-05 14:18:03'),
('demo-00546-010', 'DEMO-00546-010', 3, 4, 3, 3, 2, 'PRESENCIAL', '{NINGUNO}', false, 'Comentario de demostración: la fila fue larga, pero el trámite salió el mismo día.', 'APROBADO', '2026-10-07 08:21:18'),
('demo-00546-011', 'DEMO-00546-011', 3, 4, 2, 2, 4, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-06 12:27:41'),
('demo-00546-012', 'DEMO-00546-012', 4, 4, 3, 3, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-08 10:16:10'),
('demo-00546-013', 'DEMO-00546-013', 4, 3, 3, 4, 3, 'PRESENCIAL', '{VENTANILLA_EN_VENTANILLA}', false, NULL, 'SIN_COMENTARIO', '2026-08-22 10:34:15'),
('demo-00546-014', 'DEMO-00546-014', 5, 3, 4, 4, 3, 'PRESENCIAL', '{NINGUNO}', false, NULL, 'SIN_COMENTARIO', '2026-09-13 09:21:40'),
('demo-00546-015', 'DEMO-00546-015', 3, 3, 3, 3, 3, 'TELEFONICO', '{SIN_RESPUESTA}', NULL, NULL, 'SIN_COMENTARIO', '2026-12-06 12:13:37'),
('demo-00546-016', 'DEMO-00546-016', 4, 4, 4, 3, 4, 'TELEFONICO', '{SIN_RESPUESTA}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-30 08:33:25'),
('demo-00546-017', 'DEMO-00546-017', 3, 3, 3, 2, 3, 'PRESENCIAL', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-11-22 09:25:51'),
('demo-00546-018', 'DEMO-00546-018', 4, 3, 3, 4, 2, 'EN_LINEA', '{}', false, NULL, 'SIN_COMENTARIO', '2026-11-17 10:42:36'),
('demo-00546-019', 'DEMO-00546-019', 4, 4, 4, 2, 4, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,VENTANILLA_EN_VENTANILLA}', NULL, NULL, 'SIN_COMENTARIO', '2026-07-19 13:39:50')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00546'
ON CONFLICT DO NOTHING;

-- HMO-00547 · 13 evaluaciones demostrativas
INSERT INTO "Evaluacion" ("id", "tramiteId", "dependenciaId", "folio", "trato", "claridad", "facilidad", "rapidez", "satisfaccion", "canal", "problemas", "pagoIndebido", "comentario", "estadoComentario", "comentarioRedactado", "esDemo", "createdAt")
SELECT v.id, t."id", t."dependenciaId", v.folio, v.trato, v.claridad, v.facilidad, v.rapidez, v.satisfaccion, v.canal::"Canal", v.problemas::"Problema"[], v.pago::boolean, v.comentario, v.estado::"EstadoComentario", false, true, v.creado::timestamp
FROM "Tramite" t
JOIN (VALUES
('demo-00547-001', 'DEMO-00547-001', 3, 2, 4, 4, 3, 'PRESENCIAL', '{FILAS_LARGAS,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-24 09:25:39'),
('demo-00547-002', 'DEMO-00547-002', 3, 4, 2, 3, 3, 'PRESENCIAL', '{FILAS_LARGAS,REQUISITOS_EXCESIVOS,COSTOS_EXCESIVOS}', false, 'Comentario de demostración: el personal fue amable y resolvió mis dudas.', 'PENDIENTE', '2026-11-28 17:33:37'),
('demo-00547-003', 'DEMO-00547-003', 5, 2, 3, 3, 3, 'TELEFONICO', '{NINGUNO}', false, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-07-19 10:48:11'),
('demo-00547-004', 'DEMO-00547-004', 3, 4, 2, 3, 2, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-07 14:10:48'),
('demo-00547-005', 'DEMO-00547-005', 3, 3, 3, 2, 4, 'TELEFONICO', '{NINGUNO}', NULL, NULL, 'SIN_COMENTARIO', '2026-09-19 16:44:21'),
('demo-00547-006', 'DEMO-00547-006', 4, 2, 2, 4, 2, 'PRESENCIAL', '{REQUISITOS_NO_VISIBLES,HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, 'Comentario de demostración: buena atención, instalaciones limpias.', 'APROBADO', '2026-11-27 09:48:36'),
('demo-00547-007', 'DEMO-00547-007', 4, 4, 3, 3, 3, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-10-30 10:18:34'),
('demo-00547-008', 'DEMO-00547-008', 3, 4, 2, 3, 3, 'PRESENCIAL', '{HORARIO_RESTRINGIDO,REQUISITOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-06-28 12:55:06'),
('demo-00547-009', 'DEMO-00547-009', 5, 2, 2, 4, 4, 'PRESENCIAL', '{}', false, NULL, 'SIN_COMENTARIO', '2026-12-14 15:41:20'),
('demo-00547-010', 'DEMO-00547-010', 4, 4, 3, 4, 4, 'EN_LINEA', '{}', NULL, 'Comentario de demostración: no quedaba claro qué documentos debía llevar.', 'PENDIENTE', '2026-09-22 15:40:22'),
('demo-00547-011', 'DEMO-00547-011', 4, 3, 2, 2, 3, 'PRESENCIAL', '{}', false, 'Comentario de demostración: tuve que regresar dos veces por falta de información.', 'RECHAZADO', '2026-06-26 13:43:26'),
('demo-00547-012', 'DEMO-00547-012', 3, 4, 3, 2, 4, 'TELEFONICO', '{SIN_RESPUESTA,HORARIO_RESTRINGIDO,COSTOS_EXCESIVOS}', false, NULL, 'SIN_COMENTARIO', '2026-11-11 08:36:28'),
('demo-00547-013', 'DEMO-00547-013', 3, 4, 4, 3, 4, 'TELEFONICO', '{}', false, NULL, 'SIN_COMENTARIO', '2026-09-16 14:37:41')
) AS v(id, folio, trato, claridad, facilidad, rapidez, satisfaccion, canal, problemas, pago, comentario, estado, creado) ON true
WHERE t."clave" = 'HMO-00547'
ON CONFLICT DO NOTHING;
