# Bitácora de fases

## Fase 1 — Fundaciones y flujo ciudadano ✅

**Implementado**

- Proyecto Next.js 16 + TypeScript + Tailwind 4 + shadcn/ui (Radix) + Lucide; Recharts instalado para la fase 2.
- Sistema visual: tokens de la paleta con variantes de contraste AA, tema portal (naranja) y tema panel
  (turquesa/azul), marca propia (no oficial), fuente Public Sans autoalojada.
- Esquema Prisma completo (7 modelos) y migración inicial; incluye ya usuarios, sesiones, acciones y bitácora.
- Seed idempotente: 5 dependencias, 25 espacios de trámite desde `tramites.json`, ~580 evaluaciones demo.
- Portal: inicio con indicadores reales, catálogo, detalle por dependencia, encuesta (4 dimensiones con
  estrellas accesibles, canal, problemas ENCIG, pago no oficial, comentario, aceptación de privacidad),
  confirmación, metodología con contexto citado, aviso de privacidad, 404.
- Seguridad y privacidad: validación Zod en servidor, redacción automática de datos personales, comentario
  en estado PENDIENTE, límite de envíos sin guardar IP, campo trampa, cabeceras de seguridad.

**Verificación**

- `npm run typecheck` sin errores · `npm run lint` sin errores ni advertencias.
- `npm test`: 16 pruebas (validación, redacción de datos personales, límite de envíos).
- `npm run build` correcto; las 8 rutas responden (200 y 404 donde corresponde).
- Prueba E2E con Playwright: inicio → dependencia → trámite → envío vacío (errores) → envío completo →
  registro en PostgreSQL con comentario redactado → contador del inicio incrementado. Sin errores de consola,
  sin desplazamiento horizontal en móvil (390 px).

## Fase 1.1 — Catálogo oficial de trámites ✅

- `prisma/catalogo/tramites.json` con los 25 trámites verificados en tramites.hermosillo.gob.mx (nombres,
  identificadores y modalidades oficiales).
- Migración aditiva `20261111190000_catalogo_tramites`: columnas `Tramite.clave` (única) y
  `Tramite.modalidad` (VENTANILLA · EN_LINEA · CON_FORMATO). No borra ni reinicia datos.
- Importador idempotente `npm run db:catalogo` (`prisma/catalogo/importar.ts`), usado también por el seed.
- El seed ya no borra evaluaciones demo; sólo las crea si no existen.
- El portal muestra la modalidad oficial de cada trámite.

**Verificación:** primera ejecución 25 asignados a sus espacios existentes; segunda ejecución 25 sin cambios.
Mismos 25 ids internos y mismas evaluaciones por trámite (579 → 579). Prueba en una copia de la base con
orden intercambiado, renombre y reemplazo de un trámite: comportamiento correcto y reversible.

**Pendiente**

- Fases 2 a 5.

## Fase 0 — Entorno y catálogo único ✅

**0A. Entorno** (ver `docs/ENTORNO.md`): Node 22 con fnm, PostgreSQL integrado también en Linux y macOS
(`db:local`), `eslint-config-next` 16 para que `npm run lint` vuelva a funcionar.

**0B. Los 196 trámites evaluables** (ver `docs/CATALOGO.md`)
- Fuente única: `src/lib/asistente/tramites-hermosillo.json`. Se retiró `prisma/catalogo/tramites.json`; sus 25
  trámites quedan en `src/lib/catalogo/equivalencias.json` (clave anterior → clave HMO, nombre verificado).
- Migración aditiva `20261120000000_catalogo_completo`: tablas `AliasTramite` y `AliasDependencia`.
- Importador reescrito: 21 dependencias y 196 trámites, modalidad por reglas, alias, desactivación, bitácora.
- `/evaluar/clave/<clave>` como manejador de ruta (307/308 reales) y página `/evaluar/no-encontrado`.
- Buscador sin JavaScript en `/dependencias` y dentro de cada dependencia con más de 10 trámites.
- Tableros: el ranking sólo compara grupos con 5 evaluaciones o más; los demás se listan aparte con
  «Aún no hay suficientes evaluaciones». En público, un grupo chico tampoco publica su desglose.
