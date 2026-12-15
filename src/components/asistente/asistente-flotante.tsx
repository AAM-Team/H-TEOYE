"use client";

import Link from "next/link";
import { useCallback, useEffect, useId, useRef, useState, type ReactNode } from "react";
import { CircleHelp, ClipboardCheck, ExternalLink, FileText, Megaphone, RotateCcw, SendHorizontal, X } from "lucide-react";
import { cn } from "@/lib/utils";
import { aplicarEvento, crearLectorNdjson, type Faltante, type RespuestaAsistente } from "./flujo";
import { Markdown } from "./markdown";

const URL_DENUNCIAS = "https://denuncias.hermosillo.gob.mx/";
/** Debe coincidir con el que exige src/app/api/asistente/route.ts. */
const ENCABEZADO = { "x-hteoye-asistente": "1" };

type Mensaje = { rol: "usuario"; texto: string } | ({ rol: "asistente" } & RespuestaAsistente);

const BIENVENIDA =
  "¡Hola! Soy **Sol**, el asistente de H-TEOYE. Te digo requisitos, costos, horarios y teléfonos de los trámites del Ayuntamiento de Hermosillo, tal como los publica el portal oficial. También te ayudo a evaluar la atención que recibiste o a presentar una queja.";

/** Preguntas de arranque: trámites frecuentes y canalización de cobros indebidos. */
const SUGERENCIAS = [
  "¿Cuánto cuesta el certificado de no adeudo de predial?",
  "Requisitos para la licencia de funcionamiento",
  "¿Puedo pagar el agua en línea?",
  "Requisitos para el tarjetón de discapacidad",
  "Me pidieron dinero de más",
  "Quiero evaluar un trámite",
];

