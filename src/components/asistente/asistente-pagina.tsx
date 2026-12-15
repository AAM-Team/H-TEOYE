"use client";

import { Conversacion } from "./conversacion";
import { useConversacionCompartida } from "./proveedor-conversacion";

/** Sol a pantalla completa en su propia página (/asistente), con la misma conversación que el botón flotante. */
export function AsistentePagina() {
  const datos = useConversacionCompartida();
  return (
    <section
      aria-labelledby="titulo-asistente"
      // Alto de la pantalla menos el encabezado del sitio (4 rem): la conversación ocupa todo lo visible.
      className="flex h-[calc(100dvh-4rem)] min-h-[28rem] flex-col border-y border-border bg-card"
    >
      <div className="border-b border-border bg-navy-deep px-4 py-3 text-white">
        <div className="mx-auto flex w-full max-w-3xl items-center gap-3">
          {/* eslint-disable-next-line @next/next/no-img-element */}
          <img src="/marca/sol-asistente.svg" alt="" width={40} height={40} className="size-10 shrink-0" />
          <div className="min-w-0 flex-1">
            <h1 id="titulo-asistente" className="font-display text-lg font-semibold leading-tight">
              Sol · Asistente H-TEOYE
            </h1>
            <p className="text-xs text-white/70">Trámites del Ayuntamiento de Hermosillo, evaluaciones y denuncias</p>
          </div>
          {datos.mensajes.length > 0 && (
            <button type="button" onClick={datos.reiniciar} className="presionable min-h-11 rounded-full px-3 text-xs font-semibold text-white/85 hover:bg-white/10">
              Nueva conversación
            </button>
          )}
        </div>
      </div>
      <Conversacion datos={datos} amplia idEntrada="asistente-pagina-entrada" />
    </section>
  );
}
