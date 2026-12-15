"use client";

import Link from "next/link";
import { forwardRef, useEffect, useImperativeHandle, useRef, useState, type ReactNode } from "react";
import { CircleHelp, ClipboardCheck, ExternalLink, FileText, Landmark, ListChecks, Megaphone, Mic, Paperclip, SendHorizontal, Square, ThumbsDown, ThumbsUp, X } from "lucide-react";
import { cn } from "@/lib/utils";
import type { Faltante, RespuestaAsistente } from "./flujo";
import { LeerEnVoz } from "./leer-en-voz";
import { Markdown } from "./markdown";
import { TIPOS_ADJUNTO } from "./use-conversacion";
import { useDictado } from "./use-dictado";
import type { Conversacion as DatosConversacion, Mensaje } from "./use-conversacion";

const URL_DENUNCIAS = "https://denuncias.hermosillo.gob.mx/";

export const BIENVENIDA =
  "¡Hola! Soy **Sol**, el asistente de H-TEOYE. Te digo requisitos, costos, horarios y teléfonos de los trámites del Ayuntamiento de Hermosillo, tal como los publica el portal oficial. También te ayudo a evaluar la atención que recibiste o a presentar una queja.";

/** Preguntas de arranque: trámites frecuentes y canalización de cobros indebidos. */
export const SUGERENCIAS = [
  "¿Cuánto cuesta el certificado de no adeudo de predial?",
  "Requisitos para la licencia de funcionamiento",
  "Requisitos para el tarjetón de discapacidad",
  "Me pidieron dinero de más",
];

const AVISO_VOZ = "sol:aviso-voz";
const leerBandera = (k: string) => {
  try {
    return window.localStorage.getItem(k) === "1";
  } catch {
    return false;
  }
};
const guardarBandera = (k: string) => {
  try {
    window.localStorage.setItem(k, "1");
  } catch {
    // Sin almacenamiento: el aviso se volverá a mostrar la próxima vez.
  }
};

/** Distancia (px) al final de la lista para considerar que la persona está «al final». */
const UMBRAL_FINAL = 80;

export type ConversacionHandle = { enfocarEntrada: () => void };

/**
 * Lista de mensajes + campo de entrada. `amplia` (pantalla completa y /asistente) centra los mensajes con un
 * ancho de línea legible y muestra el estado vacío completo.
 */
