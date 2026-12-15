"use client";

import { useCallback, useEffect, useRef, useState } from "react";
import { aplicarEvento, crearLectorNdjson, type Faltante, type RespuestaAsistente } from "./flujo";

/**
 * Estado de la conversación con Sol, compartido por la burbuja, el panel, la pantalla completa y /asistente.
 *
 * Se guarda sólo en este navegador (sessionStorage): sobrevive a cambiar de estado, a recargar y a ir a
 * /asistente, y se borra al cerrar la pestaña o con «Nueva conversación». Nunca se envía a otro lugar que no
 * sea /api/asistente, y el servidor no la guarda.
 */

export type Mensaje = { rol: "usuario"; texto: string } | ({ rol: "asistente" } & RespuestaAsistente);

/** Debe coincidir con el que exige src/app/api/asistente/route.ts. */
export const ENCABEZADO_ASISTENTE = { "x-hteoye-asistente": "1" };
const CLAVE = "sol:conversacion";
const MAX_GUARDADOS = 30;

function leerGuardados(): Mensaje[] {
  try {
    const crudo = window.sessionStorage.getItem(CLAVE);
    const datos = crudo ? (JSON.parse(crudo) as Mensaje[]) : [];
    return Array.isArray(datos) ? datos.filter((m) => m && (m.rol === "usuario" || m.rol === "asistente") && typeof m.texto === "string") : [];
  } catch {
    return [];
  }
}

function guardar(mensajes: Mensaje[]) {
  try {
    if (mensajes.length) window.sessionStorage.setItem(CLAVE, JSON.stringify(mensajes.slice(-MAX_GUARDADOS)));
    else window.sessionStorage.removeItem(CLAVE);
  } catch {
    // Modo privado, almacenamiento lleno o desactivado: la conversación sigue en memoria.
  }
}

export function useConversacion() {
  const [mensajes, setMensajes] = useState<Mensaje[]>([]);
  const [pensando, setPensando] = useState(false);
  /** Texto de la última respuesta completa, para anunciarlo una sola vez a lectores de pantalla. */
  const [anuncio, setAnuncio] = useState("");
  const controlador = useRef<AbortController | null>(null);
  const cargado = useRef(false);

  // Recupera la conversación guardada (después de montar, para no romper la hidratación).
  useEffect(() => {
    // eslint-disable-next-line react-hooks/set-state-in-effect -- lectura única de sessionStorage al montar
    setMensajes(leerGuardados());
    cargado.current = true;
  }, []);

  useEffect(() => {
    if (cargado.current && !pensando) guardar(mensajes.filter((m) => m.rol === "usuario" || m.texto.trim()));
  }, [mensajes, pensando]);

  useEffect(() => () => controlador.current?.abort(), []);

  const actualizarUltima = (f: (r: RespuestaAsistente) => RespuestaAsistente) =>
    setMensajes((m) => {
      const ultima = m.at(-1);
      if (ultima?.rol !== "asistente") return m;
      return [...m.slice(0, -1), { rol: "asistente", ...f(ultima) }];
    });

  const enviar = useCallback(
    async (texto: string) => {
      const limpio = texto.trim();
      if (!limpio || pensando) return;
      const previos = mensajes.filter((m) => m.rol === "usuario" || (!m.error && m.texto.trim()));
      const historial: Mensaje[] = [...previos, { rol: "usuario", texto: limpio }];
      setMensajes(historial);
      setPensando(true);
      setAnuncio("");
      controlador.current?.abort();
      const ctrl = new AbortController();
      controlador.current = ctrl;
      try {
        const r = await fetch("/api/asistente", {
          method: "POST",
          headers: { "content-type": "application/json", ...ENCABEZADO_ASISTENTE },
          body: JSON.stringify({ mensajes: historial.slice(-20).map((m) => ({ rol: m.rol, texto: m.texto })) }),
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
        setAnuncio(`Sol respondió: ${recibido.replace(/[*_#[\]]/g, "").replace(/\((\/|https?:)[^)]*\)/g, "").slice(0, 600)}`);
      } catch (e) {
        if ((e as Error).name === "AbortError") return;
        const mensaje = (e as Error).message;
        setMensajes((m) => [...m.filter((x) => !(x.rol === "asistente" && !x.texto)), { rol: "asistente", texto: mensaje, fuentes: [], faltantes: [], error: mensaje }]);
        setAnuncio(`Error: ${mensaje}`);
      } finally {
        if (controlador.current === ctrl) setPensando(false);
      }
    },
    [mensajes, pensando],
  );

  /** «Avísanos que falta este dato»: aviso anónimo (trámite + campo), sin texto libre. */
  const avisarFaltante = useCallback(async (indice: number, faltante: Faltante) => {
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
        headers: { "content-type": "application/json", ...ENCABEZADO_ASISTENTE },
        body: JSON.stringify({ clave: faltante.clave, campo: faltante.campo }),
      });
      marcar(r.ok ? "enviado" : "error");
    } catch {
      marcar("error");
    }
  }, []);

  const reiniciar = useCallback(() => {
    controlador.current?.abort();
    setMensajes([]);
    setPensando(false);
    setAnuncio("");
  }, []);

  return { mensajes, pensando, anuncio, enviar, avisarFaltante, reiniciar };
}

export type Conversacion = ReturnType<typeof useConversacion>;
