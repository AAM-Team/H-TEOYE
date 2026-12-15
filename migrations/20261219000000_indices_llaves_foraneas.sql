-- Generado desde prisma/migrations/20261219000000_indices_llaves_foraneas con npm run db:amplify. No lo edites a mano.
-- Índices para las llaves foráneas que el lint de seguridad de Amplify (db lint) marcó como «unindexed_foreign_keys».
-- Sin ellos, borrar o actualizar el registro al que apuntan obliga a recorrer toda la tabla.
-- CreateIndex
CREATE INDEX "AccionMejora_creadoPorId_idx" ON "AccionMejora"("creadoPorId");
-- CreateIndex
CREATE INDEX "AccionMejora_validadaPorId_idx" ON "AccionMejora"("validadaPorId");
-- CreateIndex
CREATE INDEX "AccionMejora_tramiteId_idx" ON "AccionMejora"("tramiteId");
-- CreateIndex
CREATE INDEX "Bitacora_usuarioId_idx" ON "Bitacora"("usuarioId");
-- CreateIndex
CREATE INDEX "Evaluacion_comentarioRevisadoPorId_idx" ON "Evaluacion"("comentarioRevisadoPorId");
-- CreateIndex
CREATE INDEX "Usuario_dependenciaId_idx" ON "Usuario"("dependenciaId");