export function AsistenteFlotante() {
  const [abierto, setAbierto] = useState(false);
  const [mensajes, setMensajes] = useState<Mensaje[]>([]);
  const [borrador, setBorrador] = useState("");
  const [pensando, setPensando] = useState(false);
  const controlador = useRef<AbortController | null>(null);
  const lista = useRef<HTMLDivElement>(null);
  const entrada = useRef<HTMLTextAreaElement>(null);
  const boton = useRef<HTMLButtonElement>(null);
  const idTitulo = useId();

  const cerrar = useCallback(() => {
    setAbierto(false);
    boton.current?.focus();
  }, []);

  useEffect(() => {
    if (!abierto) return;
    entrada.current?.focus();
    const alPulsar = (e: KeyboardEvent) => e.key === "Escape" && cerrar();
    window.addEventListener("keydown", alPulsar);
    return () => window.removeEventListener("keydown", alPulsar);
  }, [abierto, cerrar]);

  useEffect(() => {
    lista.current?.scrollTo({ top: lista.current.scrollHeight, behavior: "smooth" });
  }, [mensajes, pensando]);

  useEffect(() => () => controlador.current?.abort(), []);

  /** Actualiza la última respuesta del asistente. */
  const actualizarUltima = (f: (r: RespuestaAsistente) => RespuestaAsistente) =>
    setMensajes((m) => {
      const ultima = m.at(-1);
      if (ultima?.rol !== "asistente") return m;
      return [...m.slice(0, -1), { rol: "asistente", ...f(ultima) }];
    });

  async function enviar(texto: string) {
    const limpio = texto.trim();
    if (!limpio || pensando) return;
    const previos = mensajes.filter((m) => m.rol === "usuario" || (!m.error && m.texto.trim()));
    const historial: Mensaje[] = [...previos, { rol: "usuario", texto: limpio }];
    setMensajes(historial);
    setBorrador("");
    setPensando(true);

    controlador.current?.abort();
    const ctrl = new AbortController();
    controlador.current = ctrl;

    try {
      const r = await fetch("/api/asistente", {
        method: "POST",
        headers: { "content-type": "application/json", ...ENCABEZADO },
        body: JSON.stringify({ mensajes: historial.map((m) => ({ rol: m.rol, texto: m.texto })) }),
        signal: ctrl.signal,
      });
      if (!r.ok || !r.body) {
        const err = await r.json().catch(() => null);
        throw new Error(err?.error ?? "No pude responder en este momento.");
      }
      setMensajes((m) => [...m, { rol: "asistente", texto: "", fuentes: [], faltantes: [] }]);
      const lector = r.body.pipeThrough(new TextDecoderStream()).getReader();
      const ndjson = crearLectorNdjson();
      let recibido = "";
      while (true) {
        const { value, done } = await lector.read();
        const eventos = done ? ndjson.terminar() : ndjson.agregar(value);
        if (eventos.length) {
          for (const e of eventos) if (e.t === "texto") recibido += e.v;
          if (recibido) setPensando(false);
          actualizarUltima((ultima) => eventos.reduce(aplicarEvento, ultima));
        }
        if (done) break;
      }
      if (!recibido.trim()) throw new Error("No recibí respuesta. Intenta reformular tu pregunta.");
    } catch (e) {
      if ((e as Error).name === "AbortError") return;
      setMensajes((m) => [
        ...m.filter((x) => !(x.rol === "asistente" && !x.texto)),
        { rol: "asistente", texto: (e as Error).message, fuentes: [], faltantes: [], error: (e as Error).message },
      ]);
    } finally {
      if (controlador.current === ctrl) setPensando(false);
    }
  }

  /** «Avísanos que falta este dato»: aviso anónimo (trámite + campo), sin texto libre. */
  async function avisarFaltante(indice: number, faltante: Faltante) {
    const marcar = (estado: Faltante["estado"]) =>
      setMensajes((m) =>
        m.map((x, i) =>
          i === indice && x.rol === "asistente"
            ? { ...x, faltantes: x.faltantes.map((f) => (f.clave === faltante.clave && f.campo === faltante.campo ? { ...f, estado } : f)) }
            : x,
        ),
      );
    marcar("enviando");
    try {
      const r = await fetch("/api/asistente/faltante", {
        method: "POST",
        headers: { "content-type": "application/json", ...ENCABEZADO },
        body: JSON.stringify({ clave: faltante.clave, campo: faltante.campo }),
      });
      marcar(r.ok ? "enviado" : "error");
    } catch {
      marcar("error");
    }
  }

  function reiniciar() {
    controlador.current?.abort();
    setMensajes([]);
    setPensando(false);
    entrada.current?.focus();
  }

  return (
    <>
      {/* Ventana del chat */}
      <section
        role="dialog"
        aria-modal="false"
        aria-labelledby={idTitulo}
        hidden={!abierto}
        className={cn(
          "asistente-panel fixed z-50 flex-col",
          abierto ? "flex" : "hidden",
          " overflow-hidden rounded-[1.5rem] border border-border bg-card text-card-foreground shadow-[0_24px_60px_-12px_rgba(6,38,43,0.45)]",
          "inset-x-3 bottom-3 top-20 sm:inset-x-auto sm:right-6 sm:bottom-28 sm:top-auto sm:h-[min(620px,calc(100dvh-9rem))] sm:w-[400px]",
        )}
      >
        <header className="flex items-center gap-3 bg-navy-deep px-4 py-3 text-white">
          {/* eslint-disable-next-line @next/next/no-img-element */}
          <img src="/marca/sol-asistente.svg" alt="" className="size-10 shrink-0" />
          <div className="min-w-0 flex-1">
            <h2 id={idTitulo} className="font-display text-base font-semibold leading-tight">
              Sol · Asistente H-TEOYE
            </h2>
            <p className="truncate text-xs text-white/70">Trámites, evaluaciones y denuncias</p>
          </div>
          {mensajes.length > 0 && (
            <button
              type="button"
              onClick={reiniciar}
              className="presionable flex size-11 items-center justify-center rounded-full text-white/80 hover:bg-white/10 hover:text-white"
              aria-label="Nueva conversación"
              title="Nueva conversación"
            >
              <RotateCcw className="size-4" aria-hidden="true" />
            </button>
          )}
          <button
            type="button"
            onClick={cerrar}
            className="presionable flex size-11 items-center justify-center rounded-full text-white/80 hover:bg-white/10 hover:text-white"
            aria-label="Cerrar asistente"
          >
            <X className="size-5" aria-hidden="true" />
          </button>
        </header>

        <div ref={lista} className="flex-1 space-y-3 overflow-y-auto overscroll-contain bg-background px-4 py-4" aria-live="polite">
          <Burbuja rol="asistente">
            <Markdown texto={BIENVENIDA} />
          </Burbuja>

          {mensajes.length === 0 && (
            <div className="space-y-2 pl-1">
              <p className="text-xs font-semibold text-muted-foreground">Prueba con:</p>
              <div className="flex flex-wrap gap-2">
                {SUGERENCIAS.map((s) => (
                  <button
                    key={s}
                    type="button"
                    onClick={() => enviar(s)}
                    className="presionable min-h-11 rounded-full border border-teal/30 bg-card px-3 py-2 text-left text-xs font-medium text-teal-ink hover:border-teal hover:bg-teal-soft"
                  >
                    {s}
                  </button>
                ))}
              </div>
            </div>
          )}

          {mensajes.map((m, i) =>
            m.rol === "usuario" ? (
              <Burbuja key={i} rol="usuario">
                <p className="whitespace-pre-wrap">{m.texto}</p>
              </Burbuja>
            ) : !m.texto ? null : (
              <Burbuja key={i} rol="asistente" error={Boolean(m.error) && !m.fuentes.length}>
                <Markdown texto={m.texto} />
                {m.faltantes.length > 0 && (
                  <ul className="mt-3 space-y-1.5">
                    {m.faltantes.map((f) => (
                      <li key={f.campo}>
                        <BotonFaltante faltante={f} onAvisar={() => avisarFaltante(i, f)} />
                      </li>
                    ))}
                  </ul>
                )}
                {m.fuentes.length > 0 && <TarjetaFuentes fuentes={m.fuentes} />}
              </Burbuja>
            ),
          )}

          {pensando && (
            <Burbuja rol="asistente">
              <span className="flex items-center gap-1 py-1" role="status" aria-label="Sol está escribiendo">
                {[0, 1, 2].map((i) => (
                  <span key={i} className="asistente-punto size-2 rounded-full bg-orange" style={{ animationDelay: `${i * 150}ms` }} />
                ))}
              </span>
            </Burbuja>
          )}
        </div>

        <div className="border-t border-border bg-card px-3 pb-3 pt-2">
          <div className="mb-2 flex gap-2">
            <Link
              href="/dependencias"
              className="presionable inline-flex min-h-9 flex-1 items-center justify-center gap-1.5 rounded-full bg-teal-soft px-3 py-1.5 text-xs font-semibold text-teal-ink hover:bg-teal/15"
            >
              <ClipboardCheck className="size-3.5" aria-hidden="true" /> Evaluar trámite
            </Link>
            <a
              href={URL_DENUNCIAS}
              target="_blank"
              rel="noopener noreferrer"
              className="presionable inline-flex min-h-9 flex-1 items-center justify-center gap-1.5 rounded-full bg-orange-soft px-3 py-1.5 text-xs font-semibold text-orange-ink hover:bg-orange/15"
            >
              <Megaphone className="size-3.5" aria-hidden="true" /> Quejas y denuncias
              <span className="sr-only">(se abre en otra pestaña)</span>
            </a>
          </div>
          <form
            className="flex items-end gap-2"
            onSubmit={(e) => {
              e.preventDefault();
              enviar(borrador);
            }}
          >
            <label htmlFor="asistente-entrada" className="sr-only">
              Escribe tu pregunta
            </label>
            <textarea
              id="asistente-entrada"
              ref={entrada}
              rows={1}
              maxLength={1000}
              value={borrador}
              onChange={(e) => setBorrador(e.target.value)}
              onKeyDown={(e) => {
                if (e.key === "Enter" && !e.shiftKey && !e.nativeEvent.isComposing) {
                  e.preventDefault();
                  enviar(borrador);
                }
              }}
              placeholder="Pregunta por un trámite…"
              className="max-h-32 min-h-11 flex-1 resize-none rounded-2xl border border-input bg-background px-4 py-2.5 text-base outline-none placeholder:text-muted-foreground focus-visible:border-ring focus-visible:ring-3 focus-visible:ring-ring/30 sm:text-sm"
            />
            <button
              type="submit"
              disabled={!borrador.trim() || pensando}
              className="presionable flex size-11 shrink-0 items-center justify-center rounded-full bg-teal-ink text-white hover:bg-navy disabled:opacity-40"
              aria-label="Enviar"
            >
              <SendHorizontal className="size-5" aria-hidden="true" />
            </button>
          </form>
          <p className="mt-1.5 text-center text-[11px] text-muted-foreground">
            No compartas datos personales.{" "}
            <Link href="/como-responde-sol" className="inline-flex items-center gap-0.5 font-semibold text-teal-ink underline underline-offset-2">
              <CircleHelp className="size-3" aria-hidden="true" /> ¿Cómo responde Sol?
            </Link>
          </p>
        </div>
      </section>

      {/* Botón flotante con el sol */}
      <button
        ref={boton}
        type="button"
        onClick={() => (abierto ? cerrar() : setAbierto(true))}
        aria-expanded={abierto}
        aria-label={abierto ? "Cerrar asistente" : "Abrir asistente: pregunta por trámites, evaluaciones o denuncias"}
        className={cn(
          "asistente-boton group fixed bottom-[max(1rem,env(safe-area-inset-bottom))] right-[max(1rem,env(safe-area-inset-right))] z-50 size-16 rounded-full sm:bottom-6 sm:right-6 sm:size-20",
          "focus-visible:outline-none focus-visible:ring-4 focus-visible:ring-orange/50",
          abierto && "max-sm:hidden",
        )}
      >
        {!abierto && (
          <span className="pointer-events-none absolute right-full top-1/2 mr-2 hidden -translate-y-1/2 whitespace-nowrap rounded-full bg-navy-deep px-3 py-1.5 text-xs font-semibold text-white opacity-0 shadow-lg transition-opacity duration-200 group-hover:opacity-100 sm:block">
            ¿Te ayudo con un trámite?
          </span>
        )}
        {/* eslint-disable-next-line @next/next/no-img-element */}
        <img src="/marca/sol-asistente.svg" alt="" className="size-full drop-shadow-[0_6px_14px_rgba(239,121,0,0.45)]" />
        {abierto && (
          <span className="absolute inset-0 m-auto flex size-9 items-center justify-center rounded-full bg-navy-deep/85 text-white">
            <X className="size-5" aria-hidden="true" />
          </span>
        )}
      </button>
    </>
  );
}

