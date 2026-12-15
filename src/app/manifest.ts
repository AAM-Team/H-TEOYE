import type { MetadataRoute } from "next";

/** Manifiesto de la app instalable (PWA). Con HTTPS, el navegador ofrece «Instalar» o «Agregar a inicio». */
export default function manifest(): MetadataRoute.Manifest {
  return {
    id: "/",
    name: "H-TEOYE · Tu voz mejora Hermosillo",
    short_name: "H-TEOYE",
    description: "Consulta trámites del Ayuntamiento de Hermosillo, guarda tu lista de requisitos en tu teléfono y evalúa la atención.",
    lang: "es-MX",
    dir: "ltr",
    start_url: "/",
    scope: "/",
    display: "standalone",
    orientation: "portrait",
    background_color: "#f6f4ef",
    theme_color: "#f6f4ef",
    categories: ["government", "utilities"],
    icons: [
      { src: "/iconos/icono-192.png", sizes: "192x192", type: "image/png", purpose: "any" },
      { src: "/iconos/icono-512.png", sizes: "512x512", type: "image/png", purpose: "any" },
      { src: "/iconos/icono-maskable-512.png", sizes: "512x512", type: "image/png", purpose: "maskable" },
    ],
    shortcuts: [
      { name: "Mis trámites", url: "/mis-tramites", icons: [{ src: "/iconos/icono-192.png", sizes: "192x192" }] },
      { name: "Preguntar a Sol", url: "/asistente", icons: [{ src: "/iconos/icono-192.png", sizes: "192x192" }] },
      { name: "Evaluar un trámite", url: "/dependencias", icons: [{ src: "/iconos/icono-192.png", sizes: "192x192" }] },
    ],
  };
}