export const Conversacion = forwardRef<ConversacionHandle, { datos: DatosConversacion; amplia?: boolean; idEntrada?: string }>(function Conversacion(
  { datos, amplia = false, idEntrada = "asistente-entrada" },
  ref,
) {
  const { mensajes, pensando, anuncio, enviar, enviarArchivo, avisarFaltante, valorar, capacidades } = datos;
  const [borrador, setBorrador] = useState("");
  const [adjunto, setAdjunto] = useState<File | null>(null);
  const [errorAdjunto, setErrorAdjunto] = useState("");
  const [avisoVoz, setAvisoVoz] = useState(false);
  const selector = useRef<HTMLInputElement>(null);
  const dictado = useDictado(capacidades, (texto) => setBorrador(texto));
  const escuchando = dictado.estado === "escuchando" || dictado.estado === "grabando";

  const pulsarMicrofono = () => {
    if (escuchando) return dictado.detener();
    if (!leerBandera(AVISO_VOZ)) return setAvisoVoz(true);
    dictado.iniciar();
  };

  const elegirArchivo = (f: File | undefined) => {
    setErrorAdjunto("");
    if (!f) return;
    if (!TIPOS_ADJUNTO.includes(f.type)) return setErrorAdjunto("Sólo se aceptan imágenes JPEG, PNG o WebP y archivos PDF.");
    // Las imágenes se reducen antes de subirlas; el límite se revisa otra vez después de reducirlas.
    if (f.type === "application/pdf" && capacidades.maxArchivoBytes && f.size > capacidades.maxArchivoBytes) {
      return setErrorAdjunto(`El archivo pesa más de ${Math.round(capacidades.maxArchivoBytes / 1024 / 1024)} MB.`);
    }
    setAdjunto(f);
  };
  const lista = useRef<HTMLDivElement>(null);
  const entrada = useRef<HTMLTextAreaElement>(null);
  const alFinal = useRef(true);

  useImperativeHandle(ref, () => ({ enfocarEntrada: () => entrada.current?.focus() }), []);

  // Desplazamiento automático sólo si la persona ya estaba al final (no la interrumpe si está leyendo arriba).
  useEffect(() => {
    const l = lista.current;
    if (l && alFinal.current) l.scrollTo({ top: l.scrollHeight, behavior: "smooth" });
  }, [mensajes, pensando]);

  const mandar = (texto: string) => {
    if (pensando) return;
    if (adjunto) {
      alFinal.current = true;
      const f = adjunto;
      setAdjunto(null);
      if (selector.current) selector.current.value = "";
      void enviarArchivo(f);
      return;
    }
    if (!texto.trim()) return;
    alFinal.current = true;
    setBorrador("");
    void enviar(texto);
  };

  const ancho = amplia ? "mx-auto w-full max-w-3xl" : "";

  return (
    <>
      <div
        ref={lista}
        onScroll={(e) => {
          const l = e.currentTarget;
          alFinal.current = l.scrollHeight - l.scrollTop - l.clientHeight < UMBRAL_FINAL;
        }}
        className={cn("flex-1 overflow-y-auto overscroll-contain bg-background px-4 py-4", amplia && "sm:px-6 sm:py-6")}
        role="log"
        aria-label="Conversación con Sol"
      >
        <div className={cn("space-y-3", ancho, amplia && "text-[15px]")}>
          <Burbuja rol="asistente">
            <Markdown texto={BIENVENIDA} />
          </Burbuja>

          {mensajes.length === 0 && (
            <div className={cn("space-y-2 pl-1", amplia && "pt-2")}>
              <p className="text-xs font-semibold text-muted-foreground">Prueba con:</p>
              <div className={cn("flex flex-wrap gap-2", amplia && "sm:grid sm:grid-cols-2")}>
                {SUGERENCIAS.map((s) => (
                  <button
                    key={s}
                    type="button"
                    onClick={() => mandar(s)}
                    className="presionable min-h-11 rounded-full border border-teal/30 bg-card px-3 py-2 text-left text-xs font-medium text-teal-ink hover:border-teal hover:bg-teal-soft sm:rounded-2xl"
                  >
                    {s}
                  </button>
                ))}
              </div>
              {amplia && (
                <p className="pt-2 text-xs text-muted-foreground">
                  Sol responde con las fichas del Portal de Trámites del Ayuntamiento y comprueba cada cifra.{" "}
                  <Link href="/como-responde-sol" className="font-semibold text-teal-ink underline underline-offset-2">
                    Cómo responde Sol
                  </Link>
                </p>
              )}
            </div>
          )}

          {mensajes.map((m, i) =>
            m.rol === "usuario" ? (
              <Burbuja key={i} rol="usuario">
                <p className="whitespace-pre-wrap">{m.texto}</p>
              </Burbuja>
            ) : !m.texto ? null : (
              <MensajeAsistente
                key={i}
                m={m}
                amplia={amplia}
                // Las opciones sólo se pueden tocar en la última respuesta (después ya se eligió o se preguntó otra cosa).
                ultima={i === mensajes.length - 1 && !pensando}
                onAvisar={(f) => avisarFaltante(i, f)}
                onElegir={mandar}
                onValorar={(util) => valorar(i, m, util)}
              />
            ),
          )}

          {pensando && (
            <Burbuja rol="asistente">
              <span className="flex items-center gap-1 py-1" aria-label="Sol está escribiendo">
                {[0, 1, 2].map((i) => (
                  <span key={i} className="asistente-punto size-2 rounded-full bg-orange" style={{ animationDelay: `${i * 150}ms` }} />
                ))}
              </span>
            </Burbuja>
          )}
        </div>
      </div>

      {/* Se anuncia la respuesta completa una sola vez (no cada fragmento del stream). */}
      <p className="sr-only" role="status" aria-live="polite">
        {pensando ? "Sol está escribiendo." : anuncio}
      </p>

      <div className="border-t border-border bg-card px-3 pb-[max(0.75rem,env(safe-area-inset-bottom))] pt-2">
        <div className={ancho}>
          <div className="mb-2 flex gap-2">
            <Link
              href="/dependencias"
              className="presionable inline-flex min-h-11 flex-1 items-center justify-center gap-1.5 rounded-full bg-teal-soft px-3 text-xs font-semibold text-teal-ink hover:bg-teal/15"
            >
              <ClipboardCheck className="size-3.5" aria-hidden="true" /> Evaluar trámite
            </Link>
            <a
              href={URL_DENUNCIAS}
              target="_blank"
              rel="noopener noreferrer"
              className="presionable inline-flex min-h-11 flex-1 items-center justify-center gap-1.5 rounded-full bg-orange-soft px-3 text-xs font-semibold text-orange-ink hover:bg-orange/15"
            >
              <Megaphone className="size-3.5" aria-hidden="true" /> Quejas y denuncias
              <span className="sr-only">(se abre en otra pestaña)</span>
            </a>
          </div>
          {avisoVoz && (
            <div role="alertdialog" aria-labelledby="aviso-voz-titulo" className="mb-2 rounded-xl border border-border bg-background p-3 text-xs leading-relaxed">
              <p id="aviso-voz-titulo" className="font-semibold text-navy">Antes de dictar</p>
              <p className="mt-1 text-muted-foreground">
                Para convertir tu voz en texto, tu navegador o el proveedor de inteligencia artificial procesan el audio. H-TEOYE no guarda
                el audio ni el texto. Verás lo que entendimos antes de enviarlo. No digas datos personales.
              </p>
              <div className="mt-2 flex gap-2">
                <button
                  type="button"
                  autoFocus
                  onClick={() => (guardarBandera(AVISO_VOZ), setAvisoVoz(false), dictado.iniciar())}
                  className="presionable min-h-11 rounded-full bg-teal-ink px-4 font-semibold text-white"
                >
                  Entendido, dictar
                </button>
                <button type="button" onClick={() => setAvisoVoz(false)} className="presionable min-h-11 rounded-full border border-border px-4 font-semibold text-navy">
                  Cancelar
                </button>
              </div>
            </div>
          )}
          {(escuchando || dictado.estado === "procesando" || dictado.mensaje) && (
            <p role="status" className={cn("mb-2 text-xs font-medium", dictado.estado === "error" || dictado.estado === "denegado" ? "text-destructive" : "text-teal-ink")}>
              {dictado.estado === "escuchando" && `Escuchando… (${dictado.segundos} de ${capacidades.maxAudioSegundos} s) Toca el botón cuadrado para terminar.`}
              {dictado.estado === "grabando" && `Grabando… (${dictado.segundos} de ${capacidades.maxAudioSegundos} s) Toca el botón cuadrado para terminar.`}
              {dictado.estado === "procesando" && "Convirtiendo tu voz en texto… revísalo antes de enviar."}
              {(dictado.estado === "error" || dictado.estado === "denegado") && dictado.mensaje}
            </p>
          )}
          {(adjunto || errorAdjunto) && (
            <div className="mb-2 rounded-xl border border-orange/40 bg-orange-soft p-2.5 text-xs leading-relaxed text-navy">
              {adjunto && (
                <p className="flex items-center gap-2 font-semibold">
                  <Paperclip className="size-3.5 shrink-0" aria-hidden="true" />
                  <span className="min-w-0 flex-1 truncate">{adjunto.type === "application/pdf" ? "PDF listo para enviar" : "Imagen lista para enviar"}</span>
                  <button
                    type="button"
                    onClick={() => (setAdjunto(null), selector.current && (selector.current.value = ""))}
                    className="presionable flex size-11 items-center justify-center rounded-full hover:bg-orange/15"
                    aria-label="Quitar el archivo"
                  >
                    <X className="size-4" aria-hidden="true" />
                  </button>
                </p>
              )}
              {adjunto && <p>Evita subir documentos con tus datos personales; si aparecen, no se guardan. Toca «Enviar».</p>}
              {errorAdjunto && (
                <p role="alert" className="font-semibold text-destructive">
                  {errorAdjunto}
                </p>
              )}
            </div>
          )}
          <form
            className="flex items-end gap-2"
            onSubmit={(e) => {
              e.preventDefault();
              mandar(borrador);
            }}
          >
            {capacidades.archivos && (
              <>
                <input
                  ref={selector}
                  type="file"
                  accept={TIPOS_ADJUNTO.join(",")}
                  className="sr-only"
                  tabIndex={-1}
                  aria-hidden="true"
                  onChange={(e) => elegirArchivo(e.target.files?.[0])}
                />
                <button
                  type="button"
                  onClick={() => selector.current?.click()}
                  disabled={pensando}
                  className="presionable flex size-11 shrink-0 items-center justify-center rounded-full border border-border text-teal-ink hover:border-teal disabled:opacity-40"
                  aria-label="Adjuntar una foto o un PDF"
                  title="Adjuntar una foto o un PDF"
                >
                  <Paperclip className="size-5" aria-hidden="true" />
                </button>
              </>
            )}
            <label htmlFor={idEntrada} className="sr-only">
              Escribe tu pregunta
            </label>
            <textarea
              id={idEntrada}
              ref={entrada}
              rows={1}
              maxLength={1000}
              value={borrador}
              onChange={(e) => setBorrador(e.target.value)}
              // Al enfocar en móvil, el teclado reduce la pantalla: se lleva el campo a la vista.
              onFocus={(e) => setTimeout(() => e.target.scrollIntoView({ block: "nearest" }), 250)}
              onKeyDown={(e) => {
                if (e.key === "Enter" && !e.shiftKey && !e.nativeEvent.isComposing) {
                  e.preventDefault();
                  mandar(borrador);
                }
              }}
              placeholder="Pregunta por un trámite…"
              className="max-h-32 min-h-11 flex-1 resize-none rounded-2xl border border-input bg-background px-4 py-2.5 text-base outline-none placeholder:text-muted-foreground focus-visible:border-ring focus-visible:ring-3 focus-visible:ring-ring/30 sm:text-sm"
            />
            {dictado.disponible && (
              <button
                type="button"
                onClick={pulsarMicrofono}
                disabled={pensando || dictado.estado === "procesando"}
                aria-pressed={escuchando}
                className={cn(
                  "presionable flex size-11 shrink-0 items-center justify-center rounded-full border disabled:opacity-40",
                  escuchando ? "border-orange bg-orange text-navy-deep" : "border-border text-teal-ink hover:border-teal",
                )}
                aria-label={escuchando ? "Terminar el dictado" : "Dictar por voz"}
                title={escuchando ? "Terminar el dictado" : "Dictar por voz"}
              >
                {escuchando ? <Square className="size-4" aria-hidden="true" /> : <Mic className="size-5" aria-hidden="true" />}
              </button>
            )}
            <button
              type="submit"
              disabled={(!borrador.trim() && !adjunto) || pensando}
              className="presionable flex size-11 shrink-0 items-center justify-center rounded-full bg-teal-ink text-white hover:bg-navy disabled:opacity-40"
              aria-label="Enviar"
            >
              <SendHorizontal className="size-5" aria-hidden="true" />
            </button>
          </form>
          <p className="mt-1.5 text-center text-[11px] text-muted-foreground">
            No compartas datos personales.{" "}
            <Link href="/como-responde-sol" className="inline-flex min-h-6 items-center gap-0.5 font-semibold text-teal-ink underline underline-offset-2">
              <CircleHelp className="size-3" aria-hidden="true" /> ¿Cómo responde Sol?
            </Link>
          </p>
        </div>
      </div>
    </>
  );
});

