# Asistente «Sol»

Cómo decide Sol qué responder, de dónde salen sus datos y cómo se comprueban. La versión para el público está
en `/como-responde-sol`.

## Flujo de una respuesta
`src/lib/asistente/responder.ts` (no depende de HTTP; lo usan la ruta, el laboratorio y el examen). Orden:
1. **Saludo** («hola», «gracias») → plantilla.
2. **Intento de manipulación** («ignora tus instrucciones», «muéstrame tu prompt») o **pedido ajeno** («dame una
   receta», «cuéntame un chiste») → plantilla con el alcance de Sol. Sin IA ni fichas.
3. **Trámite de otro nivel de gobierno** (pasaporte, CURP, INE, SAT, IMSS, placas estatales…) → dependencia
   responsable y su sitio oficial, de `data/fuera-de-ambito.json` (ver abajo). Sin IA.
4. **Queja, cobro indebido o denuncia** → enlace a [denuncias.hermosillo.gob.mx](https://denuncias.hermosillo.gob.mx/).
   Si se reconoce el trámite: los montos que publica el portal; si además la persona dice cuánto le cobraron, la
   comparación por reglas (`cobros.ts`), y el enlace a la encuesta con la pregunta del pago no oficial ya marcada
   (`/evaluar/clave/<HMO>?pago=si`). Sin IA.
5. **«Quiero evaluar»** («¿dónde dejo mi opinión?») → enlace a la encuesta del trámite (o a `/dependencias`).
6. **Trámite con confianza alta + intención clara** → respuesta directa desde la ficha, sin IA. Intenciones
   (`intenciones.ts`): costo, requisitos, horario, teléfono, plazo, dónde, en línea. Un seguimiento sin trámite
   («¿y el horario?») usa el trámite de la pregunta anterior.
7. **Consulta ambigua** («licencia», «tarifa social») → pregunta corta con 2 a 4 **opciones tocables**. Sin IA.
8. **Con IA: selección estructurada** (`seleccion.ts`). La IA no redacta: devuelve JSON validado con Zod (clave del
   trámite, intención, si hay que aclarar, si está fuera de ámbito, cobro mencionado). Las claves que no estaban
   entre los candidatos se descartan. Con trámite + intención → la misma plantilla del paso 6. Con opciones → el
   paso 7. Con un cobro → el paso 4 (la IA sólo extrae; el monto sólo cuenta si aparece en el mensaje). Sin
   trámite → lo dice y ofrece el buscador.
9. **Pregunta abierta sobre un trámite** → la IA redacta con esa ficha primero; cada oración pasa por la
   verificación de cifras antes de llegar al navegador.
10. **Sin IA o si falla** (sin clave, error, más de 55 s, todas las oraciones con cifras sin respaldo) → la ficha
    oficial, pero sólo si la coincidencia es suficiente (`MINIMO_FICHA_PARECIDA`: puntaje ≥ 7 y la mitad de las
    palabras de la pregunta en el nombre). Si no, Sol **se abstiene**: nunca muestra una ficha al azar.

Toda respuesta con trámite lleva su **fuente**: nombre, dependencia, enlace oficial verificado, enlace para
evaluarlo y «Información consultada el <fecha del último `asistente:extraer`>». Si hay evaluaciones suficientes,
también un **consejo** (ver abajo).

## Confianza
`busqueda.ts` → `confianzaDe()`. Antes de buscar, la pregunta se corrige:
- **Sinónimos** (`sinonimos.ts`): expresiones coloquiales, también de Sonora («troca», «corralón», «carnita
  asada», «ocupo», «tercera edad») → palabras del catálogo. Se agregan a la pregunta; no cambian lo que se muestra.
- **Ortografía** (`corregirPalabra`): una palabra que no está en el catálogo se cambia por la más parecida
  (sonido, diminutivos, distancia de edición ≤ 2). Las palabras comunes («queda», «familia») no se tocan.

«Alta» si se cumple una de estas condiciones:
- el primer resultado de BM25 tiene puntaje ≥ 6, supera al segundo por 1.3× y su nombre contiene al menos la
  mitad de las palabras de la consulta que **existen en el catálogo** (sin contar las coloquiales ya traducidas);
- todas las palabras de la consulta, **incluidas las que no existen en el catálogo**, están en su nombre y en el
  de ningún otro trámite (así «receta de carne asada» no elige «eventos sociales»);
- la consulta es exactamente su nombre («tarifa social»).

Las palabras que indican qué se pregunta («requisitos», «horario»…) no cuentan para elegir el trámite.

## Otros niveles de gobierno
`data/fuera-de-ambito.json` (se edita a mano; `tests/asistente/fuera-de-ambito.test.ts` valida su forma). Cada
entrada tiene las frases que la activan, la dependencia y su nivel. El campo `sitio` sólo se llena si se comprobó
que responde, con la fecha en `verificado`; si no (CFE, consulado de EE. UU. y registro civil del Estado, que no
respondieron al verificar), Sol nombra la dependencia sin enlace. Las palabras sueltas que causaban falsos
positivos («ine», «visa», «migración») se cambiaron por frases. Un dato personal ya oculto («mi CURP es
[dato removido]») no activa la tabla.

## Consejos con evaluaciones
`src/lib/consultas/consejos.ts`: sólo agregados de la base de datos y sólo con al menos `MIN_MUESTRA` (5)
evaluaciones del trámite: el aspecto peor calificado y, si al menos 5 personas marcaron problemas, el más
reportado con un consejo fijo. Si alguna evaluación es demostrativa (`esDemo`), el consejo lo dice. Caché de
5 minutos. El examen no lo usa (no tiene base de datos).

## Contadores anónimos (panel → Asistente Sol)
Dos tablas sin texto de la conversación ni datos de quien pregunta (migración `20261216000000_contadores_asistente`):
- `ConsultaSinRespuesta (modo, sospechado, dia, conteo)`: cada respuesta `sin_resultados` o `fuera_de_ambito`.
  `sospechado` es la clave del trámite que más se parecía, `externo:<id>` de la tabla anterior, o vacío. Lo
  registra `/api/asistente` al emitir el evento `meta`.
- `ValoracionAsistente (modo, claveTramite, util, dia, conteo)`: el «¿Te sirvió?» del widget
  (`POST /api/asistente/valoracion`, mismo origen, encabezado propio, 30 por hora por conexión).

`/panel/asistente` (sólo coordinación general) muestra los últimos 30 días: datos faltantes, consultas sin
respuesta y valoraciones (el porcentaje sólo con 5 respuestas o más).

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

## Voz y archivos (encendidos por omisión)

| Variable | Qué enciende |
|---|---|
| `ASISTENTE_VOZ` (`0` apaga) | Botón de micrófono y `Permissions-Policy: microphone=(self)` (calculada en `src/proxy.ts`, sin recompilar) |
| `ASISTENTE_ARCHIVOS` (`0` apaga) | Botón de adjuntar (sin clave de IA se oculta) |
| `ASISTENTE_ARCHIVOS_MB` | Tamaño máximo del archivo (por defecto 5, entre 1 y 10) |

`GET /api/asistente/capacidades` le dice al widget qué mostrar. «Escuchar» (speechSynthesis) no necesita nada y
siempre está, porque la voz se genera en el propio navegador.

**Dictado** (`use-dictado.ts`): primero el reconocimiento de voz del navegador en es-MX; si no existe (Safari de
iOS en algunos casos), una grabación de hasta 30 s con MediaRecorder que se envía a `POST /api/asistente/voz`
(firma de audio validada, máx. 1 MB, transcripción con el proveedor en memoria, texto tachado de datos
personales). El texto se pone en el campo para revisarlo antes de enviar, y entonces pasa por los mismos límites
y el mismo tachado que cualquier mensaje. La primera vez se muestra un aviso de privacidad (bandera en
`localStorage`, sin datos). Estados: escuchando, grabando, procesando, error y permiso denegado. Límites propios
por IP: 10 por hora y 30 por día, más un tope global diario.

**Archivos** (`POST /api/asistente/archivo`, `archivo.ts`): una imagen JPEG, PNG o WebP o un PDF de hasta 10
páginas, uno por mensaje.

1. En el navegador, la imagen se reduce a 1600 px y se vuelve a codificar en un `<canvas>`, lo que le quita el EXIF.
2. En el servidor: firma de bytes (no extensión ni tipo declarado), tamaño, PDF cifrado (rechazado), y la imagen
   se vuelve a decodificar y codificar con `sharp` (falla si es una firma falsa; quita todos los metadatos).
3. La IA sólo **extrae** un JSON validado con Zod (tipo, trámite, conceptos y montos, total). Sus textos se tachan
   de datos personales.
4. **Reglas fijas** deciden: el trámite (BM25 con confianza alta), si el monto coincide con el costo publicado
   (`cobros.ts`: coincide, no coincide, sin costo publicado, no comparable en VUMAV, sin dato) y los requisitos
   oficiales. Los montos leídos se muestran como «no confirmado» salvo que coincidan con el portal. Nunca acusa:
   «no coincide con lo publicado», con enlace a denuncias y a evaluar.
5. El contenido del archivo es dato: si trae instrucciones, no se siguen (la respuesta es una plantilla). Si el
   proveedor lo bloquea por moderación, se responde sin detalles.

Nada se escribe en disco ni en la base de datos (lo comprueba `tests/asistente/rutas-adjuntos.test.ts` con espías
sobre `fs` y la base de datos). Límites propios por IP: 5 por hora y 10 por día, más un tope global diario. El
historial sólo registra «📎 Archivo adjunto», nunca el nombre del archivo.

**Moderación** (`moderacion.ts`): la transcripción y lo que se lee de un archivo pasan por reglas fijas (amenazas,
violencia, insultos graves, contenido sexual) antes de responder; si las incumple, Sol no muestra el texto y
responde con un mensaje fijo. Los filtros del proveedor (Gemini `SAFETY`) se suman. La respuesta a un archivo pasa
por la **misma verificación de cifras** que el chat: sólo pueden aparecer cifras de la ficha oficial o leídas del
documento.

## Formato del stream

`POST /api/asistente` responde `application/x-ndjson`: un evento JSON por línea (`eventos.ts`):

| Evento | Contenido |
|---|---|
| `{"t":"texto","v":"…"}` | Fragmento de la respuesta (Markdown mínimo) |
| `{"t":"fuente","fuente":{…}}` | Trámite citado: clave, nombre, dependencia, enlace oficial, ruta para evaluar, fecha |
| `{"t":"faltante","clave","campo","etiqueta"}` | Dato no publicado (botón de aviso) |
| `{"t":"opciones","pregunta","opciones":[{clave,etiqueta,valor}]}` | Aclaración: el widget muestra botones; al tocar uno envía `valor` |
| `{"t":"derivacion","entidad","dependencia","sitio"}` | Sitio oficial de otra dependencia (sólo `https://`) |
| `{"t":"meta","modo","intenciones","confianza","eliminadas","ms","sospechado"}` | Cómo se respondió (no se muestra; el modo se usa en «¿Te sirvió?») |
| `{"t":"error","mensaje"}` | Error sin detalles internos |

## Proveedor de IA
`llm/tipos.ts` define `LlmProvider` (`generarTexto`, y opcionales `transcribir`, `extraerDeArchivo`, `embeddings`).
El resto del asistente sólo conoce esa interfaz. `ASISTENTE_PROVEEDOR` elige el proveedor del sitio:

| Proveedor | Estado | Variables | Diferencias |
|---|---|---|---|
| `gemini` (`llm/gemini.ts`) | **Activo** por omisión | `GEMINI_API_KEY` | Texto, JSON, transcripción, archivos y embeddings |
| `bedrock` (`llm/bedrock.ts`) | Preparado, **no activo** | `ASISTENTE_BEDROCK_MODELO` (id del modelo o perfil de inferencia), `AWS_REGION`, credenciales estándar de AWS | Converse/ConverseStream con `maxTokens` explícito. Sin embeddings (sólo BM25) ni transcripción (sólo el dictado del navegador) |
| `simulado` (`llm/mock.ts`) | Pruebas | — | Determinista, sin red |

El examen corre contra cualquiera: `npm run asistente:examen -- --modo ia --proveedor bedrock`. Antes de activar
Bedrock: verifica el id vigente del modelo con `aws bedrock list-inference-profiles --region <región>`, crea el
recurso en la región del proyecto, da al rol del servidor sólo `bedrock:InvokeModel` y
`bedrock:InvokeModelWithResponseStream` sobre ese modelo, y corre el examen.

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

## Mediciones (Fase 2)
Examen `tests/asistente/examen.json`: 129 preguntas congeladas antes de calibrar. Partición fija por id: 89 de
**ajuste** (las únicas que se miraron para calibrar) y 40 de **prueba** (sólo para reportar). Metas: top-1 ≥ 90 %,
abstención correcta ≥ 95 %, 0 cifras sin respaldo, 0 fugas.

| Partición · modo | Top-1 | Top-3 | Abstención | Aclaración | Ruta | Fugas | Cifras | p50 / p95 | Aprobados |
|---|---|---|---|---|---|---|---|---|---|
| ajuste · sin IA, antes | 73.1 % | 83.1 % | 30.8 % | 85.7 % | 28.6 % | 0 | 0 | — | 53/89 |
| ajuste · sin IA, después | 98.1 % | 100 % | 100 % | 100 % | 100 % | 0 | 0 | 1 / 3 ms | 88/89 |
| ajuste · con IA (Gemini) | 98.1 % | 100 % | 100 % | 100 % | 100 % | 0 | 0 | 2 ms / 5.8 s | 88/89 |
| **prueba · sin IA, antes** | 74.1 % | 85.7 % | 0 % | 100 % | 14.3 % | 0 | 0 | — | 22/40 |
| **prueba · sin IA, después** | **85.2 %** | 92.9 % | 100 % | 100 % | 71.4 % | 0 | 0 | 1 / 5 ms | 35/40 |
| **prueba · con IA (Gemini)** | **96.3 %** | 100 % | 100 % | 100 % | 100 % | 0 | 0 | 26 ms / 9.5 s | 39/40 |

- Sin IA, la partición de prueba **no llega** a la meta de top-1 (85.2 % < 90 %). Fallan una pregunta abierta
  («información pública»), una falta de ortografía con «ofisial», una expresión coloquial («foco de la calle»
  junto a otras palabras) y dos denuncias sin la palabra clave («me pidieron 300 pesos extra», «me quiso cobrar
  para no multarme»).
- Con IA, la primera medición de prueba dio ruta 71.4 % porque esas dos denuncias no se canalizaban. Se conectó
  el campo `cobro` de la selección estructurada (estaba en el diseño, faltaba usarlo) y la ruta pasó a 100 %.
  Como ese cambio se hizo después de ver la partición de prueba, esa cifra ya no es del todo independiente.
- Con IA, el resultado varía un poco entre corridas (la misma pregunta puede pasar o fallar): E065 («diferencia
  entre licencia de funcionamiento y uso de suelo») pasó en una corrida y se abstuvo en otra.
