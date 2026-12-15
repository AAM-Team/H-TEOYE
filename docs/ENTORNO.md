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

## PostgreSQL sin Docker

`npm run db:local` funciona en Windows, Linux y macOS con el motor integrado del sistema correspondiente:

```bash
npm install --prefix .local/postgres-runtime --no-save --package-lock=false @embedded-postgres/linux-x64@16.15.0-beta.19
npm run db:local          # crea el clúster la primera vez, arranca y crea la base
npm run db:deploy
npm run db:seed
npm run db:local:stop     # detener
```

Después de reiniciar el equipo hay que volver a ejecutar `npm run db:local`. Todo queda en `.local/`, que Git ignora.

## Revisión visual y de accesibilidad

Playwright y axe-core están como dependencias de desarrollo. El navegador se descarga una vez, en el usuario
(`~/.cache/ms-playwright`, sin permisos de administrador):

```bash
npx playwright install chromium
npm run build && npm start                       # en otra terminal
npm run revision:visual                          # o: -- --sitio http://localhost:3005 --estricto
```

Revisa 23 páginas (16 públicas y 7 del panel, con la cuenta demo de coordinación si existe `SEED_PASSWORD`) en
móvil (390 × 844) y escritorio (1280 × 800): reglas WCAG 2.1 A y AA de axe, desplazamiento horizontal, errores
de consola y respuestas 4xx/5xx. Deja las capturas y `reporte.json` en `.local/capturas/` (ignorado por Git).

## Línea base (antes de cambiar código, rama `main` en `2305702`)

| Comando | Resultado |
|---|---|
| `npm run db:deploy` | 5 migraciones aplicadas |
| `npm run db:seed` | 5 dependencias, 25 trámites, 5 cuentas demo, 4 acciones, 607 evaluaciones demo |
| `npm run typecheck` | ✅ |
| `npm run lint` | ❌ falla antes de revisar (corregido después en `fix(lint)`): `eslint.config.mjs` importa `eslint-config-next/core-web-vitals` (formato de la versión 16), pero `package.json` instala `eslint-config-next@15.5.29` |
| `npm test` | ✅ 3 archivos, 25 pruebas |
| `npm run build` | ✅ con un aviso: falta `metadataBase` |
| `npm ci` | 11 vulnerabilidades reportadas por `npm audit` (6 moderadas, 4 altas, 1 crítica), sin revisar |
