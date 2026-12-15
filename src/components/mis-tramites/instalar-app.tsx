"use client";

import { useEffect, useState } from "react";
import { Download } from "lucide-react";

type EventoInstalar = Event & { prompt: () => Promise<void>; userChoice: Promise<{ outcome: "accepted" | "dismissed" }> };

/**
 * Invitación a instalar H-TEOYE en el teléfono. En Android/Chrome usa el aviso del navegador (beforeinstallprompt);
 * en iPhone explica cómo agregarla a la pantalla de inicio. No se muestra si ya está instalada.
 */
export function InstalarApp() {
  const [evento, setEvento] = useState<EventoInstalar | null>(null);
  const [ios, setIos] = useState(false);
  const [instalada, setInstalada] = useState(true);

  useEffect(() => {
    // eslint-disable-next-line react-hooks/set-state-in-effect -- detección del navegador al montar
    setInstalada(window.matchMedia("(display-mode: standalone)").matches || (navigator as Navigator & { standalone?: boolean }).standalone === true);
    setIos(/iPad|iPhone|iPod/.test(navigator.userAgent));
    const alPedir = (e: Event) => {
      e.preventDefault();
      setEvento(e as EventoInstalar);
    };
    const alInstalar = () => setInstalada(true);
    window.addEventListener("beforeinstallprompt", alPedir);
    window.addEventListener("appinstalled", alInstalar);
    return () => {
      window.removeEventListener("beforeinstallprompt", alPedir);
      window.removeEventListener("appinstalled", alInstalar);
    };
  }, []);

  if (instalada || (!evento && !ios)) return null;
  return (
    <section aria-labelledby="instalar-titulo" className="rounded-2xl border border-teal/30 bg-teal-soft p-4 print:hidden">
      <h2 id="instalar-titulo" className="font-semibold text-navy">
        Ten tu lista a la mano
      </h2>
      <p className="mt-1 text-sm text-muted-foreground">Instala H-TEOYE en tu teléfono para abrir Mis trámites aunque no tengas señal en la ventanilla.</p>
      {evento ? (
        <button
          type="button"
          onClick={async () => {
            await evento.prompt();
            await evento.userChoice;
            setEvento(null);
          }}
          className="presionable mt-3 inline-flex min-h-11 items-center gap-1.5 rounded-full bg-teal-ink px-4 text-sm font-semibold text-white"
        >
          <Download className="size-4" aria-hidden="true" /> Instalar H-TEOYE
        </button>
      ) : (
        <p className="mt-2 text-sm text-navy">
          En iPhone: toca <strong>Compartir</strong> en Safari y luego <strong>«Agregar a inicio»</strong>.
        </p>
      )}
    </section>
  );
}
