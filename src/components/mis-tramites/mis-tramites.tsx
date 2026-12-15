"use client";

import Link from "next/link";
import { useCallback, useEffect, useId, useMemo, useState } from "react";
import { CheckCircle2, ClipboardCheck, ExternalLink, Plus, Printer, RefreshCw, Share2, Trash2 } from "lucide-react";
import {
  agregarTramite,
  enlaceWhatsApp,
  guardarMisTramites,
  leerMisTramites,
  marcarRequisito,
  MAXIMO_TRAMITES,
  quitarTramite,
  textoParaCompartir,
  type TramiteGuardado,
} from "@/lib/mis-tramites/almacen";
import { InstalarApp } from "./instalar-app";

type Opcion = { clave: string; nombre: string; dependencia: string };

/**
 * Lista de trámites con checklist de requisitos, guardada sólo en localStorage. Si el almacenamiento falla (modo
 * privado, lleno o desactivado), la lista sigue funcionando en memoria y se avisa que no se guardará.
 * `?agregar=HMO-00001` agrega un trámite al abrir la página (lo usan el asistente y las fichas).
 */
export function MisTramites({ opciones }: { opciones: Opcion[] }) {
  const [lista, setLista] = useState<TramiteGuardado[]>([]);
  const [cargado, setCargado] = useState(false);
  const [aviso, setAviso] = useState<{ tipo: "error" | "ok"; texto: string } | null>(null);
  const [busqueda, setBusqueda] = useState("");
  const [ocupado, setOcupado] = useState<string | null>(null);
  const idLista = useId();

  const persistir = useCallback((nueva: TramiteGuardado[]) => {
    setLista(nueva);
    const r = guardarMisTramites(nueva);
    if (!r.ok) setAviso({ tipo: "error", texto: `${r.error} Tu lista se perderá al cerrar la página.` });
  }, []);

  const agregar = useCallback(
    async (clave: string, actual: TramiteGuardado[]) => {
      if (!/^HMO-\d{5}$/.test(clave)) return;
      if (!actual.some((t) => t.clave === clave) && actual.length >= MAXIMO_TRAMITES) {
        setAviso({ tipo: "error", texto: `La lista admite hasta ${MAXIMO_TRAMITES} trámites. Quita alguno para agregar otro.` });
        return;
      }
      setOcupado(clave);
      try {
        const r = await fetch(`/api/mis-tramites/${clave}`);
        if (!r.ok) throw new Error();
        const datos = (await r.json()) as Omit<TramiteGuardado, "agregado">;
        const nueva = agregarTramite(actual, { ...datos, agregado: new Date().toISOString() });
        persistir(nueva);
        setAviso((a) => (a?.tipo === "error" ? a : { tipo: "ok", texto: `Agregaste «${datos.nombre}».` }));
      } catch {
        setAviso({ tipo: "error", texto: "No pude traer los requisitos del trámite. Revisa tu conexión e inténtalo de nuevo." });
      } finally {
        setOcupado(null);
      }
    },
    [persistir],
  );

  // Lectura única del dispositivo al montar (y alta desde ?agregar=).
  useEffect(() => {
    const r = leerMisTramites();
    const inicial = r.ok ? r.valor : [];
    // eslint-disable-next-line react-hooks/set-state-in-effect -- lectura única de localStorage al montar
    setLista(inicial);
    if (!r.ok) setAviso({ tipo: "error", texto: `${r.error} La lista funcionará, pero no se guardará.` });
    setCargado(true);
    const pedido = new URLSearchParams(window.location.search).get("agregar");
    if (pedido) {
      window.history.replaceState(null, "", "/mis-tramites");
      void agregar(pedido.toUpperCase(), inicial);
    }
  }, [agregar]);

  const elegida = useMemo(() => opciones.find((o) => o.nombre.toLowerCase() === busqueda.trim().toLowerCase()), [opciones, busqueda]);
  const sitio = typeof window === "undefined" ? "" : window.location.origin;

  return (
    <div className="space-y-6">
      <form
        className="rounded-2xl border border-border bg-card p-4 print:hidden"
        onSubmit={(e) => {
          e.preventDefault();
          if (!elegida) return setAviso({ tipo: "error", texto: "Elige un trámite de la lista de sugerencias." });
          setBusqueda("");
          void agregar(elegida.clave, lista);
        }}
      >
        <label htmlFor="buscar-tramite" className="font-semibold text-navy">
          Agregar un trámite
        </label>
        <div className="mt-2 flex flex-col gap-2 sm:flex-row">
          <input
            id="buscar-tramite"
            list={idLista}
            value={busqueda}
            onChange={(e) => setBusqueda(e.target.value)}
            placeholder="Escribe el nombre, por ejemplo «licencia de construcción»"
            className="min-h-11 flex-1 rounded-xl border border-input bg-background px-3 text-base outline-none focus-visible:border-ring focus-visible:ring-3 focus-visible:ring-ring/30"
            autoComplete="off"
          />
          <datalist id={idLista}>
            {opciones.map((o) => (
              <option key={o.clave} value={o.nombre}>
                {o.dependencia}
              </option>
            ))}
          </datalist>
          <button type="submit" disabled={Boolean(ocupado)} className="presionable inline-flex min-h-11 items-center justify-center gap-1.5 rounded-full bg-teal-ink px-5 font-semibold text-white disabled:opacity-60">
            <Plus className="size-4" aria-hidden="true" /> Agregar
          </button>
        </div>
      </form>

      <p role="status" aria-live="polite" className={aviso ? `rounded-xl px-4 py-3 text-sm font-medium print:hidden ${aviso.tipo === "error" ? "bg-destructive/10 text-destructive" : "bg-teal-soft text-teal-ink"}` : "sr-only"}>
        {aviso?.texto ?? ""}
      </p>

      {cargado && lista.length === 0 && (
        <p className="rounded-2xl border border-dashed border-border bg-card px-5 py-8 text-center text-muted-foreground">
          Todavía no tienes trámites en tu lista. Agrega uno arriba o, desde una respuesta de Sol, toca «Guardar en Mis trámites».
        </p>
      )}

      {lista.length > 0 && (
        <div className="flex flex-wrap gap-2 print:hidden">
          <a
            href={enlaceWhatsApp(textoParaCompartir(lista, sitio))}
            target="_blank"
            rel="noopener noreferrer"
            className="presionable inline-flex min-h-11 items-center gap-1.5 rounded-full border border-border bg-card px-4 text-sm font-semibold text-teal-ink hover:border-teal"
          >
            <Share2 className="size-4" aria-hidden="true" /> Compartir por WhatsApp
            <span className="sr-only">(se abre en otra pestaña)</span>
          </a>
          <button type="button" onClick={() => window.print()} className="presionable inline-flex min-h-11 items-center gap-1.5 rounded-full border border-border bg-card px-4 text-sm font-semibold text-teal-ink hover:border-teal">
            <Printer className="size-4" aria-hidden="true" /> Imprimir
          </button>
          <button
            type="button"
            onClick={() => {
              if (window.confirm("¿Borrar toda tu lista de este dispositivo?")) persistir([]);
            }}
            className="presionable inline-flex min-h-11 items-center gap-1.5 rounded-full border border-border bg-card px-4 text-sm font-semibold text-destructive hover:border-destructive"
          >
            <Trash2 className="size-4" aria-hidden="true" /> Borrar todo
          </button>
        </div>
      )}

      <ul className="space-y-4">
        {lista.map((t) => {
          const hechos = t.requisitos.filter((r) => r.hecho).length;
          return (
            <li key={t.clave} className="rounded-2xl border border-border bg-card p-5 print:break-inside-avoid print:border-black/30">
              <div className="flex flex-wrap items-start justify-between gap-2">
                <div className="min-w-0">
                  <h2 className="text-lg font-semibold leading-snug text-navy">{t.nombre}</h2>
                  <p className="text-sm text-muted-foreground">
                    {t.dependencia} · <span className="font-mono text-xs">{t.clave}</span>
                  </p>
                </div>
                {!t.sinRequisitos && t.requisitos.length > 0 && (
                  <p className={`inline-flex items-center gap-1 rounded-full px-3 py-1 text-xs font-semibold ${hechos === t.requisitos.length ? "bg-teal-soft text-teal-ink" : "bg-orange-soft text-orange-ink"}`}>
                    {hechos === t.requisitos.length && <CheckCircle2 className="size-3.5" aria-hidden="true" />}
                    {hechos} de {t.requisitos.length} listos
                  </p>
                )}
              </div>
              {t.sinRequisitos ? (
                <p className="mt-3 text-sm text-muted-foreground">El Ayuntamiento no publica los requisitos de este trámite en su portal. Confírmalos con la dependencia.</p>
              ) : (
                <fieldset className="mt-3">
                  <legend className="sr-only">Requisitos de {t.nombre}</legend>
                  <ul className="space-y-1">
                    {t.requisitos.map((r, i) => (
                      <li key={i}>
                        <label className="flex min-h-11 cursor-pointer items-start gap-3 rounded-lg px-2 py-2 hover:bg-muted/50">
                          <input
                            type="checkbox"
                            checked={r.hecho}
                            onChange={(e) => persistir(marcarRequisito(lista, t.clave, i, e.target.checked))}
                            className="mt-0.5 size-5 shrink-0 accent-teal-ink"
                          />
                          <span className={r.hecho ? "text-muted-foreground line-through" : "text-navy"}>{r.texto}</span>
                        </label>
                      </li>
                    ))}
                  </ul>
                </fieldset>
              )}
              <p className="mt-3 text-xs text-muted-foreground">Requisitos según el Portal de Trámites del Ayuntamiento, consultado el {t.consultado}.</p>
              <div className="mt-3 flex flex-wrap gap-2 print:hidden">
                <a href={t.enlaceOficial} target="_blank" rel="noopener noreferrer" className="inline-flex min-h-11 items-center gap-1 rounded-full border border-border px-3 text-xs font-semibold text-teal-ink hover:border-teal">
                  Ficha oficial <ExternalLink className="size-3" aria-hidden="true" />
                  <span className="sr-only">(se abre en otra pestaña)</span>
                </a>
                <Link href={t.evaluar} className="inline-flex min-h-11 items-center gap-1 rounded-full bg-teal-ink px-3 text-xs font-semibold text-white hover:bg-navy">
                  <ClipboardCheck className="size-3" aria-hidden="true" /> Evaluar después
                </Link>
                <button
                  type="button"
                  disabled={ocupado === t.clave}
                  onClick={() => void agregar(t.clave, lista)}
                  className="inline-flex min-h-11 items-center gap-1 rounded-full border border-border px-3 text-xs font-semibold text-teal-ink hover:border-teal disabled:opacity-60"
                >
                  <RefreshCw className="size-3" aria-hidden="true" /> Actualizar requisitos
                </button>
                <button
                  type="button"
                  onClick={() => persistir(quitarTramite(lista, t.clave))}
                  className="inline-flex min-h-11 items-center gap-1 rounded-full border border-border px-3 text-xs font-semibold text-destructive hover:border-destructive"
                >
                  <Trash2 className="size-3" aria-hidden="true" /> Quitar
                </button>
              </div>
            </li>
          );
        })}
      </ul>

      <InstalarApp />
    </div>
  );
}
