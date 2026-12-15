"use client";

import { useCallback, useEffect, useRef, useState } from "react";
import type { Capacidades } from "@/lib/asistente/capacidades";
import { ENCABEZADO_ASISTENTE } from "./use-conversacion";

/**
 * Dictado por voz para el campo de entrada.
 *  1. Si el navegador tiene reconocimiento de voz (Chrome, Edge, Safari de macOS), se usa en es-MX.
 *  2. Si no (por ejemplo Safari de iOS en algunos casos), se graba hasta 30 s con MediaRecorder y se envía a
 *     /api/asistente/voz para transcribirlo con el proveedor de IA.
 * El texto se pone en el campo para que la persona lo revise antes de enviarlo. No se guarda audio ni texto.
 */

export type EstadoDictado = "inactivo" | "escuchando" | "grabando" | "procesando" | "error" | "denegado";

type Reconocimiento = {
  lang: string;
  interimResults: boolean;
  continuous: boolean;
  onresult: ((e: { results: ArrayLike<ArrayLike<{ transcript: string }> & { isFinal: boolean }> }) => void) | null;
  onerror: ((e: { error: string }) => void) | null;
  onend: (() => void) | null;
  start(): void;
  stop(): void;
  abort(): void;
};

function constructorReconocimiento(): (new () => Reconocimiento) | null {
  if (typeof window === "undefined") return null;
  const w = window as unknown as { SpeechRecognition?: new () => Reconocimiento; webkitSpeechRecognition?: new () => Reconocimiento };
  return w.SpeechRecognition ?? w.webkitSpeechRecognition ?? null;
}

/** Formato de grabación que soporte el navegador (Opus en Chrome/Firefox, AAC en Safari). */
function formatoGrabacion() {
  if (typeof MediaRecorder === "undefined") return null;
  return ["audio/webm;codecs=opus", "audio/webm", "audio/mp4", "audio/ogg;codecs=opus"].find((t) => MediaRecorder.isTypeSupported(t)) ?? "";
}

