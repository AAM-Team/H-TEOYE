/**
 * Genera seed-cuentas.sql con las cuentas de demostración del panel, para cargarlas en AWS Amplify.
 *
 * El archivo contiene hashes de contraseñas, así que está en .gitignore: NUNCA se sube a Git. Las contraseñas se
 * leen de variables de entorno y no se imprimen ni se guardan en ningún otro lado. El hash es bcrypt con costo 10,
 * el mismo algoritmo con el que el panel valida el inicio de sesión (src/app/panel/login/acciones.ts).
 *
 *   # Una contraseña para todas las cuentas:
 *   SEED_CUENTAS_PASSWORD='…' npm run db:cuentas-sql
 *   # O una por cuenta (JSON {correo: contraseña}); las que falten usan SEED_CUENTAS_PASSWORD si existe:
 *   SEED_CUENTAS_JSON='{"coordinacion@hteoye.example":"…"}' npm run db:cuentas-sql
 *
 * Contraseñas de 12 caracteres o más. Después se carga sólo cuando lo decidas:
 *   aws amplifygen3 backend seed --env preview --file seed-cuentas.sql
 * Sólo crea las cuentas que no existen (ON CONFLICT DO NOTHING): nunca cambia la contraseña de una cuenta existente.
 */
import bcrypt from "bcryptjs";
import { chmodSync, writeFileSync } from "node:fs";
import { USUARIOS_DEMO } from "../prisma/demo/usuarios";

const MINIMO = 12;
const comun = process.env.SEED_CUENTAS_PASSWORD;
let porCuenta: Record<string, string> = {};
try {
  porCuenta = process.env.SEED_CUENTAS_JSON ? (JSON.parse(process.env.SEED_CUENTAS_JSON) as Record<string, string>) : {};
} catch {
  console.error("✘ SEED_CUENTAS_JSON no es un JSON válido.");
  process.exit(1);
}

const sql = (s: string) => `'${s.replace(/'/g, "''")}'`;
const faltan: string[] = [];
const sentencias: string[] = [];
for (const u of USUARIOS_DEMO) {
  const password = porCuenta[u.email] ?? comun;
  if (!password || password.length < MINIMO) {
    faltan.push(u.email);
    continue;
  }
  const hash = bcrypt.hashSync(password, 10);
  const dependencia = u.dependencia ? `(SELECT "id" FROM "Dependencia" WHERE "slug" = ${sql(u.dependencia)})` : "NULL";
  sentencias.push(`INSERT INTO "Usuario" ("id", "email", "nombre", "passwordHash", "rol", "dependenciaId", "activo", "updatedAt")
VALUES (${sql(`cuenta-${u.email.split("@")[0]}`)}, ${sql(u.email)}, ${sql(u.nombre)}, ${sql(hash)}, ${sql(u.rol)}::"Rol", ${dependencia}, true, CURRENT_TIMESTAMP)
ON CONFLICT ("email") DO NOTHING;`);
}
if (faltan.length) {
  console.error(`✘ Falta una contraseña de ${MINIMO}+ caracteres para: ${faltan.join(", ")}\n  Define SEED_CUENTAS_PASSWORD (para todas) o SEED_CUENTAS_JSON. No se escribió nada.`);
  process.exit(1);
}
writeFileSync(
  "seed-cuentas.sql",
  `-- Cuentas de demostración del panel (generado con npm run db:cuentas-sql). CONTIENE HASHES: no se sube a Git.\n-- Sólo crea las cuentas que no existen. Cargar con: aws amplifygen3 backend seed --env preview --file seed-cuentas.sql\n\n${sentencias.join("\n\n")}\n`,
);
chmodSync("seed-cuentas.sql", 0o600);
console.log(`✔ seed-cuentas.sql escrito con ${sentencias.length} cuentas (permisos 600). No se imprimió ninguna contraseña.`);
