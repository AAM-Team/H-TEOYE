# Catálogo de trámites

H-TEOYE usa un solo catálogo para todo: la encuesta, los resultados, los códigos QR, los datos abiertos y el
asistente «Sol». Son los trámites que publica el
[Portal de Trámites y Servicios del Ayuntamiento](https://tramites.hermosillo.gob.mx/) (197 en la extracción
del 2026-12-15, de 21 dependencias).

## Archivos

| Archivo | Qué contiene | Quién lo edita |
|---|---|---|
| `src/lib/asistente/tramites-hermosillo.json` | Catálogo extraído del portal (fuente única) | `npm run asistente:extraer`; no se edita a mano |
| `src/lib/catalogo/dependencias.ts` | Nombre del portal → slug estable, nombre legible, nombre corto y alias de cada dependencia | A mano, cuando el portal agrega una dependencia |
| `src/lib/catalogo/equivalencias.json` | Los 25 trámites originales del prototipo: clave anterior → clave HMO, nombre verificado y modalidad verificada | No debería cambiar |
| `src/lib/catalogo/reglas.ts` | Reglas puras: nombre legible, modalidad, validación de claves, búsqueda | Código |
| `src/lib/catalogo/plan.ts` | Valida el catálogo y decide qué debe existir en la base de datos | Código |
| `prisma/catalogo/importar.ts` | Aplica el plan en la base de datos | Código |
| `prisma/catalogo/verificar.ts` | Comprobaciones de `db:catalogo` y `verificar:catalogo` | Código |

## Comandos

```bash
npm run asistente:extraer     # vuelve a descargar el catálogo del portal
npm run db:catalogo           # lo aplica en la base de datos y lo verifica
npm run verificar:catalogo    # sólo verifica (también corre en la CI)
npm run verificar:catalogo -- --sitio http://localhost:3000   # además prueba las rutas del sitio en marcha
```

## Claves

- **Clave pública:** la del portal, `HMO-00000` (cinco dígitos). Es estable y es la que llevan los QR nuevos,
  las fichas del asistente y los datos abiertos (`tramite_clave`).
- **Clave anterior:** los 25 trámites originales tenían claves propias (p. ej. `agua-tarifa-social`). Se guardan
  en la tabla `AliasTramite`, así que los QR ya impresos y los enlaces viejos siguen funcionando.
- **Id interno:** el de la base de datos (`Tramite.id`). No cambió para los 25 originales, así que sus
  evaluaciones siguen vinculadas.

| Ruta | Respuesta |
|---|---|
| `/evaluar/clave/HMO-00061` | 307 → `/evaluar/<id>` (la encuesta) |
| `/evaluar/clave/agua-tarifa-social` | 308 (permanente) → `/evaluar/clave/HMO-00061` |
| `/evaluar/clave/<desconocida>` | 307 → `/evaluar/no-encontrado`, que lo explica y ofrece buscar |
| `/dependencias/ordenamiento-desarrollo-urbano` | Redirección permanente al slug vigente (tabla `AliasDependencia`) |

Los filtros `?tramite=` de `/api/datos-abiertos/evaluaciones`, `/resultados/csv` y `/panel/evaluaciones` aceptan
la clave HMO, la anterior y (en el panel) el id interno. `?dependencia=` acepta el slug vigente o un alias.

## Dependencias

Las cinco participantes originales conservan su slug, nombre, descripción y orden (1 a 5). Las otras 16 se
crearon con un slug estable escrito a mano y la descripción genérica «Trámites y servicios publicados en el
Portal de Trámites y Servicios del Ayuntamiento», porque el portal no publica una descripción por dependencia.

Si el portal agrega una dependencia que no está en `dependencias.ts`, el importador la crea con un slug y un
nombre derivados de su nombre oficial y lo avisa con `⚠`. Conviene agregarla a la lista para fijar su slug.

## Nombres

El portal publica los nombres en mayúsculas. Se muestran en tipo oración (`nombreLegible`) y con la ortografía
corregida según el diccionario `ORTOGRAFIA` de `src/lib/catalogo/reglas.ts`: acentos que faltan («ASESORIA» →
«Asesoría», «VIA PUBLICA» → «vía pública»), la errata «TARSLADO» → «traslado» y el acento de más «DICTÁMEN» →
«Dictamen». Casi todas las correcciones salen del propio catálogo, que escribe esas palabras con acento en otros
trámites. Se conservan las siglas (DIF, DRO, DAP, CADI…), los nombres propios (Hermosillo, Minitas…),
«H. Ayuntamiento» y las unidades (`60 M2` → `60 m²`). El texto oficial no se modifica: sigue en el catálogo
extraído, y la búsqueda ignora los acentos, así que encuentra el trámite escrito de cualquier forma.
Los 25 trámites originales usan el nombre que el equipo verificó a mano (`equivalencias.json`).

