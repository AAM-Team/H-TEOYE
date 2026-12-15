# Despliegue en AWS Amplify

H-TEOYE corre en **AWS Amplify Gen 3** (región `us-east-2`): el sitio y una base de datos PostgreSQL administrada.
Cada entorno (`preview`, `production`) tiene **su propia base de datos**; ningún comando copia datos de uno a otro.

> **Estado actual (2026-12-15):** por decisión del equipo, `production` (<https://h-teoye.amplify.app>) también tiene
> los datos demostrativos y las cuentas del panel, para mostrar todas las funciones. Todo lo demostrativo lleva
> `esDemo = true` y el sitio lo marca. **Antes de recibir evaluaciones reales hay que quitarlo** (ver «Quitar los datos
> demostrativos de producción») y cambiar las contraseñas de las cuentas.

## Qué llega a cada base y cómo

| Qué | Cómo llega | Cuándo | Preview | Producción |
|---|---|---|---|---|
| Tablas, índices y RLS | `migrations/` | En **cada despliegue** (automático) | Sí | Sí |
| Dependencias, trámites y alias de claves anteriores (21 · 197 · 26) | Migración `datos_catalogo` | En cada despliegue | Sí | Sí |
| Evaluaciones y acciones de mejora **demostrativas** | `seed.sql` | A mano, `backend seed` | Sí | Sí, por ahora (quitar antes del uso real) |
| Cuentas del panel | `seed-cuentas.sql` (local, fuera de Git) | A mano, cuando se decida | Sí | Sí, por ahora (cambiar contraseñas) |

Amplify **nunca ejecuta `seed.sql`** al desplegar (sólo aplica migraciones). Por eso lo que toda base necesita, como el
catálogo, va en una migración, y lo que sólo es demostración va en el seed.

## Primer despliegue

```bash
aws amplifygen3 app list                      # comprueba credenciales (aws login si hace falta)
aws amplifygen3 create --name h-teoye         # crea la app a partir de amplify.jsonc

# Secretos del entorno: el valor entra por la entrada estándar, nunca en la línea de comandos
printf %s "$GEMINI_API_KEY"    | aws amplifygen3 var set GEMINI_API_KEY --secret -e preview
printf %s "$LIMITE_SAL"        | aws amplifygen3 var set LIMITE_SAL --secret -e preview
printf %s "$SALT_DISOCIACION"  | aws amplifygen3 var set SALT_DISOCIACION --secret -e preview
aws amplifygen3 var set IP_CABECERA_CONFIABLE cloudfront-viewer-address -e preview

aws amplifygen3 deploy                        # a preview (por omisión); imprime la URL
```

**`IP_CABECERA_CONFIABLE` es obligatoria en Amplify.** Amplify no envía `x-real-ip` (el valor por omisión en
producción); sin esta variable todas las personas compartirían un solo cupo de uso y el límite diario del asistente
se agotaría con muy pocas visitas. `cloudfront-viewer-address` la escribe CloudFront y el cliente no puede falsificarla.
Para comprobarlo en un entorno nuevo, pon `IP_DIAGNOSTICO=1`, haz una petición y busca en
`aws amplifygen3 logs get --env <entorno>` la línea `[red] IP resuelta … sí` (no imprime la IP); luego quita la variable.

## Recargar los datos de preview

Hace falta un `psql` 16 o superior: con Docker o Finch en marcha el CLI lo trae solo; si no, instala
`postgresql-client-16` y pásalo con `--psql <ruta>` (o `AWS_AMPLIFY_PSQL_BIN`). Sin `sudo` se puede obtener así:
`apt-get download postgresql-client-16 libpq5`, `dpkg -x` de los dos paquetes a una carpeta y un script que
exporte `LD_LIBRARY_PATH` hacia esa carpeta antes de llamar a `psql`.

```bash
export PSQL=/ruta/a/psql16        # omite --psql si usas Docker

# 1. Comprueba el entorno antes de escribir: debe decir preview
aws amplifygen3 env get --env preview

# 2. Carga (idempotente: repetirla no duplica nada)
aws amplifygen3 backend seed --env preview --file seed.sql --psql $PSQL

# 3. NO te fíes del mensaje «Applied seed.sql»: verifica con consultas
aws amplifygen3 db query --env preview --psql $PSQL \
  'select (select count(*) from "Dependencia") dependencias, (select count(*) from "Tramite") tramites,
          (select count(*) from "Evaluacion") evaluaciones, (select count(*) filter (where "esDemo") from "Evaluacion") demo,
          (select count(*) from "AccionMejora") acciones'
```

Resultado esperado: 21 dependencias · 197 trámites · 2 815 evaluaciones (todas `esDemo`) · 49 acciones.

**Empezar de cero** (por ejemplo si cambió el generador): `seed.sql` no reemplaza filas, así que primero se borran
**sólo las demostrativas** y se vuelve a cargar. Es seguro en `preview` porque no hay evaluaciones reales; revisa que
`select count(*) from "Evaluacion" where not "esDemo"` dé 0 antes.

```bash
aws amplifygen3 db query --env preview --psql $PSQL 'delete from "Evaluacion" where "esDemo"'
aws amplifygen3 db query --env preview --psql $PSQL 'delete from "AccionMejora" where "esDemo"'
aws amplifygen3 backend seed --env preview --file seed.sql --psql $PSQL
```

`seed.sql` se genera con `npm run db:seed-sql` (determinista; una prueba falla si está desactualizado). Contiene:
evaluaciones para los 197 trámites (23 con menos de 5 a propósito, para ver «Aún no hay suficientes evaluaciones»),
una tendencia de mejora por dependencia para que la gráfica de evolución no sea plana, y 49 acciones de mejora de
ejemplo en los cuatro estados (33 publicadas). Todo con `esDemo = true` y folios `DEMO-…`; el sitio lo marca como
«Datos demostrativos» o «Ejemplo demostrativo».

El autor de las acciones es una **cuenta de marcador sin acceso** (`demo-sin-acceso@hteoye.example`): inactiva y con un
valor que no es un hash de contraseña, así que nadie puede iniciar sesión con ella. No es una cuenta del panel.

## Cuentas del panel

`seed-cuentas.sql` contiene hashes de contraseñas, por eso está en `.gitignore` y **nunca se sube**. Se genera en tu
computadora con el mismo algoritmo con que el panel valida el inicio de sesión (bcrypt, costo 10):

```bash
SEED_CUENTAS_PASSWORD='…12 o más caracteres…' npm run db:cuentas-sql      # una contraseña para todas
SEED_CUENTAS_JSON='{"coordinacion@hteoye.example":"…"}' npm run db:cuentas-sql   # o una por cuenta
aws amplifygen3 backend seed --env preview --file seed-cuentas.sql --psql $PSQL   # sólo cuando lo decidas
```

Las contraseñas se leen de variables de entorno: no se imprimen ni se guardan. Sólo se crean las cuentas que no
existen (nunca cambia la de una existente). En producción usa contraseñas distintas y crea sólo las cuentas reales.

## Migraciones

- **Prisma es la fuente** (`prisma/migrations/`). `npm run db:amplify` genera la copia `migrations/` con el formato de
  Amplify; una prueba falla si no coinciden. Nunca edites una migración ya desplegada: crea otra.
- Los datos del catálogo van en la migración `datos_catalogo`, idempotente y por clave natural (slug y clave HMO): no
  duplica ni cambia los ids ni las evaluaciones de una base que ya los tenga. Las actualizaciones posteriores del
  catálogo (el PR diario) se aplican con `npm run db:catalogo`.
- **Producción:** una migración que borra o reescribe datos se aplica sin avisar; revisa cada una antes de
  `deploy -e production` y toma antes un respaldo (`aws amplifygen3 db dump --env production`).

## Lint de seguridad (`aws amplifygen3 db lint --env preview`)

Resultado del 2026-12-15: **sin hallazgos de RLS** (activo en todas las tablas).

- `unindexed_foreign_keys` (6): corregidos con la migración `indices_llaves_foraneas`.
- `no_api_grant` (13): **intencional, no se corrige.** Significa que ni `anon` ni `authenticated` pueden tocar la tabla por
  la API de datos de Amplify. H-TEOYE no usa esa API (el servidor se conecta como dueño de las tablas), así que dar
  permisos para silenciar el aviso sólo ampliaría la exposición.
- `plpgsql_check` no instalado: no hay funciones propias que revisar.

## Producción

Desplegada el 2026-12-15 en <https://h-teoye.amplify.app>. Sus secretos `LIMITE_SAL` y `SALT_DISOCIACION` son
distintos a los de `preview` (generados al azar); la clave de Gemini es la misma.

```bash
printf %s "$GEMINI_API_KEY"   | aws amplifygen3 var set GEMINI_API_KEY --secret -e production
printf %s "$LIMITE_SAL"       | aws amplifygen3 var set LIMITE_SAL --secret -e production
printf %s "$SALT_DISOCIACION" | aws amplifygen3 var set SALT_DISOCIACION --secret -e production
aws amplifygen3 var set IP_CABECERA_CONFIABLE cloudfront-viewer-address -e production
aws amplifygen3 deploy -e production
```

Antes de una migración riesgosa, respaldo: `aws amplifygen3 db dump --env production --output-file <fuera-del-repo>`.

### Quitar los datos demostrativos de producción

Cuando la plataforma vaya a recibir evaluaciones reales. Sólo borra filas con `esDemo = true` y la cuenta de marcador;
no toca el catálogo ni evaluaciones reales.

```bash
aws amplifygen3 db query --env production 'delete from "Evaluacion" where "esDemo"'
aws amplifygen3 db query --env production 'delete from "AccionMejora" where "esDemo"'
aws amplifygen3 db query --env production 'delete from "Usuario" where email = '"'"'demo-sin-acceso@hteoye.example'"'"''
```

Las cuentas de demostración del panel se desactivan o se cambian sus contraseñas desde la base:
genera un `seed-cuentas.sql` nuevo con otra contraseña, borra antes las cuentas (`delete from "Sesion"` de esos
usuarios y luego `delete from "Usuario" where email like '%@hteoye.example'`) y vuelve a cargarlo, o crea cuentas
reales con correos reales.
