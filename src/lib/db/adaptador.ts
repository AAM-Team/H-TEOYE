import { PrismaPg } from "@prisma/adapter-pg";
import type { SqlDriverAdapterFactory } from "@prisma/driver-adapter-utils";

/**
 * Adaptador de Prisma según dónde corre el código (lo usan la app y los scripts de base de datos):
 *  - AWS Amplify (Gen 3): AMPLIFY_BACKEND_BRANCH_ARN (cada despliegue lo trae; un script lo recibe junto con
 *    AMPLIFY_DATABASE_HOST, _PORT y _NAME). Se conecta por el relay de la base administrada con un token de AWS
 *    Sign-In que `@aws-amplifygen3/db-js` renueva para cada conexión nueva: no hay contraseña guardada.
 *  - Cualquier otro lugar (local, CI, Docker): DATABASE_URL.
 * Prisma abre la conexión en la primera consulta, así que la configuración asíncrona de Amplify se resuelve ahí.
 */
export const enAmplify = (e: Record<string, string | undefined> = process.env) => Boolean(e.AMPLIFY_BACKEND_BRANCH_ARN || e.AMPLIFY_BACKEND_URL);

export function adaptadorPrisma(): SqlDriverAdapterFactory {
  if (enAmplify()) {
    const base = new PrismaPg({});
    return {
      provider: base.provider,
      adapterName: base.adapterName,
      async connect() {
        const { createDatabaseConnector } = await import("@aws-amplifygen3/db-js");
        return new PrismaPg(await createDatabaseConnector().pgConfig()).connect();
      },
    };
  }
  const connectionString = process.env.DATABASE_URL;
  if (!connectionString) throw new Error("Falta la variable de entorno DATABASE_URL. Copia .env.example a .env y ajústala.");
  return new PrismaPg({ connectionString });
}
