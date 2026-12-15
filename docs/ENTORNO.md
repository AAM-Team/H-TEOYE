# Entorno de desarrollo

Registro de cómo se preparó el entorno local y de cómo repetirlo. Complementa el README.

## Equipo verificado

| Elemento | Valor |
|---|---|
| Sistema | Linux Mint 22.3 (base Ubuntu 24.04), x86_64 |
| Shell | bash |
| Git | 2.43.0 |
| Node.js | 22.24.0 (LTS), instalado con [fnm](https://github.com/Schniz/fnm) en el usuario |
| npm | 10.9.9 |
| PostgreSQL | 16.15, motor integrado `@embedded-postgres/linux-x64` en `.local/` (sin Docker ni permisos de administrador) |

## Node.js con fnm (Linux y macOS)

```bash
curl -fsSL https://fnm.vercel.app/install | bash   # agrega fnm a ~/.bashrc
source ~/.bashrc
fnm install 22 && fnm default 22
node -v && npm -v
```

En Windows: `winget install OpenJS.NodeJS.LTS`.

## Dependencias

```bash
npm ci        # usa package-lock.json; también ejecuta prisma generate
```

Se usa npm, no pnpm, aunque el repositorio también tenga `pnpm-lock.yaml`.

## Variables de entorno

- `.env` se copia de `.env.example` (`DATABASE_URL` apunta a `hteoye:hteoye@localhost:5432/hteoye`).
- `.env.local` guarda los secretos: `GEMINI_API_KEY` y `LIMITE_SAL` (32 bytes aleatorios en hexadecimal).
  Tiene permisos `600` y Git lo ignora (regla `.env*` de `.gitignore`). Nunca se imprime ni se sube.

## PostgreSQL sin Docker en Linux

`npm run db:local` sólo funciona en Windows (busca `pg_ctl.exe`). En Linux se usan los mismos binarios
integrados a mano:

```bash
npm install --prefix .local/postgres-runtime --no-save --package-lock=false @embedded-postgres/linux-x64@16.15.0-beta.19
BIN=.local/postgres-runtime/node_modules/@embedded-postgres/linux-x64/native/bin

# Sólo la primera vez: crea el clúster con el usuario y contraseña de DATABASE_URL
umask 077; printf 'hteoye\n' > .local/pwfile
$BIN/initdb -D .local/postgres-data -U hteoye --pwfile .local/pwfile --auth=scram-sha-256 --encoding=UTF8 --locale=C
rm .local/pwfile

# Arrancar (después de cada reinicio del equipo) y detener
$BIN/pg_ctl -D .local/postgres-data -l .local/postgres.log -o "-h 127.0.0.1 -p 5432" -w start
$BIN/pg_ctl -D .local/postgres-data -m fast -w stop
```

La base `hteoye` se crea una vez (por ejemplo con un cliente `pg` de Node); después:

```bash
npm run db:deploy
npm run db:seed
```

Todo queda en `.local/`, que Git ignora.

## Línea base (antes de cambiar código, rama `main` en `2305702`)

| Comando | Resultado |
|---|---|
| `npm run db:deploy` | 5 migraciones aplicadas |
| `npm run db:seed` | 5 dependencias, 25 trámites, 5 cuentas demo, 4 acciones, 607 evaluaciones demo |
| `npm run typecheck` | ✅ |
| `npm run lint` | ❌ falla antes de revisar: `eslint.config.mjs` importa `eslint-config-next/core-web-vitals` (formato de la versión 16), pero `package.json` instala `eslint-config-next@15.5.29` |
| `npm test` | ✅ 3 archivos, 25 pruebas |
| `npm run build` | ✅ con un aviso: falta `metadataBase` |
| `npm ci` | 11 vulnerabilidades reportadas por `npm audit` (6 moderadas, 4 altas, 1 crítica), sin revisar |
