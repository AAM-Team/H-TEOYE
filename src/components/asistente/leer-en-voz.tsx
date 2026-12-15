"use client";

import { useEffect, useState } from "react";
import { Pause, Play, Square, Volume2 } from "lucide-react";

/**
 * «Escuchar» una respuesta con la síntesis de voz del navegador (speechSynthesis), en español si hay una voz
 * disponible. No envía nada a ningún servidor. Con pausa, reanudar y detener. Sólo suena una respuesta a la vez.
 */

/** Texto para leer: sin Markdown, sin URLs y con «$» leído como pesos. */
export function textoParaLeer(md: string) {
  return md
    .replace(/\[([^\]]+)\]\([^)]+\)/g, "$1")
    .replace(/https?:\/\/\S+/g, "")
    .replace(/[*_#>`]/g, "")
    .replace(/^\s*[-•]\s+/gm, "")
    .replace(/\$\s?(\d[\d,]*(?:\.\d+)?)/g, "$1 pesos")
    .replace(/\n{2,}/g, ". ")
    .replace(/\s+/g, " ")
    .trim();
}

function vozEspanol() {
  const voces = window.speechSynthesis.getVoices();
  return voces.find((v) => v.lang === "es-MX") ?? voces.find((v) => v.lang.startsWith("es")) ?? null;
}

let activo: (() => void) | null = null;

export function LeerEnVoz({ texto }: { texto: string }) {
  const [soporte, setSoporte] = useState(false);
  const [estado, setEstado] = useState<"inactivo" | "hablando" | "pausado">("inactivo");

  useEffect(() => {
    // eslint-disable-next-line react-hooks/set-state-in-effect -- detectar el soporte sólo en el navegador
    setSoporte(typeof window !== "undefined" && "speechSynthesis" in window && typeof SpeechSynthesisUtterance !== "undefined");
  }, []);

  useEffect(() => () => {
    if (estado !== "inactivo") window.speechSynthesis.cancel();
  }, [estado]);

  if (!soporte) return null;

  const detener = () => {
    window.speechSynthesis.cancel();
    setEstado("inactivo");
  };

  const leer = () => {
    activo?.();
    window.speechSynthesis.cancel();
    const u = new SpeechSynthesisUtterance(textoParaLeer(texto));
    u.lang = "es-MX";
    const voz = vozEspanol();
    if (voz) u.voice = voz;
    u.onend = () => setEstado("inactivo");
    u.onerror = () => setEstado("inactivo");
    activo = () => setEstado("inactivo");
    window.speechSynthesis.speak(u);
    setEstado("hablando");
  };

  const clase = "presionable inline-flex min-h-11 items-center gap-1 rounded-full border border-border px-3 text-xs font-semibold text-teal-ink hover:border-teal";
  if (estado === "inactivo") {
    return (
      <button type="button" onClick={leer} className={clase}>
        <Volume2 className="size-3.5" aria-hidden="true" /> Escuchar
      </button>
    );
  }
  return (
    <span className="inline-flex gap-1.5" role="group" aria-label="Controles de lectura en voz alta">
      {estado === "hablando" ? (
        <button type="button" onClick={() => (window.speechSynthesis.pause(), setEstado("pausado"))} className={clase}>
          <Pause className="size-3.5" aria-hidden="true" /> Pausar
        </button>
      ) : (
        <button type="button" onClick={() => (window.speechSynthesis.resume(), setEstado("hablando"))} className={clase}>
          <Play className="size-3.5" aria-hidden="true" /> Reanudar
        </button>
      )}
      <button type="button" onClick={detener} className={clase}>
        <Square className="size-3.5" aria-hidden="true" /> Detener
      </button>
    </span>
  );
}
