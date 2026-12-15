import "server-only";
import { PrismaClient } from "@prisma/client";
import { adaptadorPrisma } from "@/lib/db/adaptador";

/** Cliente de Prisma único por proceso. Dónde se conecta: src/lib/db/adaptador.ts. */
const globalParaPrisma = globalThis as unknown as { prisma?: PrismaClient };

export const prisma = globalParaPrisma.prisma ?? new PrismaClient({ adapter: adaptadorPrisma() });
if (process.env.NODE_ENV !== "production") globalParaPrisma.prisma = prisma;
