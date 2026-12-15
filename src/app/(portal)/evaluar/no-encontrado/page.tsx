import type { Metadata } from "next";
import Link from "next/link";
import { ArrowRight } from "lucide-react";
import { BuscadorTramites } from "@/components/portal/buscador-tramites";
import { EncabezadoPagina } from "@/components/portal/encabezado-pagina";
import { normalizarClave } from "@/lib/catalogo/reglas";

export const metadata: Metadata = { title: "Trámite no encontrado", robots: { index: false } };

/**
 * Destino de /evaluar/clave/<clave> cuando la clave no corresponde a ningún trámite activo
 * (QR dañado, enlace mal copiado o trámite retirado del portal oficial).
 */
export default async function TramiteNoEncontrado({ searchParams }: PageProps<"/evaluar/no-encontrado">) {
  const sp = await searchParams;
  const recibida = typeof sp.clave === "string" ? sp.clave.slice(0, 80) : "";
  const valida = normalizarClave(recibida);
  return (
    <>
      <EncabezadoPagina
        migas={[{ href: "/", etiqueta: "Inicio" }, { href: "/dependencias", etiqueta: "Evaluar un trámite" }, { etiqueta: "No encontrado" }]}
        titulo="No encontramos ese trámite"
        descripcion={
          valida
            ? `La clave «${valida}» no corresponde a ningún trámite vigente del catálogo. Puede que el trámite se haya retirado del portal oficial o que el enlace esté incompleto.`
            : "El enlace o el código QR que abriste no trae una clave de trámite válida. Puede estar incompleto o dañado."
        }
      />
      <div className="mx-auto max-w-3xl px-4 py-12 sm:px-6 lg:py-16">
        <BuscadorTramites accion="/dependencias" etiqueta="Busca el trámite que hiciste" ayuda="Escribe una palabra del nombre del trámite o su clave (por ejemplo HMO-00061)." />
        <p className="mt-8 text-muted-foreground">
          También puedes{" "}
          <Link href="/dependencias" className="inline-flex items-center gap-1 font-semibold text-primary-ink underline underline-offset-4">
            elegir la dependencia y el trámite <ArrowRight className="size-4" aria-hidden="true" />
          </Link>
        </p>
      </div>
    </>
  );
}
