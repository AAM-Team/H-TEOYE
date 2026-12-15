# Asistente «Sol»

Cómo decide Sol qué responder, de dónde salen sus datos y cómo se comprueban. La versión para el público está
en `/como-responde-sol`.

## Flujo de una respuesta

`src/lib/asistente/responder.ts` (no depende de HTTP; lo usan la ruta y el examen):

1. **Saludo** («hola», «gracias») → plantilla.
2. **Queja, cobro indebido o denuncia** («me pidieron dinero de más», «mordida») → plantilla con el enlace a
   [denuncias.hermosillo.gob.mx](https://denuncias.hermosillo.gob.mx/) y, si se reconoce el trámite, su costo
   publicado. Sin IA.
3. **«Quiero evaluar»** → enlace a la encuesta del trámite (o a `/dependencias`).
4. **Trámite reconocido con confianza alta + intención clara** → respuesta directa desde la ficha, sin IA.
   Intenciones (`intenciones.ts`): costo, requisitos, horario, teléfono, plazo, dónde, en línea. Una pregunta
   puede tener varias. Un seguimiento sin trámite («¿y el horario?») usa el trámite de la pregunta anterior.
5. **Lo demás** → IA (proveedor activo) con las 5 fichas más parecidas (BM25 + embeddings). Cada oración pasa por
   la verificación de cifras antes de llegar al navegador.
6. **Respaldo**: si no hay clave, la IA falla, tarda más de 55 s o todas sus oraciones tenían cifras sin
   respaldo, se muestra la ficha oficial del trámite más probable. Sin ninguna coincidencia, un mensaje con el
   buscador, nunca una ficha al azar.

Toda respuesta con trámite lleva su **fuente**: nombre, dependencia, enlace oficial verificado, enlace para
evaluarlo y «Información consultada el <fecha del último `asistente:extraer`>».

## Confianza

`busqueda.ts` → `confianzaDe()`. «Alta» si se cumple una de estas condiciones:

- el primer resultado de BM25 tiene puntaje ≥ 6, supera al segundo por 1.3× y su nombre contiene al menos la
  mitad de las palabras de la consulta;
- todas las palabras de la consulta están en su nombre y en el de ningún otro trámite;
- la consulta es exactamente su nombre («tarifa social»).

Las palabras que indican qué se pregunta («requisitos», «horario»…) no cuentan para elegir el trámite. La
pregunta ambigua («licencia») queda en «baja» y pasa a la IA, que pide aclarar.

## Verificación de cifras

`verificar-cifras.ts`: extrae montos (`$`, pesos), unidades (UMA, VUMAV, VSM), plazos (minutos a años),
teléfonos y horas, y exige que cada una aparezca en el contexto (fichas usadas + instrucciones del sistema).

- Se trabaja **por oración completa**; en streaming se espera al final de la oración, así que una cifra partida
  entre fragmentos («$11» + «3.14») se verifica entera.
- Un monto en pesos sólo se acepta si el contexto trae ese mismo monto: una conversión de VUMAV a pesos o un
  redondeo se quitan.
- Teléfonos: se comparan sólo los dígitos, con o sin lada. Horas: «3:00 p. m.» = «15:00»; «de 8 a 15 horas»
  está respaldado por «8:00 A 15:00 HORAS».
- La oración sin respaldo se elimina y la respuesta lo avisa; si no queda nada, se muestra la ficha oficial.
- Las respuestas directas también pasan por la verificación (para medir que sigan en 0).

## Datos faltantes

`catalogo.ts` → `tieneDato()`: vacío o «no aplica / ninguno / sin dato» cuenta como no publicado; «INDEFINIDO»
sí es un dato publicado y se dice tal cual. La frase estándar es «El Ayuntamiento no publica <dato> de este
trámite en su portal», con el teléfono o correo oficial. El widget ofrece **«Avísanos que falta este dato»**:
`POST /api/asistente/faltante` suma 1 a `FaltanteCatalogo (claveTramite, campo, dia)`. Sin texto libre ni IP;
una vez por conexión, trámite, campo y día (hash salado), máximo 20 avisos por hora, y sólo para campos que de
verdad faltan.

## Estados del widget

`src/components/asistente/`: una sola conversación (`use-conversacion.ts`, compartida con
`proveedor-conversacion.tsx` en el layout del portal) y tres estados (`asistente-flotante.tsx`):

| Estado | Cómo se abre | Accesibilidad |
|---|---|---|
| Burbuja | — | Botón con `aria-expanded` y `aria-haspopup="dialog"` |
| Panel (≥ 640 px) | Tocar la burbuja | `role="dialog"`, no modal; Esc cierra y el foco vuelve a la burbuja |
| Pantalla completa | Botón «Pantalla completa»; en móvil (< 640 px) abrir lleva directo aquí | `aria-modal="true"`, foco atrapado con Tab y Shift+Tab, la página de fondo no se desplaza; Esc vuelve al panel (o cierra en móvil) |

- **`/asistente`**: Sol a pantalla completa en su propia página, con enlace para compartir; ahí no se muestra
  la burbuja. Botón «Abrir en su propia página» en la pantalla completa.
- **Historial**: sólo en `sessionStorage` del navegador (máx. 30 mensajes). Sobrevive a cambiar de estado, a
  recargar y a ir a `/asistente`; se borra al cerrar la pestaña o con «Nueva conversación». Si el almacenamiento
  falla, sigue en memoria.
- **Lectores de pantalla**: la lista es `role="log"`; la respuesta completa se anuncia una sola vez en una
  región `aria-live="polite"` (no cada fragmento del stream).
- **Móvil**: alto con `100dvh` y, en pantalla completa, el alto visible real (`visualViewport`) para que el
  teclado no tape el campo; márgenes con `env(safe-area-inset-*)`; desplazamiento automático sólo si la persona
  está al final; objetivos táctiles de 44 px o más.
- **Pruebas**: `tests/componentes/asistente.test.tsx` (Testing Library + jsdom) y `npm run revision:asistente`
  (Playwright + axe, 25 comprobaciones).

## Formato del stream

`POST /api/asistente` responde `application/x-ndjson`: un evento JSON por línea (`eventos.ts`):

| Evento | Contenido |
|---|---|
| `{"t":"texto","v":"…"}` | Fragmento de la respuesta (Markdown mínimo) |
| `{"t":"fuente","fuente":{…}}` | Trámite citado: clave, nombre, dependencia, enlace oficial, ruta para evaluar, fecha |
| `{"t":"faltante","clave","campo","etiqueta"}` | Dato no publicado (botón de aviso) |
| `{"t":"meta","modo","intenciones","confianza","eliminadas","ms"}` | Cómo se respondió (no se muestra) |
| `{"t":"error","mensaje"}` | Error sin detalles internos |

## Proveedor de IA

`llm/tipos.ts` define `LlmProvider` (`generarTexto`, `embeddings` opcionales). `llm/gemini.ts` lo implementa con
la cadena de modelos y respaldo de siempre. `ASISTENTE_PROVEEDOR` elige el proveedor (por defecto `gemini`).

## Red

- `src/lib/red/ip-cliente.ts` es el único lugar que lee la IP. `IP_CABECERA_CONFIABLE`: `x-real-ip` (por
  defecto en producción, Vercel), `x-forwarded-for:N` (toma el N-ésimo valor desde la derecha, p. ej. `:1` detrás
  de CloudFront en Amplify), otra cabecera que el proxy sobrescriba, o `ninguna`. Nunca toma el primer valor de
  `X-Forwarded-For`.
- `src/lib/red/origen.ts` es el único lugar que valida el origen: host de la petición, `SITIO_URL` y
  `ASISTENTE_ORIGENES_PERMITIDOS`. Sin variables de la plataforma.
- Sin proxy delante (por ejemplo `npm start` en local), todas las peticiones comparten el mismo cupo de uso.

## Mediciones (Fase 1)

| Medición | Resultado |
|---|---|
| Respuesta directa, en memoria (pruebas, 21 respuestas) | mediana < 500 ms (prueba automática) |
| Respuesta directa por HTTP con límites en PostgreSQL (20 respuestas, local) | mediana 11 ms, p95 ≈ 300 ms |
| Respuesta con IA (Gemini, local) | 2.4 a 3.6 s hasta terminar |
| Extracción del 2026-12-15 | 197 trámites; 197 enlaces oficiales verificados; 192 con fundamento jurídico y 128 con fundamento de cobro |
