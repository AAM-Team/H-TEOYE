import type { Metadata, Viewport } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: {
    default: "H-TEOYE · Tu voz mejora Hermosillo",
    template: "%s · H-TEOYE",
  },
  description:
    "Plataforma ciudadana independiente para evaluar la atención en los trámites municipales de Hermosillo, ver resultados públicos y consultar trámites.",
  robots: { index: false, follow: false },
};

export const viewport: Viewport = {
  // Coincide con el encabezado blanco, que es lo que está bajo la barra de estado.
  themeColor: "#f6f4ef",
  colorScheme: "light",
  // Permite usar env(safe-area-inset-*) en iPhone con muesca (el botón del asistente y el pie lo respetan).
  viewportFit: "cover",
};

export default function RootLayout({ children }: LayoutProps<"/">) {
  return (
    <html lang="es-MX" className="h-full">
      <body className="min-h-full flex flex-col">{children}</body>
    </html>
  );
}
