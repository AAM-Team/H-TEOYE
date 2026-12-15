import type { Metadata } from "next";
import Link from "next/link";
import { EncabezadoPagina } from "@/components/portal/encabezado-pagina";
import { Prosa } from "@/components/portal/prosa";
import { CAMPOS, FUENTE_TRAMITES, TOTAL_TRAMITES, TRAMITES, URL_DENUNCIAS, camposFaltantes, fechaLegible } from "@/lib/asistente/catalogo";
import { MARCA_REDACCION } from "@/lib/validaciones/datos-personales";

export const metadata: Metadata = {
  title: "Cómo responde Sol",
  description: "Fuentes, funcionamiento, límites y verificación de cifras del asistente «Sol» de H-TEOYE.",
};

/** Cuántos trámites no publican cada dato, calculado del catálogo en cada compilación. */
function faltantesPorCampo() {
  const conteo = new Map<string, number>();
  for (const t of TRAMITES) for (const c of camposFaltantes(t)) conteo.set(c, (conteo.get(c) ?? 0) + 1);
  return (Object.keys(CAMPOS) as (keyof typeof CAMPOS)[])
    .map((c) => ({ campo: CAMPOS[c], total: conteo.get(c) ?? 0 }))
    .filter((x) => x.total > 0)
    .sort((a, b) => b.total - a.total);
}

