"use client";

import { useCallback, useEffect, useRef, useState } from "react";
import type { Capacidades } from "@/lib/asistente/capacidades";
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

const SIN_CAPACIDADES: Capacidades = { voz: false, transcripcion: false, archivos: false, maxArchivoBytes: 0, maxAudioSegundos: 30 };
export const TIPOS_ADJUNTO = ["image/jpeg", "image/png", "image/webp", "application/pdf"];
/** Lado máximo al que se reduce una imagen en el navegador antes de subirla. */
const LADO_MAXIMO = 1600;

/**
 * Reduce la imagen y la vuelve a codificar como JPEG en un <canvas>: así pesa menos y se le quitan los metadatos
 * (EXIF, GPS) antes de salir del dispositivo. El servidor la vuelve a limpiar por si acaso.
 */
export async function prepararImagen(archivo: File): Promise<Blob> {
  const mapa = await createImageBitmap(archivo, { imageOrientation: "from-image" });
  const escala = Math.min(1, LADO_MAXIMO / Math.max(mapa.width, mapa.height));
  const lienzo = document.createElement("canvas");
  lienzo.width = Math.round(mapa.width * escala);
  lienzo.height = Math.round(mapa.height * escala);
  lienzo.getContext("2d")!.drawImage(mapa, 0, 0, lienzo.width, lienzo.height);
  mapa.close();
  return new Promise((ok, mal) => lienzo.toBlob((b) => (b ? ok(b) : mal(new Error("No pude preparar la imagen."))), "image/jpeg", 0.85));
}

export function useConversacion() {
  const [mensajes, setMensajes] = useState<Mensaje[]>([]);
  const [capacidades, setCapacidades] = useState<Capacidades>(SIN_CAPACIDADES);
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

  // Funciones opcionales (voz, transcripción, archivos) que el servidor tiene encendidas.
  useEffect(() => {
    let vivo = true;
    fetch("/api/asistente/capacidades")
      .then((r) => (r.ok ? r.json() : SIN_CAPACIDADES))
      .then((c: Capacidades) => vivo && setCapacidades({ ...SIN_CAPACIDADES, ...c }))
      .catch(() => {});
    return () => {
      vivo = false;
    };
  }, []);

  const actualizarUltima = (f: (r: RespuestaAsistente) => RespuestaAsistente) =>
    setMensajes((m) => {
      const ultima = m.at(-1);
      if (ultima?.rol !== "asistente") return m;
      return [...m.slice(0, -1), { rol: "asistente", ...f(ultima) }];
    });

  /** Lee una respuesta NDJSON del servidor y la va mostrando como la última respuesta del asistente. */
  const leerRespuesta = useCallback(async (r: Response) => {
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
  }, []);

  /** Ejecuta una petición al asistente con su indicador de «escribiendo» y su manejo de errores. */
  const ejecutar = useCallback(
    async (nuevo: Mensaje, peticion: (senal: AbortSignal, historial: Mensaje[]) => Promise<Response>) => {
      const previos = mensajes.filter((m) => m.rol === "usuario" || (!m.error && m.texto.trim()));
      const historial: Mensaje[] = [...previos, nuevo];
      setMensajes(historial);
      setPensando(true);
      setAnuncio("");
      controlador.current?.abort();
      const ctrl = new AbortController();
      controlador.current = ctrl;
      try {
        await leerRespuesta(await peticion(ctrl.signal, historial));
      } catch (e) {
        if ((e as Error).name === "AbortError") return;
        const mensaje = (e as Error).message;
        setMensajes((m) => [...m.filter((x) => !(x.rol === "asistente" && !x.texto)), { rol: "asistente", texto: mensaje, fuentes: [], faltantes: [], error: mensaje }]);
        setAnuncio(`Error: ${mensaje}`);
      } finally {
        if (controlador.current === ctrl) setPensando(false);
      }
    },
    [mensajes, leerRespuesta],
  );

  const enviar = useCallback(
    async (texto: string) => {
      const limpio = texto.trim();
      if (!limpio || pensando) return;
      await ejecutar({ rol: "usuario", texto: limpio }, (senal, historial) =>
        fetch("/api/asistente", {
          method: "POST",
          headers: { "content-type": "application/json", ...ENCABEZADO_ASISTENTE },
          body: JSON.stringify({ mensajes: historial.slice(-20).map((m) => ({ rol: m.rol, texto: m.texto })) }),
          signal: senal,
        }),
      );
    },
    [pensando, ejecutar],
  );

  /**
   * Envía un archivo (imagen o PDF). El historial sólo registra «Archivo adjunto»: nunca el nombre del archivo,
   * que puede traer datos personales. El archivo no se guarda en el navegador ni en el servidor.
   */
  const enviarArchivo = useCallback(
    async (archivo: File) => {
      if (pensando) return;
      const esPdf = archivo.type === "application/pdf";
      await ejecutar({ rol: "usuario", texto: esPdf ? "📎 Archivo adjunto (PDF)" : "📎 Archivo adjunto (imagen)" }, async (senal) => {
        if (!TIPOS_ADJUNTO.includes(archivo.type)) throw new Error("Sólo se aceptan imágenes JPEG, PNG o WebP y archivos PDF.");
        const cuerpo = esPdf ? archivo : await prepararImagen(archivo);
        if (capacidades.maxArchivoBytes && cuerpo.size > capacidades.maxArchivoBytes) {
          throw new Error(`El archivo pesa más de ${Math.round(capacidades.maxArchivoBytes / 1024 / 1024)} MB.`);
        }
        return fetch("/api/asistente/archivo", {
          method: "POST",
          headers: { "content-type": esPdf ? "application/pdf" : "image/jpeg", ...ENCABEZADO_ASISTENTE },
          body: cuerpo,
          signal: senal,
        });
      });
    },
    [pensando, ejecutar, capacidades.maxArchivoBytes],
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

  /** «¿Te sirvió?»: contador anónimo (modo + trámite citado + sí/no), sin el texto de la conversación. */
  const valorar = useCallback(async (indice: number, respuesta: RespuestaAsistente, util: boolean) => {
    if (!respuesta.modo) return;
    const marcar = (estado: "enviando" | "enviado" | "error") =>
      setMensajes((m) => m.map((x, i) => (i === indice && x.rol === "asistente" ? { ...x, valoracion: { estado, util } } : x)));
    marcar("enviando");
    try {
      const r = await fetch("/api/asistente/valoracion", {
        method: "POST",
        headers: { "content-type": "application/json", ...ENCABEZADO_ASISTENTE },
        body: JSON.stringify({ modo: respuesta.modo, clave: respuesta.fuentes[0]?.clave ?? null, util }),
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

  return { mensajes, pensando, anuncio, capacidades, enviar, enviarArchivo, avisarFaltante, valorar, reiniciar };
}

export type Conversacion = ReturnType<typeof useConversacion>;
