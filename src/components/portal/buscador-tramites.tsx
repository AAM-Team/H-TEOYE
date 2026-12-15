import { Search } from "lucide-react";
import { cn } from "@/lib/utils";

/**
 * Buscador de trámites. Es un formulario GET normal: funciona sin JavaScript y la búsqueda
 * queda en la URL (?q=), así que se puede compartir o volver atrás.
 */
export function BuscadorTramites({
  accion,
  valor,
  etiqueta = "Busca tu trámite",
  ayuda,
  className,
}: {
  accion: string;
  valor?: string;
  etiqueta?: string;
  ayuda?: string;
  className?: string;
}) {
  return (
    <form action={accion} method="get" role="search" className={cn("w-full", className)}>
      <label htmlFor="buscar-tramite" className="text-sm font-semibold text-navy">
        {etiqueta}
      </label>
      <div className="mt-2 flex gap-2">
        <div className="relative flex-1">
          <Search className="pointer-events-none absolute left-3.5 top-1/2 size-5 -translate-y-1/2 text-muted-foreground" aria-hidden="true" />
          <input
            id="buscar-tramite"
            name="q"
            type="search"
            defaultValue={valor}
            maxLength={80}
            placeholder="Por ejemplo: predial, licencia, agua"
            aria-describedby={ayuda ? "buscar-tramite-ayuda" : undefined}
            className="h-12 w-full rounded-full border border-border bg-card pl-11 pr-4 text-base text-navy outline-none placeholder:text-muted-foreground focus-visible:border-primary focus-visible:ring-[3px] focus-visible:ring-ring/50"
          />
        </div>
        <button
          type="submit"
          className="presionable h-12 shrink-0 rounded-full bg-primary px-5 text-sm font-semibold text-white outline-none hover:brightness-110 focus-visible:ring-[3px] focus-visible:ring-ring/50"
        >
          Buscar
        </button>
      </div>
      {ayuda && (
        <p id="buscar-tramite-ayuda" className="mt-2 text-sm text-muted-foreground">
          {ayuda}
        </p>
      )}
    </form>
  );
}