export default function ComoRespondeSolPage() {
  const fecha = fechaLegible();
  const faltantes = faltantesPorCampo();
  const conFundamento = TRAMITES.filter((t) => t.fundamento?.trim()).length;
  return (
    <>
      <EncabezadoPagina
        migas={[{ href: "/", etiqueta: "Inicio" }, { etiqueta: "Cómo responde Sol" }]}
        titulo="Cómo responde Sol"
        descripcion={`De dónde sale la información del asistente, qué hace, qué no hace y cómo comprobamos sus cifras. Catálogo consultado el ${fecha}.`}
      />
      <div className="mx-auto max-w-3xl px-4 py-10 sm:px-6">
        <Prosa>
          <h2>De dónde sale la información</h2>
          <p>
            Sol responde con los {TOTAL_TRAMITES} trámites que publica el{" "}
            <a href={FUENTE_TRAMITES} target="_blank" rel="noopener noreferrer">
              Portal de Trámites y Servicios del Ayuntamiento de Hermosillo
            </a>
            . Descargamos esas fichas cada cierto tiempo; la última vez fue el <strong>{fecha}</strong>. Si el portal cambia
            después de esa fecha, Sol no lo sabe hasta la siguiente descarga. Cada respuesta indica de qué trámite salió, enlaza
            al portal oficial y repite la fecha de consulta.
          </p>
          <p>H-TEOYE es un proyecto ciudadano independiente. No es un servicio oficial del Ayuntamiento y Sol no habla en su nombre.</p>

          <h2>Qué hace</h2>
          <ul>
            <li>Te dice requisitos, costo, plazo, horario, teléfono, dirección y si el trámite se hace en línea, tal como los publica el portal.</li>
            <li>
              Cuando la pregunta es clara (por ejemplo, «¿cuánto cuesta el permiso de carga y descarga?»), responde directo desde la
              ficha oficial, sin inteligencia artificial.
            </li>
            <li>
              Entiende faltas de ortografía y formas de hablar de Sonora («ocupo», «troca», «corralón», «carnita asada»).
            </li>
            <li>
              Si tu pregunta puede referirse a varios trámites («licencia»), te pregunta cuál con botones para elegir, en lugar de
              adivinar.
            </li>
            <li>
              Cuando la pregunta es más abierta, la inteligencia artificial (Gemini, de Google) sólo <strong>elige</strong> entre los
              trámites del catálogo; la respuesta sale de la ficha oficial. Si hace falta redactar, lo hace sólo con esa ficha.
            </li>
            <li>
              Si la inteligencia artificial no está disponible o tarda demasiado, te muestra la ficha oficial del trámite, pero sólo si se
              parece lo suficiente a tu pregunta. Si no encuentra uno, te lo dice en lugar de mostrarte una ficha al azar.
            </li>
            <li>
              Si un trámite tiene al menos 5 evaluaciones ciudadanas, te da un consejo basado en ellas (por ejemplo, qué es lo peor
              calificado). Sólo usa totales, nunca evaluaciones individuales.
            </li>
            <li>
              Te lleva a <Link href="/dependencias">evaluar la atención</Link> que recibiste y, si te pidieron un pago no oficial o te
              trataron mal, al{" "}
              <a href={URL_DENUNCIAS} target="_blank" rel="noopener noreferrer">
                sistema oficial de quejas y denuncias
              </a>
              . Si le dices cuánto te cobraron, lo compara con el costo que publica el portal, y la encuesta se abre con la pregunta del
              pago no oficial ya marcada (puedes cambiarla).
            </li>
          </ul>

          <h2>Voz, lectura en voz alta y archivos</h2>
          <ul>
            <li>
              <strong>Escuchar:</strong> cada respuesta tiene un botón para oírla. La voz la genera tu propio navegador; no se envía nada.
            </li>
            <li>
              <strong>Dictar</strong>: tu navegador o el proveedor de inteligencia artificial convierten tu voz en
              texto. Verás el texto antes de enviarlo. No guardamos el audio ni el texto, y se tachan los datos personales.
            </li>
            <li>
              <strong>Adjuntar una foto o un PDF</strong>: por ejemplo, un ticket para comparar lo que te cobraron con
              el costo oficial. La imagen se reduce y se le quitan sus metadatos antes de salir de tu dispositivo. La inteligencia
              artificial sólo lee montos y conceptos; la comparación la hacen reglas fijas. El archivo no se guarda. Evita subir
              documentos con tus datos personales.
            </li>
          </ul>

          <h2>Qué no hace</h2>
          <ul>
            <li>No hace trámites, no cobra, no agenda citas ni recibe documentos.</li>
            <li>No recibe denuncias: H-TEOYE sólo te lleva al sistema oficial.</li>
            <li>
              No responde sobre trámites del Estado o de la Federación (pasaporte, INE, IMSS, SAT…): te dice qué dependencia los atiende
              y, si comprobamos que funciona, su sitio oficial.
            </li>
            <li>No guarda tus conversaciones: el historial vive sólo en tu navegador y se borra al cerrar la pestaña o al empezar una conversación nueva.</li>
            <li>
              Para mejorar, sólo cuenta cuántas preguntas no pudo responder y cuántas personas respondieron «¿Te sirvió?», por tipo de
              respuesta y trámite. No guarda el texto de tu pregunta ni datos tuyos.
            </li>
          </ul>

          <h2>Qué datos se tachan antes de enviar tu pregunta a la IA</h2>
          <p>
            Antes de que tu mensaje salga hacia la inteligencia artificial, se reemplazan por «{MARCA_REDACCION}» estos datos: correos
            electrónicos, CURP, RFC, números de teléfono y secuencias largas de dígitos (folios, expedientes, cuentas o tarjetas). No
            hace falta que compartas tu nombre ni ningún dato personal para preguntar.
          </p>

          <h2>Cómo comprobamos las cifras</h2>
          <p>
            Cada oración de una respuesta generada por la IA se revisa antes de mostrarse. Si menciona un monto en pesos, una cantidad
            en UMA o VUMAV, un plazo, un teléfono o una hora que no aparece en las fichas oficiales que se usaron para responder, esa
            oración se quita y la respuesta te avisa. Un monto convertido o redondeado (por ejemplo, de VUMAV a pesos) también se quita,
            porque no está publicado así.
          </p>

          <h2>Fundamento legal</h2>
          <p>
            Cada respuesta con trámite incluye el fundamento legal tal como lo publica el portal. Si ese texto cita un reglamento o una
            ley de la que encontramos una copia en un sitio oficial (del Ayuntamiento o del Congreso del Estado), te damos el enlace al
            documento y la fecha en que lo comprobamos. Si no encontramos copia oficial, lo decimos. Sol no interpreta las leyes: si
            necesitas saber qué te exige una norma, consulta el documento o a la dependencia.
          </p>

          <h2>Cuando el portal no publica un dato</h2>
          <p>
            Sol lo dice tal cual («el Ayuntamiento no publica este dato»), te da el teléfono o correo oficial para confirmarlo y te ofrece
            el botón <strong>«Avísanos que falta este dato»</strong>. Ese aviso es anónimo: sólo cuenta cuántas veces se pidió cada dato
            de cada trámite por día, sin texto ni datos de quien avisa.
          </p>
          {faltantes.length > 0 && (
            <>
              <p>Datos que no publica el portal, según la consulta del {fecha}:</p>
              <ul>
                {faltantes.map((f) => (
                  <li key={f.campo}>
                    {f.campo.charAt(0).toUpperCase() + f.campo.slice(1)}: {f.total} de {TOTAL_TRAMITES} trámites
                  </li>
                ))}
              </ul>
            </>
          )}
          <p>
            El portal también publica el fundamento jurídico de {conFundamento} de los {TOTAL_TRAMITES} trámites.
          </p>

          <h2>Límites conocidos</h2>
          <ul>
            <li>Sol puede elegir un trámite que no es el tuyo: revisa siempre el nombre en la fuente.</li>
            <li>
              Sin inteligencia artificial, Sol acierta el trámite en alrededor de 85 de cada 100 preguntas de nuestro examen; con ella, en
              alrededor de 96. Los detalles están en el repositorio del proyecto.
            </li>
            <li>La IA puede equivocarse al redactar aunque las cifras se comprueben. Ante cualquier duda, confirma con la dependencia.</li>
            <li>Los costos en UMA o VUMAV cambian cada año: el monto en pesos lo confirma la dependencia.</li>
            <li>Para cuidar el servicio hay un número máximo de mensajes por persona y por día.</li>
          </ul>
        </Prosa>
      </div>
    </>
  );
}
