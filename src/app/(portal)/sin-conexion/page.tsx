import type { Metadata } from "next";
import Link from "next/link";

export const metadata: Metadata = { title: "Sin conexión" };

/** Página que muestra el service worker cuando no hay red (salvo «Mis trámites», que sí funciona sin conexión). */
export default function SinConexion() {
  return (
    <div className="mx-auto max-w-2xl px-4 py-16 text-center sm:px-6">
      <h1 className="text-3xl font-semibold text-navy">Sin conexión</h1>
      <p className="mt-3 text-muted-foreground">
        No hay conexión a internet. Las fichas, los costos y los resultados se consultan siempre en línea para que estén al día.
      </p>
      <p className="mt-3 text-muted-foreground">Tu lista de trámites sí está disponible en este dispositivo.</p>
      <Link href="/mis-tramites" className="mt-6 inline-flex min-h-11 items-center rounded-full bg-teal-ink px-5 font-semibold text-white">
        Abrir Mis trámites
      </Link>
    </div>
  );
}
