import type { Metadata } from "next";
import { MisTramites } from "@/components/mis-tramites/mis-tramites";
import { EncabezadoPagina } from "@/components/portal/encabezado-pagina";
import { TRAMITES, nombreDependencia, nombreTramite } from "@/lib/asistente/catalogo";

export const metadata: Metadata = { title: "Mis trámites" };

export default function MisTramitesPage() {
  // Sólo nombre y clave para el buscador; los requisitos se piden al agregar cada trámite.
  const opciones = TRAMITES.map((t) => ({ clave: t.clave, nombre: nombreTramite(t), dependencia: nombreDependencia(t) })).sort((a, b) =>
    a.nombre.localeCompare(b.nombre, "es-MX"),
  );
  return (
    <>
      <EncabezadoPagina
        className="print:hidden"
        migas={[{ etiqueta: "Mis trámites" }]}
        titulo="Mis trámites"
        descripcion="Arma tu lista de trámites y marca los requisitos que ya tienes. Se guarda sólo en este dispositivo: no la enviamos a ningún lado."
      />
      <div className="mx-auto max-w-4xl px-4 py-8 sm:px-6 lg:py-12">
        <MisTramites opciones={opciones} />
      </div>
    </>
  );
}
