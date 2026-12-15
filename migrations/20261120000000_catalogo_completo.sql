-- Generado desde prisma/migrations/20261120000000_catalogo_completo con npm run db:amplify. No lo edites a mano.
-- Catálogo completo (196 trámites del Portal de Trámites).
-- Sólo agrega tablas: no modifica ni borra filas existentes.
-- AliasTramite: claves anteriores (p. ej. "agua-tarifa-social") que redirigen a la clave HMO actual.
-- AliasDependencia: slugs anteriores o alternativos de una dependencia.

-- CreateTable
CREATE TABLE "AliasTramite" (
    "clave" TEXT NOT NULL,
    "tramiteId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "AliasTramite_pkey" PRIMARY KEY ("clave")
);

-- CreateTable
CREATE TABLE "AliasDependencia" (
    "slug" TEXT NOT NULL,
    "dependenciaId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "AliasDependencia_pkey" PRIMARY KEY ("slug")
);

-- CreateIndex
CREATE INDEX "AliasTramite_tramiteId_idx" ON "AliasTramite"("tramiteId");

-- CreateIndex
CREATE INDEX "AliasDependencia_dependenciaId_idx" ON "AliasDependencia"("dependenciaId");

-- AddForeignKey
ALTER TABLE "AliasTramite" ADD CONSTRAINT "AliasTramite_tramiteId_fkey" FOREIGN KEY ("tramiteId") REFERENCES "Tramite"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AliasDependencia" ADD CONSTRAINT "AliasDependencia_dependenciaId_fkey" FOREIGN KEY ("dependenciaId") REFERENCES "Dependencia"("id") ON DELETE CASCADE ON UPDATE CASCADE;