/** Fuentes de la respuesta: trámite, enlace oficial, enlace para evaluarlo y fecha de consulta. */
function TarjetaFuentes({ fuentes }: { fuentes: RespuestaAsistente["fuentes"] }) {
  return (
    <div className="mt-3 space-y-2 rounded-xl border border-border bg-background p-3 text-xs leading-relaxed">
      {fuentes.map((fuente) => (
        <div key={fuente.clave}>
          <p className="flex items-start gap-1.5 font-semibold text-navy">
            <FileText className="mt-0.5 size-3.5 shrink-0 text-teal-ink" aria-hidden="true" />
            <span>
              Fuente: {fuente.nombre} <span className="font-normal text-muted-foreground">· {fuente.dependencia}</span>
            </span>
          </p>
          <div className="mt-1.5 flex flex-wrap gap-2">
            <a
              href={fuente.enlaceOficial}
              target="_blank"
              rel="noopener noreferrer"
              className="inline-flex min-h-9 items-center gap-1 rounded-full border border-border px-3 font-semibold text-teal-ink hover:border-teal"
            >
              Ver en el portal oficial <ExternalLink className="size-3" aria-hidden="true" />
              <span className="sr-only">(se abre en otra pestaña)</span>
            </a>
            <Link href={fuente.evaluar} className="inline-flex min-h-9 items-center gap-1 rounded-full bg-teal-ink px-3 font-semibold text-white hover:bg-navy">
              <ClipboardCheck className="size-3" aria-hidden="true" /> Evaluar este trámite
            </Link>
          </div>
        </div>
      ))}
      <p className="text-muted-foreground">Información consultada el {fuentes[0].consultado} en el Portal de Trámites del Ayuntamiento.</p>
    </div>
  );
}

