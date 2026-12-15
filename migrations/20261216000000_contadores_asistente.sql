-- Generado desde prisma/migrations/20261216000000_contadores_asistente con npm run db:amplify. No lo edites a mano.
-- Contadores anónimos del asistente «Sol» para la coordinación.
-- Sólo agrega dos tablas. Ninguna guarda texto de la conversación ni datos de quien pregunta:
-- un modo, una clave de trámite (o vacío), el día y un conteo.

-- «¿Te sirvió?»: sí/no por modo de respuesta, trámite citado (vacío si no hubo) y día.
-- CreateTable
CREATE TABLE "ValoracionAsistente" (
    "modo" TEXT NOT NULL,
    "claveTramite" TEXT NOT NULL DEFAULT '',
    "util" BOOLEAN NOT NULL,
    "dia" DATE NOT NULL,
    "conteo" INTEGER NOT NULL DEFAULT 1,
    CONSTRAINT "ValoracionAsistente_pkey" PRIMARY KEY ("modo","claveTramite","util","dia")
);
-- CreateIndex
CREATE INDEX "ValoracionAsistente_dia_idx" ON "ValoracionAsistente"("dia");

-- Consultas sin respuesta: modo (sin_resultados o fuera_de_ambito) y lo que más se parecía
-- (clave de trámite, «externo:<id>» de data/fuera-de-ambito.json, o vacío).
-- CreateTable
CREATE TABLE "ConsultaSinRespuesta" (
    "modo" TEXT NOT NULL,
    "sospechado" TEXT NOT NULL DEFAULT '',
    "dia" DATE NOT NULL,
    "conteo" INTEGER NOT NULL DEFAULT 1,
    CONSTRAINT "ConsultaSinRespuesta_pkey" PRIMARY KEY ("modo","sospechado","dia")
);
-- CreateIndex
CREATE INDEX "ConsultaSinRespuesta_dia_idx" ON "ConsultaSinRespuesta"("dia");
