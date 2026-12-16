# H-TEOYE — Tu voz mejora Hermosillo

Plataforma ciudadana para evaluar la calidad de la atención en los trámites municipales de Hermosillo, Sonora,
y para consultarlos con un asistente que sólo usa información oficial. Nació en el **Hackathon de Innovación por
la Transparencia y Anticorrupción** del Ayuntamiento de Hermosillo (reto «Evaluación de la calidad en la atención
ciudadana»).

**Sitio:** <https://h-teoye.amplify.app> (AWS Amplify, producción) · vista previa: <https://preview-3i5o--h-teoye.amplify.app>.
Ambos tienen **datos demostrativos** marcados como tales.

**Presentación:** <https://wfj6lcz2yhbcq4a4u6m6ol6xzy0ywwns.lambda-url.us-east-2.on.aws/#/1>

> H-TEOYE es un proyecto ciudadano independiente: no es un servicio oficial del Ayuntamiento. Las cifras pueden
> incluir datos demostrativos, siempre marcados como tales. El logotipo del H. Ayuntamiento (`public/marca/`) se
> muestra con permiso del hackathon.

## Contenido

- [Qué hace](#qué-hace)
- [Tecnologías y estructura](#tecnologías-y-estructura)
- [Ejecutarlo en tu computadora](#ejecutarlo-en-tu-computadora)
- [Variables de entorno](#variables-de-entorno)
- [Scripts](#scripts)
- [Despliegue en AWS Amplify](#despliegue-en-aws-amplify)
- [Base de datos y migraciones](#base-de-datos-y-migraciones)
- [Funciones principales](#funciones-principales)
- [Seguridad y privacidad](#seguridad-y-privacidad)
- [Calidad: pruebas, CI y examen del asistente](#calidad-pruebas-ci-y-examen-del-asistente)
- [Flujo de trabajo con Git](#flujo-de-trabajo-con-git)

## Qué hace

**Portal ciudadano** (sin cuenta)

- **Encuesta de atención** para cualquiera de los **197 trámites** de **21 dependencias** del
  [Portal de Trámites del Ayuntamiento](https://tramites.hermosillo.gob.mx/): folio obligatorio (una evaluación
  por folio), modalidad (presencial, en línea o teléfono), 5 calificaciones y, opcionalmente, problemas, pago no
  oficial y comentario.
- **Resultados públicos** por dependencia y trámite (sólo agregados; los grupos con menos de 5 evaluaciones no se
  desglosan) y **datos abiertos** en CSV y JSON, anonimizados.
- **Mejoras publicadas**: acciones que las dependencias registran y validan.
- **Asistente «Sol»**: responde requisitos, costos, horarios, teléfonos, dónde se hace y el fundamento legal de
  cada trámite, tal como los publica el portal oficial, y comprueba cada cifra antes de mostrarla. Entiende faltas
  de ortografía y formas de hablar de Sonora, pide aclarar cuando la pregunta es ambigua, acepta voz y fotos o PDF,
  y canaliza cobros indebidos a [Denuncias Hermosillo](https://denuncias.hermosillo.gob.mx/).
- **Mis trámites**: lista de trámites con checklist de requisitos guardada sólo en el teléfono, para compartir por
  WhatsApp o imprimir. Funciona sin conexión cuando la app está instalada.
- **App instalable** (PWA) en Android y iPhone.

**Panel institucional** (`/panel`, con cuenta y roles)

- Tablero de prioridades, evaluaciones con folio, moderación de comentarios, acciones de mejora, códigos QR para
  ventanilla, bitácora y, para la coordinación, la vista del asistente (datos faltantes en el catálogo, consultas
  sin respuesta y valoraciones «¿Te sirvió?»).

## Tecnologías y estructura

Next.js 16 (App Router) · TypeScript · Tailwind CSS 4 · shadcn/ui · PostgreSQL 16 · Prisma 6 · Zod 4 · Vitest ·
Playwright + axe · Gemini (IA del asistente; Amazon Bedrock preparado) · AWS Amplify Gen 3 (hosting y base de
datos administrada).

```
src/app/            Rutas: portal ciudadano ((portal)/), panel (panel/), API (api/)
src/components/     Interfaz: asistente, encuesta, resultados, panel, Mis trámites
src/lib/            Lógica: asistente/ (Sol), catalogo/, consultas/, db/, red/, validaciones/
prisma/             Esquema, migraciones (fuente), seed e importador del catálogo
migrations/         Migraciones para Amplify, generadas desde prisma/ (npm run db:amplify)
data/               Tablas editables: otros niveles de gobierno, corpus legal
scripts/            Extracción del catálogo, verificaciones, examen y pruebas en navegador
tests/              Pruebas unitarias y de componentes
docs/               Documentación técnica (ver abajo)
amplify.jsonc       Configuración de AWS Amplify
```

Documentación: [despliegue en Amplify](docs/DESPLIEGUE-AMPLIFY.md) · [arquitectura](docs/ARQUITECTURA.md) · [asistente Sol](docs/ASISTENTE.md) ·
[catálogo](docs/CATALOGO.md) · [corpus legal](docs/CORPUS-LEGAL.md) · [laboratorio y examen](docs/LABORATORIO.md) ·
[entorno local](docs/ENTORNO.md) · [bitácora de fases](docs/FASES.md) · [contexto y fuentes](docs/CONTEXTO.md).

## Ejecutarlo en tu computadora

Requisitos: **Node.js 22 o superior** y **PostgreSQL 16** (con Docker o con el PostgreSQL integrado del proyecto).

```bash
git clone https://github.com/AAM-Team/H-TEOYE.git
cd H-TEOYE
cp .env.example .env            # en Windows: copy .env.example .env
npm install                     # también genera el cliente de Prisma

# PostgreSQL integrado (sin Docker). Cambia linux-x64 por windows-x64, darwin-arm64, etc.
npm install --prefix .local/postgres-runtime --no-save --package-lock=false @embedded-postgres/linux-x64@16.15.0-beta.19
npm run db:local

npm run db:deploy               # crea las tablas
npm run db:seed                 # catálogo, cuentas demo y evaluaciones demostrativas
npm run dev                     # http://localhost:3000
```

- **Con Docker** en lugar del PostgreSQL integrado: `docker compose up -d db` y en `.env`
  `DATABASE_URL="postgresql://postgres:postgres@localhost:5433/h_teoye?schema=public"`.
- Después de reiniciar la computadora, ejecuta `npm run db:local` antes de `npm run dev`. Se detiene con
  `npm run db:local:stop`. Los datos quedan en `.local/postgres-data` (fuera de Git).
- Para probar desde otro dispositivo en la misma red: `npm run build` y `npm run preview:lan`, y abre
  `http://<IP-de-tu-computadora>:3001`.
- Guía detallada para Linux: [`docs/ENTORNO.md`](docs/ENTORNO.md).

## Variables de entorno

En local van en `.env` (y los secretos en `.env.local`); **nunca se suben a Git**. En Amplify se guardan con
`aws amplifygen3 var set` (los secretos con `--secret`).

| Variable | Obligatoria | Para qué |
|---|---|---|
| `DATABASE_URL` | Sólo fuera de Amplify | Conexión a PostgreSQL local, de CI o Docker. En Amplify no existe: la conexión la da la plataforma |
| `GEMINI_API_KEY` | Para la IA | Clave de Gemini ([Google AI Studio](https://aistudio.google.com/apikey)). Sin ella Sol responde desde las fichas, sin IA, y se ocultan voz transcrita y archivos |
| `LIMITE_SAL` | En producción | Sal secreta (≥ 16 caracteres) de los límites de uso. `node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"` |
| `SALT_DISOCIACION` | En producción | Sal de los identificadores anónimos de los datos abiertos |
| `SEED_PASSWORD` | Para cuentas demo | Contraseña de las cuentas del panel que crea `npm run db:seed` |
| `SEED_DEMO` | No | `"false"` para no generar evaluaciones demostrativas |
| `SITIO_URL` | No | Dominio de los códigos QR (por omisión, `https://h-teoye.amplify.app`) |
| `IP_CABECERA_CONFIABLE` | Según la plataforma | De dónde se lee la IP para los límites de uso: `x-real-ip` (por omisión), `x-forwarded-for:N`, otra cabecera o `ninguna`. **En Amplify: `cloudfront-viewer-address`.** `IP_DIAGNOSTICO=1` escribe en el registro qué cabeceras llegan (sin valores) para elegirla |
| `ASISTENTE_VOZ`, `ASISTENTE_ARCHIVOS` | No | Encendidos por omisión; `"0"` los apaga. `ASISTENTE_ARCHIVOS_MB` fija el tamaño máximo (5) |
| `ASISTENTE_PROVEEDOR` | No | `gemini` (por omisión), `bedrock` (preparado, con `ASISTENTE_BEDROCK_MODELO` y `AWS_REGION`) o `simulado` |
| `ASISTENTE_LIMITE_DIARIO` | No | Respuestas del asistente por día en todo el sitio (1500) |
| `ASISTENTE_DESACTIVADO` | No | `"1"` apaga el asistente sin volver a desplegar |
| `ASISTENTE_ORIGENES_PERMITIDOS` | No | Orígenes extra que pueden llamar a la API del asistente |
| `ASISTENTE_LAB` | No | `"1"` abre `/laboratorio`, sólo fuera de producción |

## Scripts

| Script | Qué hace |
|---|---|
| `npm run dev` · `build` · `start` | Desarrollo, compilación y servidor de producción |
| `npm run typecheck` · `lint` · `test` | Tipos, ESLint y pruebas (Vitest) |
| `npm run db:local` · `db:local:stop` | Inicia o detiene el PostgreSQL integrado |
| `npm run db:deploy` · `db:migrate` · `db:seed` · `db:reset` · `db:studio` | Migraciones de Prisma (local), datos iniciales, reinicio (borra la base local) y explorador |
| `npm run db:amplify` | Genera `migrations/` para Amplify desde `prisma/migrations` |
| `npm run db:seed-sql` · `db:cuentas-sql` | Genera `seed.sql` (datos demostrativos para preview) y, con contraseñas por variable de entorno, `seed-cuentas.sql` (fuera de Git) |
| `npm run db:catalogo` · `verificar:catalogo` | Importa el catálogo a la base (idempotente) y comprueba que los 197 trámites se pueden evaluar |
| `npm run asistente:extraer` · `asistente:indexar` | Descarga el catálogo del portal oficial y recalcula los embeddings |
| `npm run verificar:corpus-legal` | Comprueba los documentos legales oficiales y lista las normas sin copia oficial |
| `npm run asistente:examen` · `chat` · `ataques` · `carga` | Laboratorio de Sol en la terminal ([`docs/LABORATORIO.md`](docs/LABORATORIO.md)) |
| `npm run revision:inicio` · `asistente` · `mis-tramites` · `voz-archivos` · `visual` | Pruebas en navegador real (Playwright + axe) con el sitio en marcha |

## Despliegue en AWS Amplify

El sitio y su base de datos PostgreSQL viven en **AWS Amplify Gen 3** (región `us-east-2`). `amplify.jsonc` define
la compilación (`npx @aws-amplifygen3/adapter-nextjs`) y el backend (la base de datos).

Requisitos: AWS CLI v2 reciente y credenciales (`aws login`). Comprueba con `aws amplifygen3 app list`.

```bash
# Secretos del entorno (una vez por entorno; el valor entra por la entrada estándar, nunca en la línea de comandos)
printf %s "$GEMINI_API_KEY" | aws amplifygen3 var set GEMINI_API_KEY --secret -e preview
printf %s "$LIMITE_SAL"     | aws amplifygen3 var set LIMITE_SAL --secret -e preview
printf %s "$SALT_DISOCIACION" | aws amplifygen3 var set SALT_DISOCIACION --secret -e preview

# Desplegar a la vista previa (por omisión): sube el código, aplica migrations/ y compila
aws amplifygen3 deploy

# Producción, cuando la vista previa esté revisada
aws amplifygen3 deploy -e production
```

- Cada despliegue **aplica `migrations/` antes de compilar**. Si cambias `prisma/schema.prisma`: crea la migración
  con `npm run db:migrate`, genera la copia para Amplify con `npm run db:amplify` y despliega. Nunca edites una
  migración ya desplegada.
- Cada entorno (`preview`, `production`) tiene **su propia base de datos**. El catálogo (dependencias, trámites y
  alias) llega con una migración en cada despliegue. Los datos demostrativos (`seed.sql`) **no** los carga el
  despliegue: se cargan a mano con `aws amplifygen3 backend seed --env <entorno> --file seed.sql` (necesita
  `psql` 16 o Docker). Hoy están en preview y en producción; hay que quitarlos de producción antes del uso real.
- **`IP_CABECERA_CONFIABLE=cloudfront-viewer-address` es obligatoria en Amplify** (no envía `x-real-ip`).
- Procedimiento completo, verificación con consultas, cuentas del panel y producción:
  [`docs/DESPLIEGUE-AMPLIFY.md`](docs/DESPLIEGUE-AMPLIFY.md).
- Estado y registros: `aws amplifygen3 app get --app h-teoye`, `aws amplifygen3 deployment list` y
  `aws amplifygen3 logs get`. Consola: Amplify en la región `us-east-2`.

**Docker** (servidor propio): `docker compose up -d --build` levanta PostgreSQL y la app en
<http://localhost:3000>; aplica las migraciones y el seed con `DATABASE_URL` apuntando al puerto 5433.

## Base de datos y migraciones

- **Prisma es la fuente del esquema** (`prisma/schema.prisma` y `prisma/migrations/`). En local, CI y Docker se
  aplica con `prisma migrate deploy`.
- **Amplify aplica `migrations/`**, una copia generada (`npm run db:amplify`) con el formato que pide la plataforma.
  Una prueba (`tests/catalogo/migraciones-amplify.test.ts`) falla si las dos carpetas no coinciden.
- **Conexión** (`src/lib/db/adaptador.ts`): en Amplify se usa `@aws-amplifygen3/db-js`, que entra por el relay de
  la base con un token de AWS Sign-In renovado para cada conexión (no hay contraseña guardada); en los demás
  lugares, `DATABASE_URL`.
- **Sin acceso desde el navegador**: todas las tablas tienen RLS activado y ningún permiso para la API pública de
  Amplify. Sólo el servidor de la app las lee y escribe.

## Funciones principales

**Encuesta.** `/dependencias` → dependencia → trámite → encuesta. Enlace estable por clave:
`/evaluar/clave/HMO-00061` (lo usan los QR, las fichas y Sol; `?pago=si` deja marcada la pregunta del pago no
oficial). Las claves anteriores de los 25 trámites originales redirigen a su clave HMO. El folio nunca se publica.

**Asistente Sol.** Responde directo desde la ficha oficial cuando la pregunta es clara (sin IA) y usa IA sólo para
elegir el trámite o redactar con esa ficha; toda cifra pasa por una verificación y se quita si no está en la ficha.
Se abstiene en lugar de adivinar, deriva los trámites federales y estatales a su dependencia, y muestra el
fundamento legal con enlaces a documentos oficiales verificados. Detalle en [`docs/ASISTENTE.md`](docs/ASISTENTE.md)
y, para el público, en `/como-responde-sol`.

**Catálogo.** Los 197 trámites salen de `src/lib/asistente/tramites-hermosillo.json`, extraído del portal oficial.
El importador es idempotente, nunca borra evaluaciones y desactiva (no elimina) un trámite que desaparece.
`.github/workflows/catalogo.yml` revisa el portal cada día y abre un PR con los cambios ([`docs/CATALOGO.md`](docs/CATALOGO.md)).

**Códigos QR.** `/panel/qr`: un QR por trámite en PNG, SVG o cartel tamaño carta; siempre apuntan al sitio publicado.

**Datos abiertos.** `/resultados/csv` y `/api/datos-abiertos/evaluaciones` (JSON con diccionario, `?formato=csv`):
sin folios ni IP, fecha al día, comentarios sólo aprobados. Filtros: `dependencia`, `tramite`, `incluir_demo`.

**Cuentas de demostración del panel.** `npm run db:seed` las crea sólo si `SEED_PASSWORD` está definida:
`coordinacion@hteoye.example` (coordinación general) y responsables y enlaces de Agua, Tránsito y Tesorería.
Cambia la contraseña o elimínalas antes de un uso real.

## Seguridad y privacidad

- CSP sin orígenes externos, HSTS, `X-Frame-Options: DENY`, COOP/CORP; `Permissions-Policy` por petición
  (`src/proxy.ts`). Amplify agrega su firewall administrado (AWS WAF).
- Límites de uso compartidos en PostgreSQL (sólo hashes con `LIMITE_SAL`, nunca IP) para el asistente, la
  encuesta y el inicio de sesión del panel. La IP se lee sólo en `src/lib/red/ip-cliente.ts`.
- Sol tacha datos personales antes de enviar texto a la IA, resiste instrucciones inyectadas, modera voz y
  archivos, y no guarda conversaciones, audio ni archivos. «Mis trámites» vive sólo en el dispositivo.
- Secretos sólo como variables de entorno (en Amplify, secretos con `--secret`); `.env*` está en `.gitignore`.

## Calidad: pruebas, CI y examen del asistente

- `npm test`: más de 300 pruebas unitarias y de componentes.
- `.github/workflows/ci.yml` (cada push a `main` y cada PR, y a mano): migraciones, catálogo dos veces (la
  segunda no cambia nada), typecheck, lint, pruebas, compilación, rutas de evaluación y pruebas en navegador.
- Examen de Sol (129 preguntas, partición 70/30 fija): en la partición de prueba, top-1 85 % sin IA y 96 % con IA,
  100 % de abstención correcta y 0 cifras sin respaldo ([`docs/ASISTENTE.md`](docs/ASISTENTE.md)).

## Flujo de trabajo con Git

1. Rama propia: `git switch -c feature/<descripcion>`.
2. Antes de subir: `npm run typecheck`, `npm run lint` y `npm test`.
3. PR hacia `main`; la CI debe pasar.
4. Después de fusionar, despliega con `aws amplifygen3 deploy` (o conecta el repositorio con
   `aws amplifygen3 app edit --git . --git-branch main` para desplegar en cada push).
5. Después de hacer pull: `npm install` y `npm run db:deploy` por si llegaron paquetes o migraciones.
