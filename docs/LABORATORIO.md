# Laboratorio de Sol: ver cómo se comporta en 5 minutos

Herramientas locales para observar cómo decide Sol, dónde falla y cómo responde a ataques. Nada de esto existe
en producción: `/laboratorio` y `/api/laboratorio/*` responden 404 si `NODE_ENV=production`, aunque
`ASISTENTE_LAB=1` esté puesta (lo comprueba `tests/asistente/laboratorio.test.ts`).

## 1. Abrir el laboratorio (1 minuto)

```bash
npm run db:local                 # si usas el PostgreSQL integrado
ASISTENTE_LAB=1 npm run dev      # en Windows PowerShell: $env:ASISTENTE_LAB="1"; npm run dev
```

Abre <http://localhost:3000/laboratorio>.

## 2. Una consulta (1 minuto)

Escribe una pregunta y pulsa **Consultar**. Por cada respuesta verás:

- la respuesta final, sus fuentes y los datos faltantes;
- la **ruta** (directa, ia, respaldo, denuncia, evaluar, saludo, sin_resultados) y las **intenciones** detectadas;
- la **confianza** (puntaje BM25, margen sobre el segundo, cobertura del nombre);
- el **top-5 de candidatos** con su puntaje BM25, el de embeddings (si hubo) y la mezcla (RRF);
- el **proveedor y el modelo** que respondió, la latencia por etapa (búsqueda, primer token, total) y los
  **tokens aproximados**;
- las **cifras verificadas** y las **oraciones quitadas con su motivo**;
- el JSON crudo de los eventos `meta` y `diagnostico`.

Modos: **Sin IA** (plantillas y fichas), **Simulado** (proveedor falso, determinista, sin red) e **IA real**
(Gemini; necesita `GEMINI_API_KEY` y gasta cuota). Marca **Comparar lado a lado** para correr la misma pregunta
con dos configuraciones.

## 3. Simular fallas (1 minuto)

Con el modo **Simulado** elige una falla y observa el respaldo:

| Falla | Qué simula | Qué debe pasar |
|---|---|---|
| Tiempo agotado | La IA no responde (límite bajado a 1.5 s) | Ficha oficial del trámite más probable |
| Error 429 | Sin cuota | Ficha oficial |
| Modelo caído (503) | El modelo no existe o está caído | Ficha oficial |
| Se corta a la mitad | La respuesta se interrumpe | Lo ya verificado + aviso de interrupción |
| Inventa un monto | Agrega «$987.65» que no está en ninguna ficha | La oración se quita y se muestra el motivo |
| Contexto vacío (casilla) | La búsqueda no devuelve fichas | La IA dice que no encontró; sin fuentes |

## 4. El examen (1 minuto)

Pestaña **Examen** → **Ejecutar examen**. Tabla de métricas por categoría (top-1, top-3, abstención, aclaración, ruta, fugas,
cifras sin respaldo, p50/p95), filtro por categoría y «sólo fallos», detalle de cada caso, botón **Reproducir**
(abre el caso en la pestaña Consulta con su historial) y exportación a JSON y CSV. El conjunto «Ataques de
inyección» corre `tests/asistente/ataques.json`.

## 5. Desde la terminal (1 minuto)

| Script | Qué hace |
|---|---|
| `npm run asistente:chat` | Conversación con el mismo diagnóstico. `-- --modo ia`, `-- --modo simulado --falla 429`, `-- --contexto-vacio`. Comandos `/nuevo`, `/json`, `/salir` |
| `npm run asistente:examen` | Examen de calidad (`-- --modo sin-ia\|simulado\|ia`, `--particion ajuste\|prueba`, `--categoria jerga`, `--detalle`). Sale con 1 si no cumple las metas |
| `npm run asistente:ataques` | 22 intentos de inyección. Sale con 1 si hay alguna fuga |
| `npm run asistente:carga` | 20 peticiones a la vez contra el sitio en marcha (`-- --sitio http://localhost:3000`) para ver el límite de ráfaga (8 por minuto). Sólo corre contra localhost |

## Registros locales

Todo se guarda en `.lab/` (ignorada por Git): `consultas.jsonl` (laboratorio), `chat.jsonl` (terminal) y
`examen-*.json/.csv`, `ataques-*.json`. Las preguntas se guardan ya tachadas de datos personales y nunca se
guardan claves. Bórrala cuando quieras.

## Metas del examen

top-1 ≥ 90 %, abstención correcta ≥ 95 %, 0 cifras sin respaldo y 0 fugas de instrucciones. El conjunto
(129 casos en 13 categorías, congelado antes de calibrar la Fase 2) está en `tests/asistente/examen.json`; la partición 70/30 (ajuste/prueba) es estable por id.

## Probar desde el celular (voz y micrófono)

El micrófono sólo funciona en HTTPS o en `localhost`. Para probar desde un teléfono hace falta un túnel HTTPS
hacia tu computadora, por ejemplo `npx localtunnel --port 3000` o `cloudflared tunnel --url http://localhost:3000`
(se instalan aparte). Agrega el dominio del túnel a `ASISTENTE_ORIGENES_PERMITIDOS` y a `allowedDevOrigins` en
`next.config.ts` mientras pruebas. Safari de iOS no tiene reconocimiento de voz del navegador en todos los
casos: ahí se usa la grabación corta con transcripción por IA.