- Filtros `?tramite=` y `?dependencia=` con alias en datos abiertos, CSV y panel.
- Datos demo (después ampliados a los 197 trámites, ver «Despliegue en AWS Amplify»). `npm run verificar:catalogo` y CI en GitHub Actions.

**Verificación:** migración sobre la base con 607 evaluaciones demo: 171 creados, 25 asignados a su clave HMO,
mismos 25 ids internos con sus mismas evaluaciones; segunda ejecución sin cambios. Base vacía: 196 creados.
Prueba de retiro y regreso de un trámite con evaluaciones (se desactiva y se reactiva, 607 → 607).
`verificar:catalogo --sitio`: 222/222 rutas (196 HMO → 307, 25 anteriores → 308, 1 desconocida).

## Sol · Fase 1 — Fiabilidad y transparencia ✅

Ver `docs/ASISTENTE.md`.
- `src/lib/red/`: una sola función para la IP (`IP_CABECERA_CONFIABLE`, nunca el primer `X-Forwarded-For`) y otra
  para el origen. Sin variables de la plataforma.
- `LlmProvider` con Gemini detrás; recuperación por el proveedor; sin clave, el asistente responde sin IA.
- Verificación de cifras por oración (también en streaming), respuestas directas por intención y confianza
  BM25, respaldo con la ficha oficial, fuente con enlace oficial verificado y fecha, avisos anónimos de datos
  faltantes (migración `20261215000000_faltante_catalogo`), widget NDJSON con chips de arranque y
  `/como-responde-sol`.
- Extractor: guarda el fundamento jurídico y de cobro, y un enlace oficial comprobado por trámite. Extracción
  del 2026-12-15: 197 trámites (nuevo: HMO-00547, H Bus), 192 con fundamento, 128 con fundamento de cobro.

## Experiencia · Bloque B — Página de inicio ✅

Diagnóstico con `npm run revision:inicio` (320 a 1920 px, 360×640, 1366×768, Fast 3G con CPU 4× más lenta y sin
JavaScript). Capturas en `.local/capturas/inicio/{antes,despues}/` (no se guardan en Git).

| Problema (antes) | Causa | Corrección |
|---|---|---|
| CLS 0.41 a 0.48 en escritorio | `(portal)/loading.tsx` pintaba «Cargando página…» y luego el contenido movía el pie | Se quitó el `loading.tsx` del portal: la página llega completa en el HTML |
| Sin JavaScript sólo se veía «Cargando página…» | El contenido llegaba en plantillas de streaming que necesitan JavaScript | Igual que arriba |
| LCP 2.7 s en móvil lento | El título (elemento LCP) tenía animación de entrada | El título se pinta sin animación |
| La encuesta de prueba ocupaba media pantalla | Mostraba 21 dependencias | Sólo las que tienen resultados publicados (máx. 6) |
| El botón del asistente tapaba «Evaluar un trámite» (360×640) y la tarjeta de prueba (1366×768) | Botón fijo de 80 px sobre el contenido | Botón de 64 px en móvil, espacio reservado junto a los botones y a la tarjeta, y en el pie |
| Título de 48 a 72 px fijo | Tamaños por salto | `clamp()` y `text-wrap: balance` |
| iPhone con muesca | Sin `viewport-fit=cover` | `viewportFit: "cover"` y `env(safe-area-inset-*)` en el botón y el pie |

Después: sin scroll horizontal de 320 a 1920 px, sin recortes, título y botón principal visibles sin scroll en
360×640 y 1366×768, CLS ≤ 0.03, LCP 1.7 s en móvil con red lenta, contenido visible sin JavaScript.

