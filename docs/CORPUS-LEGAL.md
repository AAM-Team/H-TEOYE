# Corpus legal

Sol agrega un **«Fundamento legal»** a cada respuesta con trámite (en la tarjeta de la fuente, y como respuesta
directa si alguien pregunta «¿en qué ley se basa?»).

## De dónde sale
1. **El texto** es el que publica el Portal de Trámites en el campo «fundamento» de cada ficha (192 de 197 lo
   publican), y el «fundamento del cobro» si existe. No se resume ni se interpreta.
2. **Los documentos** están en `data/corpus-legal.json`: normas que esas fichas citan y de las que encontramos una
   copia en un **sitio oficial** (Ayuntamiento de Hermosillo, sus portales de transparencia y Catastro, o el
   Congreso del Estado de Sonora). Cada documento se descargó y se comprobó que es un PDF; se guardan su fecha de
   verificación, el número de páginas, la fecha de última reforma si el documento la dice, y una huella (sha256).
3. El enlace se muestra sólo si el fundamento de la ficha **menciona** esa norma (`patron`). Una Ley de Ingresos de
   2024 no se enlaza con la de 2026.

En la extracción del 2026-12-15, 52 de 197 trámites citan al menos una norma con documento oficial.

## Lo que falta
`sinFuenteOficial` en el mismo archivo lista lo que no encontramos en un sitio oficial (por ejemplo, el
Reglamento Interior de la Administración Pública Municipal Directa, el de Agua Potable, el interior del DIF, el
de Catastro y las Leyes de Ingresos de años anteriores). El portal del Congreso del Estado carga su lista de
leyes con JavaScript y reCAPTCHA, así que las leyes estatales no se pudieron enlazar de forma verificable. Para
esas fichas Sol muestra el texto del portal y dice que no hay copia oficial verificada.

Algunas copias oficiales son antiguas (lo indica `nota`): por ejemplo, la Ley de Gobierno y Administración
Municipal del sitio del Ayuntamiento dice «última reforma: 13 de junio de 2019».

## Mantenimiento
```bash
npm run verificar:corpus-legal             # comprueba cada enlace y su huella; lista las normas citadas sin documento
npm run verificar:corpus-legal -- --sin-red
```
Para agregar un documento: descárgalo de un sitio oficial, comprueba que es la norma citada, y agrega una entrada
con `patron` (mayúsculas sin acentos), `url`, `sitio`, `paginas`, `ultimaReforma` (o `null`), `verificado` y
`sha256` (primeros 16 caracteres de `sha256sum`). La prueba `tests/asistente/fundamento.test.ts` exige que la
URL sea de un dominio oficial y que algún trámite cite la norma.