function BotonFaltante({ faltante, onAvisar }: { faltante: Faltante; onAvisar: () => void }) {
  if (faltante.estado === "enviado") {
    return (
      <p className="text-xs font-medium text-teal-ink" role="status">
        Gracias. Ya avisamos que falta este dato.
      </p>
    );
  }
  return (
    <button
      type="button"
      onClick={onAvisar}
      disabled={faltante.estado === "enviando"}
      className="presionable inline-flex min-h-9 items-center gap-1.5 rounded-full border border-dashed border-orange/60 bg-orange-soft px-3 text-xs font-semibold text-orange-ink hover:border-orange disabled:opacity-60"
    >
      {faltante.estado === "error" ? "No se pudo enviar. Intentar de nuevo" : `Avísanos que falta ${faltante.etiqueta}`}
    </button>
  );
}

function Burbuja({ rol, error, children }: { rol: Mensaje["rol"]; error?: boolean; children: ReactNode }) {
  const usuario = rol === "usuario";
  return (
    <div className={cn("flex", usuario ? "justify-end" : "justify-start")}>
      <div
        className={cn(
          "max-w-[88%] rounded-2xl px-3.5 py-2.5 text-sm leading-relaxed",
          usuario
            ? "rounded-br-md bg-teal-ink text-white"
            : error
              ? "rounded-bl-md border border-destructive/30 bg-destructive/5 text-destructive"
              : "rounded-bl-md border border-border bg-card text-card-foreground",
        )}
      >
        {children}
      </div>
    </div>
  );
}
