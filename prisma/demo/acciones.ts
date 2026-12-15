import { FECHA_REFERENCIA, prng } from "./generador";

/**
 * Acciones de mejora DEMOSTRATIVAS (esDemo = true) para todas las dependencias, para que /acciones, el panel y sus
 * gráficas se vean completos. Son ejemplos genéricos, no compromisos reales de ninguna dependencia, y la página los
 * marca como «Ejemplo demostrativo». Cubren los cuatro estados, acciones publicadas y sin publicar, y compromisos
 * futuros y vencidos. Determinista: el mismo catálogo da siempre las mismas filas.
 *
 * Su autor es una cuenta de marcador SIN ACCESO (inactiva y con un hash que no es una contraseña): ver
 * USUARIO_MARCADOR. No es una cuenta del panel.
 */
export const USUARIO_MARCADOR = {
  id: "demo-sin-acceso",
  email: "demo-sin-acceso@hteoye.example",
  nombre: "Equipo demostrativo (sin acceso)",
  /** No es un hash de bcrypt: ninguna contraseña lo satisface, así que no se puede iniciar sesión con esta cuenta. */
  passwordHash: "!sin-acceso",
  rol: "ADMINISTRADOR",
} as const;

export type EstadoAccion = "PENDIENTE" | "EN_REVISION" | "EN_PROCESO" | "CONCLUIDA";

export type AccionDemo = {
  id: string;
  dependenciaSlug: string;
  /** Clave HMO de un trámite de esa dependencia (o null si la acción es para toda la dependencia). */
  clave: string | null;
  titulo: string;
  descripcion: string;
  estado: EstadoAccion;
  fechaCompromiso: Date | null;
  validada: boolean;
  validadaEn: Date | null;
  publicada: boolean;
  publicadaEn: Date | null;
  createdAt: Date;
};

const PLANTILLAS: { titulo: string; descripcion: string; paraTramite: boolean }[] = [
  { titulo: "Requisitos visibles en ventanilla y en línea", descripcion: "Colocar la lista de requisitos en cada ventanilla y publicar la misma lista en el portal de trámites, para reducir las visitas repetidas.", paraTramite: true },
  { titulo: "Turnos por mensaje para reducir filas", descripcion: "Probar un sistema de turnos que avise por mensaje cuando se acerque el turno, en la oficina con más espera.", paraTramite: false },
  { titulo: "Horario extendido en temporada alta", descripcion: "Abrir más horas en los días y meses de mayor demanda, y avisarlo con anticipación en el portal.", paraTramite: false },
  { titulo: "Capacitación en trato y atención ciudadana", descripcion: "Taller para el personal de ventanilla sobre trato respetuoso, lenguaje claro y orientación al público.", paraTramite: false },
  { titulo: "Aviso de que el trámite no cobra de más", descripcion: "Carteles y mensajes que indiquen el costo oficial y que ninguna persona servidora puede pedir pagos fuera de caja.", paraTramite: true },
  { titulo: "Seguimiento del trámite con folio", descripcion: "Entregar un folio al iniciar el trámite y permitir consultar su avance por teléfono o en línea.", paraTramite: true },
  { titulo: "Revisión de requisitos repetidos", descripcion: "Revisar qué documentos ya tiene el Ayuntamiento para dejar de pedirlos de nuevo a la persona solicitante.", paraTramite: true },
  { titulo: "Módulo de orientación en la entrada", descripcion: "Una persona orientadora que indique a qué ventanilla ir y qué documentos llevar, para evitar que envíen a la gente de una ventanilla a otra.", paraTramite: false },
  { titulo: "Formato único y descargable", descripcion: "Unificar el formato de solicitud y publicarlo para llenarlo antes de ir a la oficina.", paraTramite: true },
  { titulo: "Atención telefónica en horario ampliado", descripcion: "Ampliar el horario de la línea telefónica y confirmar que los números publicados en el portal contestan.", paraTramite: false },
];

/** Estados en rotación entre dependencias, para que todos aparezcan en los tableros. */
const ESTADOS: EstadoAccion[] = ["CONCLUIDA", "EN_PROCESO", "EN_PROCESO", "EN_REVISION", "PENDIENTE", "CONCLUIDA", "EN_PROCESO", "EN_REVISION", "PENDIENTE"];

const DIA = 86_400_000;

export function accionesDemo(
  dependencias: { slug: string }[],
  tramites: { clave: string; dependenciaSlug: string; orden: number }[],
): AccionDemo[] {
  const ref = Date.parse(FECHA_REFERENCIA);
  const filas: AccionDemo[] = [];
  const slugs = dependencias.map((d) => d.slug).sort();
  slugs.forEach((slug, d) => {
    const propios = tramites.filter((t) => t.dependenciaSlug === slug).sort((a, b) => a.orden - b.orden || a.clave.localeCompare(b.clave));
    const azar = prng(4242 + d * 97);
    const cuantas = 2 + (d % 3 === 0 ? 1 : 0);
    for (let k = 0; k < cuantas; k++) {
      const indice = d * 3 + k;
      const plantilla = PLANTILLAS[(d * 2 + k * 3 + Math.floor(azar() * 3)) % PLANTILLAS.length];
      const estado = ESTADOS[indice % ESTADOS.length];
      const tramite = plantilla.paraTramite && propios.length ? propios[Math.floor(azar() * Math.min(propios.length, 6))] : null;
      const creada = ref - (25 + Math.floor(azar() * 150)) * DIA;
      const publicada = estado === "CONCLUIDA" || estado === "EN_PROCESO" || (estado === "EN_REVISION" && azar() < 0.5);
      const validadaEn = publicada ? creada + (2 + Math.floor(azar() * 8)) * DIA : null;
      const publicadaEn = validadaEn ? validadaEn + Math.floor(azar() * 3) * DIA : null;
      // Compromisos: concluidas en el pasado; en proceso casi siempre a futuro y alguna vencida; el resto a futuro.
      const compromiso =
        estado === "CONCLUIDA"
          ? ref - (3 + Math.floor(azar() * 40)) * DIA
          : estado === "EN_PROCESO" && azar() < 0.25
            ? ref - (2 + Math.floor(azar() * 20)) * DIA
            : ref + (15 + Math.floor(azar() * 105)) * DIA;
      filas.push({
        id: `demo-accion-${String(d + 1).padStart(2, "0")}-${k + 1}`,
        dependenciaSlug: slug,
        clave: tramite?.clave ?? null,
        titulo: plantilla.titulo,
        descripcion: `Ejemplo demostrativo: ${plantilla.descripcion}`,
        estado,
        fechaCompromiso: new Date(compromiso),
        validada: publicada,
        validadaEn: validadaEn ? new Date(validadaEn) : null,
        publicada,
        publicadaEn: publicadaEn ? new Date(publicadaEn) : null,
        createdAt: new Date(creada),
      });
    }
  });
  return filas;
}
