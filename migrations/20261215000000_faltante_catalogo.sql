-- Generado desde prisma/migrations/20261215000000_faltante_catalogo con npm run db:amplify. No lo edites a mano.
-- Avisos anónimos de datos que el catálogo no publica (asistente «Sol»).
-- Sólo agrega una tabla: contador por trámite, campo y día, sin texto libre ni datos de quien avisa.

-- CreateTable
CREATE TABLE "FaltanteCatalogo" (
    "claveTramite" TEXT NOT NULL,
    "campo" TEXT NOT NULL,
    "dia" DATE NOT NULL,
    "conteo" INTEGER NOT NULL DEFAULT 1,

    CONSTRAINT "FaltanteCatalogo_pkey" PRIMARY KEY ("claveTramite","campo","dia")
);

-- CreateIndex
CREATE INDEX "FaltanteCatalogo_dia_idx" ON "FaltanteCatalogo"("dia");
