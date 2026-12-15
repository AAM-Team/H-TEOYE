import { AsistenteFlotante } from "@/components/asistente/asistente-flotante";
import { ProveedorConversacion } from "@/components/asistente/proveedor-conversacion";
import { Encabezado } from "@/components/portal/encabezado";
import { Pie } from "@/components/portal/pie";

// Las páginas del portal muestran indicadores que deben reflejar cada evaluación al instante.
export const dynamic = "force-dynamic";

export default function PortalLayout({ children }: { children: React.ReactNode }) {
  return (
    // Una sola conversación con Sol para todo el portal (botón flotante y /asistente).
    <ProveedorConversacion>
      <a
        href="#contenido"
        className="sr-only focus:not-sr-only focus:fixed focus:left-4 focus:top-4 focus:z-50 focus:rounded-md focus:bg-navy focus:px-4 focus:py-2 focus:text-white"
      >
        Saltar al contenido
      </a>
      <Encabezado />
      <main id="contenido" className="flex-1">
        {children}
      </main>
      <Pie />
      <AsistenteFlotante />
    </ProveedorConversacion>
  );
}
