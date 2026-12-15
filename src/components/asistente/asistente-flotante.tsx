"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import { useCallback, useEffect, useId, useRef, useState } from "react";
import { Link2, Maximize2, Minimize2, RotateCcw, X } from "lucide-react";
import { cn } from "@/lib/utils";
import { Conversacion, type ConversacionHandle } from "./conversacion";
import { useConversacionCompartida } from "./proveedor-conversacion";

/**
 * Asistente «Sol» en tres estados con la misma conversación:
 *  - burbuja: sólo el botón flotante;
 *  - panel: ventana lateral, no modal (se puede seguir usando la página);
 *  - completo: pantalla completa, modal (foco atrapado, Esc para salir).
 * En pantallas angostas (< 640 px) abrir lleva directo a pantalla completa. En /asistente no se muestra:
 * esa página ya es el asistente a pantalla completa.
 */
export type EstadoAsistente = "burbuja" | "panel" | "completo";

const MOVIL = "(max-width: 639px)";
const enfocables = 'a[href], button:not([disabled]), textarea:not([disabled]), input:not([disabled]), select:not([disabled]), [tabindex]:not([tabindex="-1"])';

export function AsistenteFlotante() {
  const ruta = usePathname();
  const datos = useConversacionCompartida();
  const [estado, setEstado] = useState<EstadoAsistente>("burbuja");
  const [movil, setMovil] = useState(false);
  const ventana = useRef<HTMLElement>(null);
  const conversacion = useRef<ConversacionHandle>(null);
  const boton = useRef<HTMLButtonElement>(null);
  const devolverFoco = useRef(false);
  const idTitulo = useId();

  useEffect(() => {
    const mq = window.matchMedia(MOVIL);
    const actualizar = () => setMovil(mq.matches);
    actualizar();
    mq.addEventListener("change", actualizar);
    return () => mq.removeEventListener("change", actualizar);
  }, []);

  // En móvil el panel no existe: siempre pantalla completa.
  const visible: EstadoAsistente = estado === "panel" && movil ? "completo" : estado;

  // Al cerrar, el foco vuelve al botón que abrió el asistente (después de que React pinte el cambio).
  useEffect(() => {
    if (visible === "burbuja" && devolverFoco.current) {
      devolverFoco.current = false;
      boton.current?.focus();
    }
  }, [visible]);

  const cerrar = useCallback(() => {
    devolverFoco.current = true;
    setEstado("burbuja");
  }, []);

  // Esc: de pantalla completa al panel (en escritorio) o a cerrar; del panel a cerrar.
  useEffect(() => {
    if (visible === "burbuja") return;
    conversacion.current?.enfocarEntrada();
    const alPulsar = (e: KeyboardEvent) => {
      if (e.key !== "Escape") return;
      e.preventDefault();
      if (visible === "completo" && !movil) setEstado("panel");
      else cerrar();
    };
    window.addEventListener("keydown", alPulsar);
    return () => window.removeEventListener("keydown", alPulsar);
  }, [visible, movil, cerrar]);

  // Pantalla completa: foco atrapado, sin desplazamiento de la página de fondo y altura visible (teclado móvil).
  useEffect(() => {
    if (visible !== "completo") return;
    const v = ventana.current;
    const atrapar = (e: KeyboardEvent) => {
      if (e.key !== "Tab" || !v) return;
      const lista = [...v.querySelectorAll<HTMLElement>(enfocables)].filter((x) => x.offsetParent !== null);
      if (!lista.length) return;
      const [primero, ultimo] = [lista[0], lista[lista.length - 1]];
      if (e.shiftKey && document.activeElement === primero) {
        e.preventDefault();
        ultimo.focus();
      } else if (!e.shiftKey && document.activeElement === ultimo) {
        e.preventDefault();
        primero.focus();
      }
    };
    const vv = window.visualViewport;
    const ajustarAlto = () => v?.style.setProperty("--alto-visible", `${Math.round(vv?.height ?? window.innerHeight)}px`);
    ajustarAlto();
    vv?.addEventListener("resize", ajustarAlto);
    const desbordeAnterior = document.body.style.overflow;
    document.body.style.overflow = "hidden";
    document.addEventListener("keydown", atrapar);
    return () => {
      document.removeEventListener("keydown", atrapar);
      vv?.removeEventListener("resize", ajustarAlto);
      document.body.style.overflow = desbordeAnterior;
    };
  }, [visible]);

  if (ruta === "/asistente") return null;

  const abierto = visible !== "burbuja";
  const completo = visible === "completo";

  return (
    <>
      <section
        ref={ventana}
        role="dialog"
        aria-modal={completo}
        aria-labelledby={idTitulo}
        hidden={!abierto}
        data-estado={visible}
        className={cn(
          "asistente-panel fixed z-50 flex-col overflow-hidden bg-card text-card-foreground",
          abierto ? "flex" : "hidden",
          completo
            ? "inset-x-0 top-0 h-[var(--alto-visible,100dvh)] pt-[env(safe-area-inset-top)]"
            : "rounded-[1.5rem] border border-border shadow-[0_24px_60px_-12px_rgba(6,38,43,0.45)] sm:bottom-28 sm:right-6 sm:h-[min(620px,calc(100dvh-9rem))] sm:w-[400px]",
        )}
      >
        <header className="flex items-center gap-2 bg-navy-deep px-3 py-2 text-white sm:px-4">
          {/* eslint-disable-next-line @next/next/no-img-element */}
          <img src="/marca/sol-asistente.svg" alt="" width={40} height={40} className="size-10 shrink-0" />
          <div className="min-w-0 flex-1">
            <h2 id={idTitulo} className="font-display text-base font-semibold leading-tight">
              Sol · Asistente H-TEOYE
            </h2>
            <p className="truncate text-xs text-white/70">Trámites, evaluaciones y denuncias</p>
          </div>
          {datos.mensajes.length > 0 && (
            <BotonIcono etiqueta="Nueva conversación" onClick={() => (datos.reiniciar(), conversacion.current?.enfocarEntrada())}>
              <RotateCcw className="size-4" aria-hidden="true" />
            </BotonIcono>
          )}
          {completo && (
            <Link
              href="/asistente"
              onClick={() => setEstado("burbuja")}
              className="presionable hidden size-11 items-center justify-center rounded-full text-white/80 hover:bg-white/10 hover:text-white sm:flex"
              aria-label="Abrir en su propia página (enlace para compartir)"
              title="Abrir en su propia página"
            >
              <Link2 className="size-4" aria-hidden="true" />
            </Link>
          )}
          {!movil && (
            <BotonIcono etiqueta={completo ? "Reducir a panel" : "Pantalla completa"} onClick={() => setEstado(completo ? "panel" : "completo")} expandido={completo}>
              {completo ? <Minimize2 className="size-4" aria-hidden="true" /> : <Maximize2 className="size-4" aria-hidden="true" />}
            </BotonIcono>
          )}
          <BotonIcono etiqueta="Cerrar asistente" onClick={cerrar}>
            <X className="size-5" aria-hidden="true" />
          </BotonIcono>
        </header>
        {abierto && <Conversacion ref={conversacion} datos={datos} amplia={completo} />}
      </section>

      {/* Burbuja: botón flotante con el sol. */}
      <button
        ref={boton}
        type="button"
        onClick={() => (abierto ? cerrar() : setEstado(movil ? "completo" : "panel"))}
        aria-expanded={abierto}
        aria-haspopup="dialog"
        aria-label={abierto ? "Cerrar asistente" : "Abrir asistente: pregunta por trámites, evaluaciones o denuncias"}
        className={cn(
          "asistente-boton group fixed bottom-[max(1rem,env(safe-area-inset-bottom))] right-[max(1rem,env(safe-area-inset-right))] z-50 size-16 rounded-full sm:bottom-6 sm:right-6 sm:size-20",
          "focus-visible:outline-none focus-visible:ring-4 focus-visible:ring-orange/50",
          (completo || (abierto && movil)) && "hidden",
        )}
      >
        {!abierto && (
          <span className="pointer-events-none absolute right-full top-1/2 mr-2 hidden -translate-y-1/2 whitespace-nowrap rounded-full bg-navy-deep px-3 py-1.5 text-xs font-semibold text-white opacity-0 shadow-lg transition-opacity duration-200 group-hover:opacity-100 sm:block">
            ¿Te ayudo con un trámite?
          </span>
        )}
        {/* eslint-disable-next-line @next/next/no-img-element */}
        <img src="/marca/sol-asistente.svg" alt="" width={80} height={80} className="size-full drop-shadow-[0_6px_14px_rgba(239,121,0,0.45)]" />
        {abierto && (
          <span className="absolute inset-0 m-auto flex size-9 items-center justify-center rounded-full bg-navy-deep/85 text-white">
            <X className="size-5" aria-hidden="true" />
          </span>
        )}
      </button>
    </>
  );
}

function BotonIcono({ etiqueta, onClick, expandido, children }: { etiqueta: string; onClick: () => void; expandido?: boolean; children: React.ReactNode }) {
  return (
    <button
      type="button"
      onClick={onClick}
      aria-label={etiqueta}
      title={etiqueta}
      {...(expandido !== undefined && { "aria-pressed": expandido })}
      className="presionable flex size-11 shrink-0 items-center justify-center rounded-full text-white/80 hover:bg-white/10 hover:text-white"
    >
      {children}
    </button>
  );
}
