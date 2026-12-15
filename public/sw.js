/*
 * Service worker de H-TEOYE. Mínimo a propósito: NO guarda en caché fichas, costos ni resultados (podrían quedar
 * viejos). Sólo guarda «Mis trámites» (la lista vive en el dispositivo) y una página «Sin conexión», para que la
 * lista se pueda abrir en la ventanilla aunque no haya señal. Todo lo demás va siempre a la red.
 */
const VERSION = "hteoye-v1";
const PRECARGA = ["/mis-tramites", "/sin-conexion", "/iconos/icono-192.png"];

self.addEventListener("install", (e) => {
  e.waitUntil(caches.open(VERSION).then((c) => c.addAll(PRECARGA)).then(() => self.skipWaiting()));
});

self.addEventListener("activate", (e) => {
  e.waitUntil(
    caches
      .keys()
      .then((claves) => Promise.all(claves.filter((k) => k !== VERSION).map((k) => caches.delete(k))))
      .then(() => self.clients.claim()),
  );
});

self.addEventListener("fetch", (e) => {
  const req = e.request;
  if (req.method !== "GET" || new URL(req.url).origin !== self.location.origin) return;
  if (req.mode !== "navigate") return;
  const ruta = new URL(req.url).pathname;
  e.respondWith(
    fetch(req)
      .then((r) => {
        // La página de Mis trámites se renueva en cada visita con red.
        if (ruta === "/mis-tramites" && r.ok) {
          const copia = r.clone();
          caches.open(VERSION).then((c) => c.put("/mis-tramites", copia));
        }
        return r;
      })
      .catch(async () => (ruta === "/mis-tramites" ? await caches.match("/mis-tramites") : null) ?? (await caches.match("/sin-conexion")) ?? Response.error()),
  );
});
