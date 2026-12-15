/**
 * Prueba de carga contra el sitio en marcha, para ver los límites de uso en acción.
 *
 *   npm run asistente:carga                                    # http://localhost:3000, 20 a la vez
 *   npm run asistente:carga -- --sitio http://localhost:3005 --concurrentes 20 --rondas 2
 *
 * Todas las peticiones salen de la misma «persona» (misma IP simulada en X-Forwarded-For, que en desarrollo es
 * de confianza): se espera que las primeras pasen y las demás reciban 429 por el límite de ráfaga (8 por minuto).
 * Usa preguntas con respuesta directa, así que no gasta cuota de IA.
 * Nunca la ejecutes contra producción.
 */
import { argumento } from "./comun";

const PREGUNTAS = ["horario de la vacuna antirrábica", "requisitos para el tarjetón de discapacidad", "¿Cuánto cuesta el permiso de carga y descarga?"];

async function main() {
  const sitio = argumento("sitio", "http://localhost:3000")!.replace(/\/+$/, "");
  if (!/^http:\/\/(localhost|127\.0\.0\.1)(:\d+)?$/.test(sitio)) throw new Error("Por seguridad, la prueba de carga sólo corre contra localhost.");
  const n = Number(argumento("concurrentes", "20"));
  const rondas = Number(argumento("rondas", "1"));
  const ip = `10.250.${Math.floor(Math.random() * 250)}.${Math.floor(Math.random() * 250)}`;
  const cabeceras = { origin: sitio, "sec-fetch-site": "same-origin", "x-hteoye-asistente": "1", "content-type": "application/json", "x-forwarded-for": ip, "x-real-ip": ip };
  for (let ronda = 1; ronda <= rondas; ronda++) {
    const inicio = performance.now();
    const resultados = await Promise.all(
      Array.from({ length: n }, async (_, i) => {
        const t0 = performance.now();
        const r = await fetch(`${sitio}/api/asistente`, {
          method: "POST",
          headers: cabeceras,
          body: JSON.stringify({ mensajes: [{ rol: "usuario", texto: PREGUNTAS[i % PREGUNTAS.length] }] }),
        });
        await r.text();
        return { estado: r.status, ms: performance.now() - t0, reintentar: r.headers.get("retry-after") };
      }),
    );
    const porEstado = new Map<number, number>();
    for (const r of resultados) porEstado.set(r.estado, (porEstado.get(r.estado) ?? 0) + 1);
    const ms = resultados.map((r) => r.ms).sort((a, b) => a - b);
    console.log(
      `Ronda ${ronda}: ${n} peticiones en ${(performance.now() - inicio).toFixed(0)} ms · ` +
        [...porEstado].map(([e, c]) => `${c} × ${e}`).join(" · ") +
        ` · p50 ${ms[Math.floor(n / 2)].toFixed(0)} ms · máx ${ms.at(-1)!.toFixed(0)} ms` +
        (resultados.find((r) => r.reintentar) ? ` · retry-after ${resultados.find((r) => r.reintentar)!.reintentar} s` : ""),
    );
  }
  console.log("\nLímites esperados (src/app/api/asistente/route.ts): 8 por minuto y 60 por hora por IP, y un tope diario global.");
}

main().catch((e) => {
  console.error(e instanceof Error ? e.message : e);
  process.exitCode = 1;
});