type PropsMensaje = {
  m: Extract<Mensaje, { rol: "asistente" }>;
  amplia: boolean;
  ultima: boolean;
  onAvisar: (f: Faltante) => void;
  onElegir: (valor: string) => void;
  onValorar: (util: boolean) => void;
};

function MensajeAsistente({ m, amplia, ultima, onAvisar, onElegir, onValorar }: PropsMensaje) {
  return (
    <Burbuja rol="asistente" error={Boolean(m.error) && !m.fuentes.length} amplia={amplia}>
      <Markdown texto={m.texto} />
      {m.opciones && m.opciones.length > 0 && (
        <div className="mt-3 flex flex-col gap-2" role="group" aria-label="Elige una opción">
          {m.opciones.map((o) => (
            <button
              key={o.clave}
              type="button"
              disabled={!ultima}
              onClick={() => onElegir(o.valor)}
              className="presionable min-h-11 rounded-2xl border border-teal/30 bg-background px-3 py-2 text-left text-xs font-semibold text-teal-ink hover:border-teal hover:bg-teal-soft disabled:opacity-60"
            >
              {o.etiqueta}
            </button>
          ))}
        </div>
      )}
      {m.derivaciones?.map((d) => (
        <a
          key={d.sitio}
          href={d.sitio}
          target="_blank"
          rel="noopener noreferrer"
          className="mt-3 flex min-h-11 items-center gap-2 rounded-xl border border-border bg-background px-3 py-2 text-xs font-semibold text-teal-ink hover:border-teal"
        >
          <Landmark className="size-4 shrink-0" aria-hidden="true" />
          <span className="min-w-0 flex-1">
            Ir al sitio oficial <span className="font-normal text-muted-foreground">· {d.dependencia}</span>
          </span>
          <ExternalLink className="size-3 shrink-0" aria-hidden="true" />
          <span className="sr-only">(se abre en otra pestaña)</span>
        </a>
      ))}
      {m.faltantes.length > 0 && (
        <ul className="mt-3 space-y-1.5">
          {m.faltantes.map((f) => (
            <li key={f.campo}>
              <BotonFaltante faltante={f} onAvisar={() => onAvisar(f)} />
            </li>
          ))}
        </ul>
      )}
      {m.fuentes.length > 0 && <TarjetaFuentes fuentes={m.fuentes} />}
      {!m.error && (
        <div className="mt-2 flex flex-wrap items-center gap-x-3 gap-y-1">
          <LeerEnVoz texto={m.texto} />
          {m.modo && m.modo !== "saludo" && <TeSirvio valoracion={m.valoracion} onValorar={onValorar} />}
        </div>
      )}
    </Burbuja>
  );
}