## Modalidad

Se deriva del catálogo con estas reglas, en orden (`inferirModalidad`):

| # | Condición en el portal | Modalidad | ¿Supuesto? |
|---|---|---|---|
| 1 | Tiene enlace para hacerlo en línea, o la modalidad dice «En línea (HDIGITAL)» | En línea | No |
| 2 | «Plataforma Nacional de Transparencia» (se presenta en un sitio web) | En línea | No |
| 3 | «Con formato» | Con formato | No |
| 4 | «Personal y en ventanilla» o «Verbalmente» | Ventanilla | No |
| 5 | «Escrito libre», «Otro» o vacío | Ventanilla | **Sí** |

El campo `formato` del portal no se usa porque todos los trámites traen un nombre de archivo y no distingue.
Las reglas dan la misma modalidad que el equipo verificó a mano en los 25 originales (lo comprueba una prueba).

**Supuestos (16 trámites):** cuando el portal no permite inferir la modalidad se usa «ventanilla» (presencial).
En la extracción del 2026-11-11 son: «Escrito libre» (HMO-00034, 00133, 00178, 00330, 00448, 00524, 00543),
«Otro» (HMO-00349, 00460, 00478) y sin dato (HMO-00517, 00518, 00519, 00520, 00521, 00522). La encuesta
siempre deja elegir cómo se hizo el trámite, así que el supuesto sólo cambia la opción sugerida.

## Importador

`npm run db:catalogo`:

- es **idempotente**: si se ejecuta de nuevo sin cambios, no escribe nada;
- es **atómico**: todo en una transacción;
- **conserva las evaluaciones**: actualiza cada trámite en su lugar (mismo id interno) y nunca borra;
- **desactiva** (no elimina) un trámite que deja de aparecer en el portal, con sus evaluaciones; si vuelve a
  aparecer, se reactiva;
- crea las dependencias que falten y los alias de claves y slugs anteriores;
- registra cada importación con cambios en la bitácora (`catalogo.importar`);
- valida claves únicas y con formato, trámites con nombre y dependencia, equivalencias hacia trámites existentes,
  y al final comprueba la cobertura (197/197), los alias, los QR y que no cambió ninguna evaluación.

Si un trámite cambia de dependencia en el portal, se mueve y se avisa: sus evaluaciones anteriores se quedan
contadas en la dependencia original (`Evaluacion.dependenciaId` es histórico a propósito).

## Datos demostrativos

`npm run db:seed` (base local) y `seed.sql` (AWS Amplify, sólo `preview`) generan evaluaciones y acciones de mejora
ficticias (`esDemo = true`, folios `DEMO-…`) para **los 197 trámites y las 21 dependencias**, con el mismo generador
determinista (`prisma/demo/`). Cerca de 1 de cada 8 trámites recibe menos de 5 a propósito: los tableros muestran
«Aún no hay suficientes evaluaciones» hasta que un grupo llega a 5 (`MIN_MUESTRA`), y en el portal público un grupo
con menos de 5 evaluaciones tampoco publica su distribución de estrellas, problemas ni canales. Ver
[`DESPLIEGUE-AMPLIFY.md`](DESPLIEGUE-AMPLIFY.md).

## Actualización automática
`.github/workflows/catalogo.yml` corre todos los días a las 05:17 de Hermosillo (y a mano con «Run workflow»):
1. `npm run asistente:extraer` y `scripts/diferencias-catalogo.mjs` contra el catálogo del repositorio. Si el
   nuevo tiene menos del 90 % de los trámites anteriores, se detiene (el portal respondió a medias).
2. Si sólo cambió la fecha de extracción, no hace nada.
3. Si hubo cambios y existe el secreto `GEMINI_API_KEY`, recalcula los embeddings (`asistente:indexar`).
4. Abre o actualiza un PR desde la rama `catalogo/actualizacion` con la lista de trámites nuevos, que ya no
   aparecen y que cambiaron (con los campos), más una lista de verificación.

Configuración necesaria en GitHub:
- **Settings → Actions → General → Workflow permissions → «Allow GitHub Actions to create and approve pull
  requests»**. Sin esa casilla, el último paso falla con «GitHub Actions is not permitted to create or approve pull
  requests».
- Los PR que abre `GITHUB_TOKEN` **no disparan otros workflows**, tampoco CI. Para correr CI sobre el PR: Actions →
  CI → «Run workflow» con la rama `catalogo/actualizacion` (CI acepta `workflow_dispatch`), o cerrar y volver a
  abrir el PR. Otra opción es usar un token de una GitHub App en lugar de `GITHUB_TOKEN`.
- Después de fusionar, ejecutar `npm run db:catalogo` en producción.
