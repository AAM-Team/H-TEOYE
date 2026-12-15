import type { Metadata } from "next";
import { AsistentePagina } from "@/components/asistente/asistente-pagina";

export const metadata: Metadata = {
  title: "Sol, el asistente",
  description: "Pregunta a Sol por requisitos, costos, horarios y teléfonos de los trámites del Ayuntamiento de Hermosillo.",
};

/** Sol a pantalla completa, con enlace propio para compartir. */
export default function AsistentePage() {
  return <AsistentePagina />;
}