## Experiencia · Bloque C — Pantalla completa del asistente ✅

Burbuja, panel y pantalla completa con la misma conversación (contexto en el layout del portal, guardada sólo
en `sessionStorage`), página `/asistente` para compartir, foco atrapado, Esc, anuncio único para lectores de
pantalla, alto visible con el teclado móvil y safe-area. Pruebas: 9 de componentes (Testing Library + jsdom)
y 25 comprobaciones en Chromium (`npm run revision:asistente`, también en la CI). Ver `docs/ASISTENTE.md`.

## Experiencia · Bloque D — Voz y archivos ✅

Dictado (reconocimiento del navegador o grabación de 30 s transcrita), «Escuchar» con speechSynthesis y adjuntar
una imagen o un PDF corto con verificador de cobros por reglas. Apagados por defecto (`ASISTENTE_VOZ`,
`ASISTENTE_ARCHIVOS`); `Permissions-Policy` en `src/proxy.ts`. Validación por firma de bytes, EXIF eliminado en el
navegador y en el servidor (`sharp`), nada en disco ni en la base de datos, límites propios más estrictos que los
de texto. `asistente:ataques` incluye 5 archivos con instrucciones ocultas (0 fugas con Gemini real). Ver
`docs/ASISTENTE.md`.

## Sol · Fase 2 — Precisión y utilidad ✅
Examen de 129 preguntas (partición 70/30 congelada antes de calibrar), sinónimos sonorenses y corrección de
ortografía, aclaraciones con opciones tocables, selección estructurada con Zod, abstención en lugar de «la ficha
más parecida», tabla de otros niveles de gobierno con sitios verificados, cobros indebidos por reglas (con enlace a
la encuesta con el pago no oficial marcado), consejos con evaluaciones agregadas (≥ 5), «¿Te sirvió?» y consultas
sin respuesta como contadores anónimos con vista en el panel, y actualización diaria del catálogo por PR.
Resultados en `docs/ASISTENTE.md` («Mediciones (Fase 2)»): en la partición de prueba, top-1 85.2 % sin IA (meta
90 %, no alcanzada) y 96.3 % con IA; abstención 100 %; 0 cifras sin respaldo; 0 fugas.
## Sol · Fase 3 — Entradas, fundamento legal, Mis trámites y proveedor ✅
Voz y archivos encendidos por omisión con moderación y la misma verificación de cifras; «Fundamento legal» con el
texto del portal y documentos oficiales verificados (`docs/CORPUS-LEGAL.md`); app instalable y «Mis trámites» con
checklist en el dispositivo (sin conexión con service worker); proveedor de Amazon Bedrock preparado y examen con
`--proveedor`. El examen sin IA no cambió (prueba: top-1 85.2 %).

## Despliegue en AWS Amplify ✅
Sitio y base de datos PostgreSQL administrada en AWS Amplify Gen 3 (`amplify.jsonc`, `migrations/` generada desde
Prisma, conexión por `@aws-amplifygen3/db-js`, RLS en todas las tablas). Se quitaron Vercel, pnpm y archivos sin uso.
Datos de referencia (catálogo) como migración idempotente; `seed.sql` demostrativo sólo para `preview` (197 trámites,
2 815 evaluaciones, 49 acciones de mejora de ejemplo con una cuenta de marcador sin acceso); `seed-cuentas.sql` local
fuera de Git; índices de llaves foráneas tras el lint; `IP_CABECERA_CONFIABLE=cloudfront-viewer-address` (Amplify no
envía `x-real-ip`). Procedimiento en `docs/DESPLIEGUE-AMPLIFY.md`.
Producción desplegada el 2026-12-15 en https://h-teoye.amplify.app, con datos demostrativos y cuentas del panel por
decisión del equipo (se quitan antes del uso real; ver `docs/DESPLIEGUE-AMPLIFY.md`).