export function useDictado(capacidades: Capacidades, alTexto: (texto: string) => void) {
  const [estado, setEstado] = useState<EstadoDictado>("inactivo");
  const [mensaje, setMensaje] = useState("");
  const [segundos, setSegundos] = useState(0);
  const reconocimiento = useRef<Reconocimiento | null>(null);
  const grabadora = useRef<MediaRecorder | null>(null);
  const temporizador = useRef<ReturnType<typeof setInterval> | null>(null);
  const alTextoRef = useRef(alTexto);
  useEffect(() => {
    alTextoRef.current = alTexto;
  }, [alTexto]);

  // El soporte del navegador sólo se conoce en el cliente: se detecta al montar (evita diferencias de hidratación).
  const [soporte, setSoporte] = useState({ navegador: false, grabacion: false });
  useEffect(() => {
    // eslint-disable-next-line react-hooks/set-state-in-effect -- detección única del soporte del navegador
    setSoporte({ navegador: Boolean(constructorReconocimiento()), grabacion: formatoGrabacion() !== null && Boolean(navigator.mediaDevices?.getUserMedia) });
  }, []);
  const navegador = soporte.navegador;
  const disponible = capacidades.voz && (navegador || (capacidades.transcripcion && soporte.grabacion));

  const limpiarTemporizador = () => {
    if (temporizador.current) clearInterval(temporizador.current);
    temporizador.current = null;
  };

  const fallar = useCallback((tipo: "error" | "denegado", texto: string) => {
    limpiarTemporizador();
    setEstado(tipo);
    setMensaje(texto);
  }, []);

  const detener = useCallback(() => {
    reconocimiento.current?.stop();
    if (grabadora.current?.state === "recording") grabadora.current.stop();
    limpiarTemporizador();
  }, []);

  useEffect(() => () => {
    reconocimiento.current?.abort();
    if (grabadora.current?.state === "recording") grabadora.current.stop();
    limpiarTemporizador();
  }, []);

  const iniciarNavegador = useCallback(() => {
    const R = constructorReconocimiento()!;
    const r = new R();
    r.lang = "es-MX";
    r.interimResults = true;
    r.continuous = false;
    r.onresult = (e) => {
      const texto = Array.from(e.results)
        .map((res) => res[0]?.transcript ?? "")
        .join(" ")
        .trim();
      if (texto) alTextoRef.current(texto);
    };
    r.onerror = (e) => {
      if (e.error === "not-allowed" || e.error === "service-not-allowed") fallar("denegado", "No diste permiso para usar el micrófono. Puedes escribir tu pregunta.");
      else if (e.error === "no-speech") fallar("error", "No escuché nada. Intenta de nuevo o escribe tu pregunta.");
      else if (e.error !== "aborted") fallar("error", "No pude usar el dictado. Escribe tu pregunta.");
    };
    r.onend = () => {
      limpiarTemporizador();
      setEstado((s) => (s === "escuchando" ? "inactivo" : s));
    };
    reconocimiento.current = r;
    setEstado("escuchando");
    setMensaje("");
    r.start();
    // Mismo límite de 30 s que la grabación.
    setSegundos(0);
    temporizador.current = setInterval(() => setSegundos((x) => (x + 1 >= capacidades.maxAudioSegundos ? (r.stop(), x + 1) : x + 1)), 1000);
  }, [capacidades.maxAudioSegundos, fallar]);

  const iniciarGrabacion = useCallback(async () => {
    let flujo: MediaStream;
    try {
      flujo = await navigator.mediaDevices.getUserMedia({ audio: true });
    } catch (e) {
      const nombre = (e as Error).name;
      fallar(nombre === "NotAllowedError" || nombre === "SecurityError" ? "denegado" : "error", nombre === "NotAllowedError" ? "No diste permiso para usar el micrófono. Puedes escribir tu pregunta." : "No encontré un micrófono. Escribe tu pregunta.");
      return;
    }
    const tipo = formatoGrabacion() || undefined;
    const g = new MediaRecorder(flujo, tipo ? { mimeType: tipo, audioBitsPerSecond: 32_000 } : undefined);
    const trozos: Blob[] = [];
    g.ondataavailable = (e) => e.data.size && trozos.push(e.data);
    g.onstop = async () => {
      flujo.getTracks().forEach((t) => t.stop());
      limpiarTemporizador();
      const audio = new Blob(trozos, { type: g.mimeType || tipo || "audio/webm" });
      if (!audio.size) return fallar("error", "No se grabó audio. Intenta de nuevo.");
      setEstado("procesando");
      try {
        const r = await fetch("/api/asistente/voz", { method: "POST", headers: { "content-type": audio.type, ...ENCABEZADO_ASISTENTE }, body: audio });
        const j = (await r.json().catch(() => ({}))) as { texto?: string; error?: string };
        if (!r.ok) return fallar("error", j.error ?? "No pude entender la grabación.");
        if (!j.texto) return fallar("error", "No entendí lo que dijiste. Intenta de nuevo o escribe tu pregunta.");
        alTextoRef.current(j.texto);
        setEstado("inactivo");
      } catch {
        fallar("error", "No pude enviar la grabación. Escribe tu pregunta.");
      }
    };
    grabadora.current = g;
    g.start();
    setEstado("grabando");
    setMensaje("");
    setSegundos(0);
    temporizador.current = setInterval(() => {
      setSegundos((x) => {
        if (x + 1 >= capacidades.maxAudioSegundos && g.state === "recording") g.stop();
        return x + 1;
      });
    }, 1000);
  }, [capacidades.maxAudioSegundos, fallar]);

  const iniciar = useCallback(() => {
    if (!disponible) return;
    if (navegador) iniciarNavegador();
    else void iniciarGrabacion();
  }, [disponible, navegador, iniciarNavegador, iniciarGrabacion]);

  return { disponible, estado, mensaje, segundos, iniciar, detener, metodo: navegador ? ("navegador" as const) : ("grabacion" as const) };
}
