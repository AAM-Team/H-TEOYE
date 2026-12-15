import Link from "next/link";
import { ArrowRight } from "lucide-react";
import type { Modalidad } from "@prisma/client";
import { InsigniaModalidad } from "@/components/portal/insignia-modalidad";
import { conteo } from "@/lib/utils";

type Resultado = {
  id: string;
  clave: string | null;
  nombre: string;
  modalidad: Modalidad | null;
  dependencia: { slug: string; nombreCorto: string };
};

/** Lista de trámites encontrados por el buscador; cada uno lleva directo a su encuesta. */
export function ResultadosBusqueda({ consulta, resultados, limite }: { consulta: string; resultados: Resultado[]; limite?: number }) {
  return (
    <section aria-labelledby="titulo-resultados" className="mt-8">
      <h2 id="titulo-resultados" className="text-xl font-semibold text-navy" aria-live="polite">
        {resultados.length
          ? `${conteo(resultados.length, "trámite encontrado", "trámites encontrados")} para «${consulta}»`
          : `No encontramos trámites para «${consulta}»`}
      </h2>
      {resultados.length === 0 ? (
        <p className="mt-2 text-muted-foreground">
          Prueba con otra palabra (por ejemplo «predial», «licencia» o «agua») o elige la dependencia en la lista.
        </p>
      ) : (
        <ul className="mt-4 divide-y divide-border/70 overflow-hidden rounded-[1.25rem] border border-border/70 bg-card">
          {resultados.map((t) => (
            <li key={t.id}>
              <Link
                href={`/evaluar/${t.id}`}
                className="group flex items-center gap-4 p-4 outline-none hover:bg-muted/60 focus-visible:bg-muted/60 focus-visible:ring-[3px] focus-visible:ring-inset focus-visible:ring-ring/50 sm:p-5"
              >
                <span className="min-w-0 flex-1">
                  <span className="block font-semibold leading-snug text-navy">{t.nombre}</span>
                  <span className="mt-1.5 flex flex-wrap items-center gap-x-3 gap-y-1 text-sm text-muted-foreground">
                    <span>{t.dependencia.nombreCorto}</span>
                    <InsigniaModalidad modalidad={t.modalidad} />
                    {t.clave && <span className="tabular">{t.clave}</span>}
                  </span>
                </span>
                <span className="flex shrink-0 items-center gap-1 text-sm font-semibold text-primary-ink">
                  Evaluar <ArrowRight className="size-4 transition-transform group-hover:translate-x-0.5" aria-hidden="true" />
                </span>
              </Link>
            </li>
          ))}
        </ul>
      )}
      {limite != null && resultados.length >= limite && (
        <p className="mt-3 text-sm text-muted-foreground">Se muestran los primeros {limite}. Escribe más palabras para afinar la búsqueda.</p>
      )}
    </section>
  );
}
