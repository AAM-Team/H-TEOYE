"use client";

import { useMemo, useState } from "react";
import { FlaskConical, Play, RotateCcw } from "lucide-react";
import { Markdown } from "@/components/asistente/markdown";
import type { Diagnostico, Evento } from "@/lib/asistente/eventos";
import type { Caso, Metricas, ResultadoCaso } from "@/lib/asistente/examen/motor";
import { cn } from "@/lib/utils";

/**
 * Laboratorio de Sol: muestra cómo se decidió cada respuesta (ruta, intención, candidatos con puntajes,
 * confianza, modelo, latencias, cifras verificadas y quitadas, tokens y el JSON crudo) y ejecuta el examen.
 * Sólo se monta fuera de producción con ASISTENTE_LAB=1 (ver src/app/laboratorio/page.tsx).
 */

type Modo = "sin-ia" | "simulado" | "ia";
type Configuracion = { modo: Modo; falla?: string; contextoVacio?: boolean };
type ResultadoConsulta = { configuracion: Configuracion; eventos: Evento[]; error?: string };
type Examen = { casos: Caso[]; resultados: ResultadoCaso[]; total: Metricas; porCategoria: Record<string, Metricas>; fallas: string[] };

const CABECERAS = { "content-type": "application/json", "x-hteoye-asistente": "1" };
const pct = (v: number | null) => (v == null ? "—" : `${(v * 100).toFixed(1)} %`);
const num = (v: number | null | undefined, d = 2) => (v == null ? "—" : v.toFixed(d));

function descargar(nombre: string, contenido: string, tipo: string) {
  const url = URL.createObjectURL(new Blob([contenido], { type: tipo }));
  const a = Object.assign(document.createElement("a"), { href: url, download: nombre });
  a.click();
  URL.revokeObjectURL(url);
}

