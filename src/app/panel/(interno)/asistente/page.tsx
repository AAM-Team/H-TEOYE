import type { Metadata } from "next";
import type { ReactNode } from "react";
import { requerirUsuario } from "@/lib/auth/sesion";
import { MIN_MUESTRA } from "@/lib/constantes";
import { DIAS_PANEL_ASISTENTE, datosPanelAsistente } from "@/lib/consultas/asistente-panel";

export const dynamic = "force-dynamic";
export const metadata: Metadata = { title: "Asistente Sol" };

const MODOS: Record<string, string> = {
  directa: "Respuesta desde la ficha",
  ia: "Redactada con IA",
  respaldo: "Ficha oficial de respaldo",
  aclaracion: "Pidió aclarar",
  denuncia: "Queja o cobro indebido",
  evaluar: "Invitación a evaluar",
  sin_resultados: "Sin resultados",
  fuera_de_ambito: "Fuera de su alcance",
  rechazo: "Intento de manipulación",
};

const fecha = new Intl.DateTimeFormat("es-MX", { dateStyle: "long", timeZone: "UTC" });

export default async function AsistentePanel() {
  await requerirUsuario(["ADMINISTRADOR"]);
  const d = await datosPanelAsistente();
  return (
    <div className="mx-auto max-w-5xl space-y-8 px-4 py-8 sm:px-6 lg:px-10 lg:py-10">
      <header>
        <h1 className="text-4xl font-semibold text-navy">Asistente Sol</h1>
        <p className="mt-2 max-w-3xl text-muted-foreground">
          Últimos {DIAS_PANEL_ASISTENTE} días (desde el {fecha.format(d.desde)}). Son contadores anónimos: no se guarda el texto de las
          preguntas ni datos de quien pregunta, sólo el tipo de respuesta y la clave del trámite.
        </p>
      </header>

      <Seccion
        titulo="Datos que faltan en el catálogo"
        descripcion="Avisos de «Avísanos que falta este dato». Sirven para pedir a cada dependencia que complete su ficha en el portal oficial."
        vacio="Todavía no hay avisos."
        columnas={["Trámite", "Dato", "Avisos"]}
        filas={d.faltantes.map((f) => [
          <span key="t">
            {f.tramite} <span className="font-mono text-xs text-muted-foreground">{f.clave}</span>
          </span>,
          f.campo,
          f.conteo,
        ])}
      />

      <Seccion
        titulo="Consultas sin respuesta"
        descripcion="Preguntas que Sol no pudo responder con el catálogo, agrupadas por el trámite que más se parecía. Un trámite que aparece mucho puede necesitar otro nombre o más sinónimos."
        vacio="Todavía no hay consultas sin respuesta."
        columnas={["Tipo", "Lo más parecido", "Consultas"]}
        filas={d.sinRespuesta.map((s) => [MODOS[s.modo] ?? s.modo, s.etiqueta, s.conteo])}
      />

      <Seccion
        titulo="¿Te sirvió?"
        descripcion={`Respuestas al «¿Te sirvió?» por tipo de respuesta. El porcentaje sólo se muestra con ${MIN_MUESTRA} respuestas o más.`}
        vacio="Todavía nadie ha respondido."
        columnas={["Tipo de respuesta", "Sí", "No", "Le sirvió"]}
        filas={d.valoraciones.map((v) => [MODOS[v.modo] ?? v.modo, v.si, v.no, v.total >= MIN_MUESTRA ? `${Math.round((v.si / v.total) * 100)} %` : "Muestra insuficiente"])}
      />
    </div>
  );
}

function Seccion({ titulo, descripcion, vacio, columnas, filas }: { titulo: string; descripcion: string; vacio: string; columnas: string[]; filas: ReactNode[][] }) {
  return (
    <section aria-labelledby={`t-${titulo}`} className="space-y-3">
      <div>
        <h2 id={`t-${titulo}`} className="text-xl font-semibold text-navy">
          {titulo}
        </h2>
        <p className="mt-1 text-sm text-muted-foreground">{descripcion}</p>
      </div>
      {filas.length === 0 ? (
        <p className="rounded-[1.5rem] border border-dashed border-border bg-card px-5 py-6 text-sm text-muted-foreground">{vacio}</p>
      ) : (
        <div className="overflow-x-auto rounded-[1.5rem] border border-border/70 bg-card outline-none focus-visible:ring-[3px] focus-visible:ring-ring/50" tabIndex={0} role="region" aria-label={titulo}>
          <table className="w-full min-w-[520px] text-sm">
            <caption className="sr-only">{titulo}</caption>
            <thead>
              <tr className="border-b text-left text-xs text-muted-foreground">
                {columnas.map((c, i) => (
                  <th key={c} scope="col" className={`px-5 py-3 font-semibold ${i > 0 && i === columnas.length - 1 ? "text-right" : ""}`}>
                    {c}
                  </th>
                ))}
              </tr>
            </thead>
            <tbody>
              {filas.map((f, i) => (
                <tr key={i} className="border-b border-border/60 last:border-0">
                  {f.map((celda, j) => (
                    <td key={j} className={`px-5 py-3 text-navy ${j > 0 && j === f.length - 1 ? "tabular text-right font-semibold" : ""}`}>
                      {celda}
                    </td>
                  ))}
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      )}
    </section>
  );
}