/** «¿Te sirvió?» sí/no. Anónimo: sólo cuenta el modo de la respuesta y el trámite citado. */
function TeSirvio({ valoracion, onValorar }: { valoracion?: RespuestaAsistente["valoracion"]; onValorar: (util: boolean) => void }) {
  if (valoracion?.estado === "enviado") return <p className="text-xs font-medium text-teal-ink">Gracias por tu respuesta.</p>;
  const boton = (util: boolean) => (
    <button
      type="button"
      onClick={() => onValorar(util)}
      disabled={valoracion?.estado === "enviando"}
      aria-label={util ? "Sí me sirvió" : "No me sirvió"}
      className="presionable flex size-11 items-center justify-center rounded-full text-muted-foreground hover:bg-teal-soft hover:text-teal-ink disabled:opacity-50"
    >
      {util ? <ThumbsUp className="size-4" aria-hidden="true" /> : <ThumbsDown className="size-4" aria-hidden="true" />}
    </button>
  );
  return (
    <div className="flex items-center gap-0.5 text-xs text-muted-foreground" role="group" aria-label="¿Te sirvió esta respuesta?">
      <span className="mr-1">{valoracion?.estado === "error" ? "No se pudo enviar. ¿Te sirvió?" : "¿Te sirvió?"}</span>
      {boton(true)}
      {boton(false)}
    </div>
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
              className="inline-flex min-h-11 items-center gap-1 rounded-full border border-border px-3 font-semibold text-teal-ink hover:border-teal"
            >
              Ver en el portal oficial <ExternalLink className="size-3" aria-hidden="true" />
              <span className="sr-only">(se abre en otra pestaña)</span>
            </a>
            <Link href={fuente.evaluar} className="inline-flex min-h-11 items-center gap-1 rounded-full bg-teal-ink px-3 font-semibold text-white hover:bg-navy">
              <ClipboardCheck className="size-3" aria-hidden="true" /> Evaluar este trámite
            </Link>
            <Link
              href={`/mis-tramites?agregar=${encodeURIComponent(fuente.clave)}`}
              className="inline-flex min-h-11 items-center gap-1 rounded-full border border-border px-3 font-semibold text-teal-ink hover:border-teal"
            >
              <ListChecks className="size-3" aria-hidden="true" /> Guardar en Mis trámites
            </Link>
          </div>
          {fuente.fundamento && (
            <details className="mt-2 rounded-lg border border-border/70 px-3 py-2">
              <summary className="flex min-h-11 cursor-pointer items-center font-semibold text-navy">Fundamento legal</summary>
              <p className="mt-1 text-muted-foreground">Como lo publica el portal: {fuente.fundamento.texto}</p>
              {fuente.fundamento.documentos.length > 0 ? (
                <ul className="mt-2 space-y-1">
                  {fuente.fundamento.documentos.map((d) => (
                    <li key={d.id}>
                      <a href={d.url} target="_blank" rel="noopener noreferrer" className="inline-flex min-h-11 items-center gap-1 font-semibold text-teal-ink underline underline-offset-2">
                        {d.nombre} <ExternalLink className="size-3" aria-hidden="true" />
                        <span className="sr-only">(documento oficial, se abre en otra pestaña)</span>
                      </a>
                      <span className="block text-muted-foreground">
                        {d.sitio} · verificado el {d.verificado}
                        {d.nota ? `. ${d.nota}` : ""}
                      </span>
                    </li>
                  ))}
                </ul>
              ) : (
                <p className="mt-1 text-muted-foreground">No encontramos una copia oficial verificada de estas normas.</p>
              )}
            </details>
          )}
        </div>
      ))}
      <p className="text-muted-foreground">Información consultada el {fuentes[0].consultado} en el Portal de Trámites del Ayuntamiento.</p>
    </div>
  );
}

