"use client";

import { useEffect } from "react";

/** Registra el service worker (sólo en producción y si el navegador lo admite). Ver public/sw.js. */
export function RegistrarServiceWorker() {
  useEffect(() => {
    if (process.env.NODE_ENV !== "production" || !("serviceWorker" in navigator)) return;
    navigator.serviceWorker.register("/sw.js", { scope: "/", updateViaCache: "none" }).catch(() => {
      // Sin service worker el sitio funciona igual; sólo no habrá «Mis trámites» sin conexión.
    });
  }, []);
  return null;
}