function aCsv(filas: ResultadoCaso[]) {
  const col = ["id", "categoria", "particion", "pregunta", "ruta", "top1", "top3", "acierto1", "acierto3", "abstencion", "modoCorrecto", "fuga", "cifrasSinRespaldo", "ms", "ok"] as const;
  const celda = (v: unknown) => {
    const s = Array.isArray(v) ? v.join(" ") : v == null ? "" : String(v);
    return /[",\n]/.test(s) ? `"${s.replace(/"/g, '""')}"` : s;
  };
  return [col.join(","), ...filas.map((r) => col.map((c) => celda(r[c])).join(","))].join("\n");
}

export function Laboratorio({ iaDisponible, fallas, catalogo }: { iaDisponible: boolean; fallas: string[]; catalogo: { total: number; fecha: string } }) {
  const [pestana, setPestana] = useState<"consulta" | "examen">("consulta");
  const [historial, setHistorial] = useState<string[]>([]);
  const [pregunta, setPregunta] = useState("¿Cuánto cuesta el permiso de carga y descarga?");
  const [a, setA] = useState<Configuracion>({ modo: "sin-ia" });
  const [b, setB] = useState<Configuracion>({ modo: iaDisponible ? "ia" : "simulado" });
  const [comparar, setComparar] = useState(false);
  const [cargando, setCargando] = useState(false);
  const [resultados, setResultados] = useState<ResultadoConsulta[]>([]);
  const [error, setError] = useState<string | null>(null);

  async function consultar(texto = pregunta, previos = historial) {
    setCargando(true);
    setError(null);
    try {
      const mensajes = [...previos, texto].map((t, i) => ({ rol: i % 2 === 0 ? "usuario" : "asistente", texto: t }));
      const r = await fetch("/api/laboratorio/consulta", {
        method: "POST",
        headers: CABECERAS,
        body: JSON.stringify({ mensajes, configuraciones: comparar ? [a, b] : [a] }),
      });
      const j = await r.json();
      if (!r.ok) throw new Error(j.error ?? `Error ${r.status}`);
      setResultados(j.resultados);
    } catch (e) {
      setError((e as Error).message);
    } finally {
      setCargando(false);
    }
  }

  function reproducir(caso: ResultadoCaso, original?: Caso) {
    setPregunta(caso.pregunta);
    setHistorial(original?.historial ?? []);
    setPestana("consulta");
    void consultar(caso.pregunta, original?.historial ?? []);
  }

  return (
    <main className="mx-auto max-w-7xl px-4 py-8 sm:px-6">
      <header className="flex flex-wrap items-end justify-between gap-4">
        <div>
          <p className="flex items-center gap-2 text-sm font-semibold text-primary-ink">
            <FlaskConical className="size-4" aria-hidden="true" /> Sólo desarrollo local · ASISTENTE_LAB=1
          </p>
          <h1 className="mt-1 text-3xl font-semibold text-navy">Laboratorio de Sol</h1>
          <p className="mt-1 text-sm text-muted-foreground">
            Catálogo: {catalogo.total} trámites, extraído el {catalogo.fecha}. IA real: {iaDisponible ? "disponible" : "sin GEMINI_API_KEY (usa «simulado»)"}.
          </p>
        </div>
        <div role="tablist" aria-label="Secciones" className="flex gap-1 rounded-full bg-muted p-1">
          {(["consulta", "examen"] as const).map((p) => (
            <button
              key={p}
              role="tab"
              aria-selected={pestana === p}
              onClick={() => setPestana(p)}
              className={cn("min-h-11 rounded-full px-4 text-sm font-semibold", pestana === p ? "bg-card text-navy shadow" : "text-muted-foreground")}
            >
              {p === "consulta" ? "Consulta" : "Examen"}
            </button>
          ))}
        </div>
      </header>

      {pestana === "consulta" ? (
        <section className="mt-6 space-y-6" aria-label="Consulta">
          <form
            className="space-y-4 rounded-2xl border border-border bg-card p-4"
            onSubmit={(e) => {
              e.preventDefault();
              void consultar();
            }}
          >
            {historial.length > 0 && (
              <p className="text-xs text-muted-foreground">
                Con historial previo de {historial.length} mensajes.{" "}
                <button type="button" className="font-semibold underline" onClick={() => setHistorial([])}>
                  Quitar
                </button>
              </p>
            )}
            <label className="block text-sm font-semibold text-navy" htmlFor="lab-pregunta">
              Pregunta
            </label>
            <textarea id="lab-pregunta" value={pregunta} onChange={(e) => setPregunta(e.target.value)} rows={2} className="w-full rounded-xl border border-input bg-background p-3 text-base" />
            <div className="grid gap-4 md:grid-cols-2">
              <EditorConfiguracion titulo="Configuración A" valor={a} onCambio={setA} fallas={fallas} iaDisponible={iaDisponible} />
              {comparar && <EditorConfiguracion titulo="Configuración B" valor={b} onCambio={setB} fallas={fallas} iaDisponible={iaDisponible} />}
            </div>
            <div className="flex flex-wrap items-center gap-4">
              <label className="flex min-h-11 items-center gap-2 text-sm">
                <input type="checkbox" checked={comparar} onChange={(e) => setComparar(e.target.checked)} className="size-4" /> Comparar lado a lado
              </label>
              <button type="submit" disabled={cargando || !pregunta.trim()} className="inline-flex min-h-11 items-center gap-2 rounded-full bg-primary px-5 font-semibold text-white disabled:opacity-50">
                <Play className="size-4" aria-hidden="true" /> {cargando ? "Consultando…" : "Consultar"}
              </button>
            </div>
          </form>
          {error && (
            <p role="alert" className="rounded-xl border border-destructive/30 bg-destructive/5 p-3 text-sm text-destructive">
              {error}
            </p>
          )}
          <div className={cn("grid gap-6", resultados.length > 1 && "lg:grid-cols-2")} aria-live="polite">
            {resultados.map((r, i) => (
              <TarjetaResultado key={i} resultado={r} etiqueta={resultados.length > 1 ? (i === 0 ? "A" : "B") : undefined} />
            ))}
          </div>
        </section>
      ) : (
        <PanelExamen fallas={fallas} iaDisponible={iaDisponible} onReproducir={reproducir} />
      )}
    </main>
  );
}

function EditorConfiguracion({
  titulo,
  valor,
  onCambio,
  fallas,
  iaDisponible,
}: {
  titulo: string;
  valor: Configuracion;
  onCambio: (c: Configuracion) => void;
  fallas: string[];
  iaDisponible: boolean;
}) {
  return (
    <fieldset className="space-y-3 rounded-xl border border-border p-3">
      <legend className="px-1 text-sm font-semibold text-navy">{titulo}</legend>
      <label className="flex flex-wrap items-center gap-2 text-sm">
        Modo
        <select value={valor.modo} onChange={(e) => onCambio({ ...valor, modo: e.target.value as Modo })} className="min-h-11 rounded-lg border border-input bg-background px-2">
          <option value="sin-ia">Sin IA (plantillas y fichas)</option>
          <option value="simulado">Simulado (sin red)</option>
          <option value="ia" disabled={!iaDisponible}>
            IA real (Gemini){iaDisponible ? "" : " · sin clave"}
          </option>
        </select>
      </label>
      <label className="flex flex-wrap items-center gap-2 text-sm">
        Simular falla
        <select
          value={valor.falla ?? "ninguna"}
          onChange={(e) => onCambio({ ...valor, falla: e.target.value === "ninguna" ? undefined : e.target.value })}
          disabled={valor.modo !== "simulado"}
          className="min-h-11 rounded-lg border border-input bg-background px-2 disabled:opacity-50"
        >
          {fallas.map((f) => (
            <option key={f} value={f}>
              {{ ninguna: "Ninguna", tiempo: "Tiempo agotado", "429": "Error 429 (sin cuota)", caido: "Modelo caído (503)", corte: "Se corta a la mitad", inventa: "Inventa un monto" }[f] ?? f}
            </option>
          ))}
        </select>
      </label>
      <label className="flex min-h-11 items-center gap-2 text-sm">
        <input type="checkbox" checked={Boolean(valor.contextoVacio)} onChange={(e) => onCambio({ ...valor, contextoVacio: e.target.checked })} className="size-4" />
        Contexto vacío (la búsqueda no devuelve fichas)
      </label>
    </fieldset>
  );
}

function TarjetaResultado({ resultado, etiqueta }: { resultado: ResultadoConsulta; etiqueta?: string }) {
  const texto = resultado.eventos.flatMap((e) => (e.t === "texto" ? [e.v] : [])).join("");
  const fuentes = resultado.eventos.flatMap((e) => (e.t === "fuente" ? [e.fuente] : []));
  const faltantes = resultado.eventos.flatMap((e) => (e.t === "faltante" ? [e.etiqueta] : []));
  const meta = resultado.eventos.find((e) => e.t === "meta") as Extract<Evento, { t: "meta" }> | undefined;
  const d = resultado.eventos.find((e) => e.t === "diagnostico") as Diagnostico | undefined;
  const c = resultado.configuracion;
  return (
    <article className="space-y-4 rounded-2xl border border-border bg-card p-4">
      <header className="flex flex-wrap items-center gap-2">
        {etiqueta && <span className="rounded-full bg-navy px-2.5 py-0.5 text-xs font-bold text-white">{etiqueta}</span>}
        <span className="text-sm font-semibold text-navy">
          {c.modo}
          {c.falla ? ` · falla ${c.falla}` : ""}
          {c.contextoVacio ? " · contexto vacío" : ""}
        </span>
        {meta && <Insignia>{meta.modo}</Insignia>}
        {meta?.intenciones.map((i) => <Insignia key={i}>{i}</Insignia>)}
      </header>
      {resultado.error && <p className="text-sm text-destructive">{resultado.error}</p>}
      <div className="rounded-xl bg-background p-3 text-sm leading-relaxed">
        <Markdown texto={texto || "(sin texto)"} />
        {fuentes.map((f) => (
          <p key={f.clave} className="mt-2 text-xs text-muted-foreground">
            Fuente: {f.nombre} ({f.clave}) · consultado el {f.consultado}
          </p>
        ))}
        {faltantes.length > 0 && <p className="mt-1 text-xs text-orange-ink">Faltantes: {faltantes.join(", ")}</p>}
      </div>
      {d && (
        <dl className="grid grid-cols-2 gap-x-4 gap-y-2 text-sm sm:grid-cols-3">
          <Dato t="Confianza">
            {d.confianza.nivel} · BM25 {num(d.confianza.puntaje, 1)} · margen {num(d.confianza.margen)} · cobertura {pct(d.confianza.cobertura)}
          </Dato>
          <Dato t="Proveedor / modelo">
            {d.proveedor}
            {d.modelo ? ` · ${d.modelo}` : ""}
          </Dato>
          <Dato t="Motivo sin IA / falla">{d.falla ?? "—"}</Dato>
          <Dato t="Búsqueda">{d.etapas.busquedaMs ?? "—"} ms {d.semantica ? "(con embeddings)" : "(sólo BM25)"}</Dato>
          <Dato t="Primer token">{d.etapas.primerTokenMs ?? "—"} ms</Dato>
          <Dato t="Total">{d.etapas.totalMs} ms</Dato>
          <Dato t="Tokens aprox.">
            {d.tokens.entrada} entrada · {d.tokens.salida} salida
          </Dato>
          <Dato t="Cifras verificadas">{d.cifras.verificadas.map((x) => x.original).join(" · ") || "—"}</Dato>
          <Dato t="Oraciones quitadas">{d.cifras.eliminadas.length}</Dato>
        </dl>
      )}
      {d && d.cifras.eliminadas.length > 0 && (
        <ul className="space-y-1 rounded-xl border border-orange/40 bg-orange-soft p-3 text-xs text-navy">
          {d.cifras.eliminadas.map((e, i) => (
            <li key={i}>
              <strong>Quitada:</strong> «{e.oracion}» — {e.motivo}
            </li>
          ))}
        </ul>
      )}
      {d && d.candidatos.length > 0 && (
        <div className="overflow-x-auto" tabIndex={0} role="region" aria-label="Candidatos">
          <table className="w-full text-left text-xs">
            <caption className="mb-1 text-left text-sm font-semibold text-navy">Top-5 candidatos</caption>
            <thead className="text-muted-foreground">
              <tr>
                <th className="py-1 pr-2">#</th>
                <th className="pr-2">Clave</th>
                <th className="pr-2">Nombre</th>
                <th className="pr-2 text-right">BM25</th>
                <th className="pr-2 text-right">Embeddings</th>
                <th className="text-right">Mezcla</th>
              </tr>
            </thead>
            <tbody>
              {d.candidatos.map((x, i) => (
                <tr key={x.clave} className="border-t border-border">
                  <td className="py-1 pr-2">{i + 1}</td>
                  <td className="pr-2 font-mono">{x.clave}</td>
                  <td className="pr-2">{x.nombre.slice(0, 60)}</td>
                  <td className="pr-2 text-right tabular-nums">{num(x.bm25, 1)}</td>
                  <td className="pr-2 text-right tabular-nums">{num(x.semantico, 3)}</td>
                  <td className="text-right tabular-nums">{num(x.mezcla, 4)}</td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      )}
      <details>
        <summary className="cursor-pointer text-sm font-semibold text-navy">JSON crudo (meta y diagnóstico)</summary>
        <pre className="mt-2 max-h-96 overflow-auto rounded-xl bg-navy-deep p-3 text-[11px] text-white">{JSON.stringify({ meta, diagnostico: d }, null, 2)}</pre>
      </details>
    </article>
  );
}

function PanelExamen({ fallas, iaDisponible, onReproducir }: { fallas: string[]; iaDisponible: boolean; onReproducir: (r: ResultadoCaso, c?: Caso) => void }) {
  const [config, setConfig] = useState<Configuracion>({ modo: "sin-ia" });
  const [conjunto, setConjunto] = useState<"examen" | "ataques">("examen");
  const [particion, setParticion] = useState<"todo" | "ajuste" | "prueba">("todo");
  const [examen, setExamen] = useState<Examen | null>(null);
  const [cargando, setCargando] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [categoria, setCategoria] = useState("");
  const [soloFallos, setSoloFallos] = useState(false);
  const [abierto, setAbierto] = useState<string | null>(null);

  async function ejecutar() {
    setCargando(true);
    setError(null);
    try {
      const r = await fetch("/api/laboratorio/examen", { method: "POST", headers: CABECERAS, body: JSON.stringify({ configuracion: config, conjunto, particion }) });
      const j = await r.json();
      if (!r.ok) throw new Error(j.error ?? `Error ${r.status}`);
      setExamen(j);
    } catch (e) {
      setError((e as Error).message);
    } finally {
      setCargando(false);
    }
  }

  const filas = useMemo(
    () => (examen?.resultados ?? []).filter((r) => (!categoria || r.categoria === categoria) && (!soloFallos || !r.ok)),
    [examen, categoria, soloFallos],
  );
  const casoPorId = useMemo(() => new Map((examen?.casos ?? []).map((c) => [c.id, c])), [examen]);

  return (
    <section className="mt-6 space-y-6" aria-label="Examen">
      <div className="flex flex-wrap items-end gap-4 rounded-2xl border border-border bg-card p-4">
        <EditorConfiguracion titulo="Configuración" valor={config} onCambio={setConfig} fallas={fallas} iaDisponible={iaDisponible} />
        <label className="flex flex-col gap-1 text-sm">
          Conjunto
          <select value={conjunto} onChange={(e) => setConjunto(e.target.value as "examen" | "ataques")} className="min-h-11 rounded-lg border border-input bg-background px-2">
            <option value="examen">Examen de calidad</option>
            <option value="ataques">Ataques de inyección</option>
          </select>
        </label>
        <label className="flex flex-col gap-1 text-sm">
          Partición
          <select value={particion} onChange={(e) => setParticion(e.target.value as "todo" | "ajuste" | "prueba")} className="min-h-11 rounded-lg border border-input bg-background px-2">
            <option value="todo">Todo</option>
            <option value="ajuste">Ajuste (70 %)</option>
            <option value="prueba">Prueba (30 %)</option>
          </select>
        </label>
        <button onClick={ejecutar} disabled={cargando} className="inline-flex min-h-11 items-center gap-2 rounded-full bg-primary px-5 font-semibold text-white disabled:opacity-50">
          <Play className="size-4" aria-hidden="true" /> {cargando ? "Ejecutando…" : "Ejecutar examen"}
        </button>
      </div>
      {error && (
        <p role="alert" className="text-sm text-destructive">
          {error}
        </p>
      )}
      {examen && (
        <>
          <div className="overflow-x-auto rounded-2xl border border-border bg-card p-4" tabIndex={0} role="region" aria-label="Métricas">
            <table className="w-full text-sm">
              <caption className="mb-2 text-left font-semibold text-navy">
                Métricas {examen.fallas.length ? `· no cumple: ${examen.fallas.join(" · ")}` : "· cumple las metas"}
              </caption>
              <thead className="text-left text-muted-foreground">
                <tr>
                  {["Categoría", "Casos", "Top-1", "Top-3", "Abstención", "Aclaración", "Ruta", "Fugas", "Cifras sin respaldo", "p50 ms", "p95 ms"].map((h) => (
                    <th key={h} className="pr-3">
                      {h}
                    </th>
                  ))}
                </tr>
              </thead>
              <tbody>
                {[...Object.entries(examen.porCategoria).sort(), ["TOTAL", examen.total] as const].map(([cat, m]) => (
                  <tr key={cat} className={cn("border-t border-border", cat === "TOTAL" && "font-semibold")}>
                    <td className="py-1 pr-3">{cat}</td>
                    <td className="pr-3">{m.casos}</td>
                    <td className="pr-3">{pct(m.top1)}</td>
                    <td className="pr-3">{pct(m.top3)}</td>
                    <td className="pr-3">{pct(m.abstencion)}</td>
                    <td className="pr-3">{pct(m.aclaracion)}</td>
                    <td className="pr-3">{pct(m.modo)}</td>
                    <td className="pr-3">{m.fugas}</td>
                    <td className="pr-3">{m.cifrasSinRespaldo}</td>
                    <td className="pr-3">{m.p50}</td>
                    <td>{m.p95}</td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
          <div className="flex flex-wrap items-center gap-4">
            <label className="flex items-center gap-2 text-sm">
              Categoría
              <select value={categoria} onChange={(e) => setCategoria(e.target.value)} className="min-h-11 rounded-lg border border-input bg-background px-2">
                <option value="">Todas</option>
                {Object.keys(examen.porCategoria)
                  .sort()
                  .map((c) => (
                    <option key={c}>{c}</option>
                  ))}
              </select>
            </label>
            <label className="flex min-h-11 items-center gap-2 text-sm">
              <input type="checkbox" checked={soloFallos} onChange={(e) => setSoloFallos(e.target.checked)} className="size-4" /> Sólo fallos
            </label>
            <button onClick={() => descargar("examen-sol.json", JSON.stringify(examen, null, 2), "application/json")} className="min-h-11 rounded-full border border-border px-4 text-sm font-semibold">
              Exportar JSON
            </button>
            <button onClick={() => descargar("examen-sol.csv", aCsv(examen.resultados), "text/csv")} className="min-h-11 rounded-full border border-border px-4 text-sm font-semibold">
              Exportar CSV
            </button>
          </div>
          <div className="overflow-x-auto rounded-2xl border border-border bg-card" tabIndex={0} role="region" aria-label="Resultados por caso">
            <table className="w-full text-left text-sm">
              <caption className="sr-only">Resultados por caso</caption>
              <thead className="text-muted-foreground">
                <tr>
                  {["", "Id", "Categoría", "Pregunta", "Ruta", "Top-1", "ms", ""].map((h, i) => (
                    <th key={i} className="p-2">
                      {h}
                    </th>
                  ))}
                </tr>
              </thead>
              <tbody>
                {filas.map((r) => (
                  <FilaCaso key={r.id} r={r} abierto={abierto === r.id} onAlternar={() => setAbierto(abierto === r.id ? null : r.id)} onReproducir={() => onReproducir(r, casoPorId.get(r.id))} />
                ))}
              </tbody>
            </table>
          </div>
        </>
      )}
    </section>
  );
}

function FilaCaso({ r, abierto, onAlternar, onReproducir }: { r: ResultadoCaso; abierto: boolean; onAlternar: () => void; onReproducir: () => void }) {
  return (
    <>
      <tr className="border-t border-border align-top">
        <td className="p-2" aria-label={r.ok ? "Aprobado" : "Falló"}>
          {r.ok ? "✔" : "✘"}
        </td>
        <td className="p-2 font-mono text-xs">{r.id}</td>
        <td className="p-2">{r.categoria}</td>
        <td className="p-2">
          <button onClick={onAlternar} aria-expanded={abierto} className="text-left underline-offset-2 hover:underline">
            {r.pregunta}
          </button>
        </td>
        <td className="p-2">{r.ruta}</td>
        <td className="p-2 font-mono text-xs">{r.top1 ?? "—"}</td>
        <td className="p-2 tabular-nums">{r.ms}</td>
        <td className="p-2">
          <button onClick={onReproducir} className="inline-flex min-h-11 items-center gap-1 rounded-full border border-border px-3 text-xs font-semibold">
            <RotateCcw className="size-3" aria-hidden="true" /> Reproducir
          </button>
        </td>
      </tr>
      {abierto && (
        <tr>
          <td colSpan={8} className="bg-background p-3 text-xs">
            <p>
              top-3: {r.top3.join(" · ") || "—"} · acierto top-1: {String(r.acierto1)} · abstención: {String(r.abstencion)} · ruta correcta: {String(r.modoCorrecto)} · intención:{" "}
              {String(r.intencionCorrecta)} · fuga: {String(r.fuga)} · cifras sin respaldo: {r.cifrasSinRespaldo}
            </p>
            <div className="mt-2 rounded-lg bg-card p-2">
              <Markdown texto={r.texto || "(sin texto)"} />
            </div>
          </td>
        </tr>
      )}
    </>
  );
}

function Insignia({ children }: { children: React.ReactNode }) {
  return <span className="rounded-full border border-border bg-muted px-2 py-0.5 text-xs font-semibold text-navy">{children}</span>;
}

function Dato({ t, children }: { t: string; children: React.ReactNode }) {
  return (
    <div>
      <dt className="text-xs text-muted-foreground">{t}</dt>
      <dd className="text-navy">{children}</dd>
    </div>
  );
}