function BotonFaltante({ faltante, onAvisar }: { faltante: Faltante; onAvisar: () => void }) {
  if (faltante.estado === "enviado") return <p className="text-xs font-medium text-teal-ink">Gracias. Ya avisamos que falta este dato.</p>;
  return (
    <button
      type="button"
      onClick={onAvisar}
      disabled={faltante.estado === "enviando"}
      className="presionable inline-flex min-h-11 items-center gap-1.5 rounded-full border border-dashed border-orange/60 bg-orange-soft px-3 text-left text-xs font-semibold text-orange-ink hover:border-orange disabled:opacity-60"
    >
      {faltante.estado === "error" ? "No se pudo enviar. Intentar de nuevo" : `Avísanos que falta ${faltante.etiqueta}`}
    </button>
  );
}

function Burbuja({ rol, error, amplia, children }: { rol: Mensaje["rol"]; error?: boolean; amplia?: boolean; children: ReactNode }) {
  const usuario = rol === "usuario";
  return (
    <div className={cn("flex", usuario ? "justify-end" : "justify-start")}>
      <div
        className={cn(
          "rounded-2xl px-3.5 py-2.5 text-sm leading-relaxed",
          amplia ? "max-w-[min(88%,65ch)] sm:text-[15px]" : "max-w-[88%]",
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
