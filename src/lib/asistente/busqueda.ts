import { TRAMITES, nombreTramite, type Tramite } from "./catalogo";

/**
 * Búsqueda léxica BM25 sobre el catálogo (sin red, siempre disponible) y confianza de la recuperación.
 * Módulo puro: lo usan la ruta del asistente, el examen de calidad y las pruebas.
 */

const VACIAS = new Set(
  "a al algo algun alguna como con cual cuales cuando de del el ella ellos en entre era es esa ese eso esta este esto fue ha hay la las le les lo los mas me mi mis muy no nos o para pero por que quien se sea si sin sobre son su sus te tiene tu tus un una uno unos y ya yo quiero necesito puedo hacer donde cuanto cuesta tramite tramites como saber informacion favor hola oye buenas buenos dias tardes noches gracias ocupo quisiera sacar tramitar ayuda dime me podrias".split(
    " ",
  ),
);

/**
 * Palabras que indican QUÉ se pregunta (costo, horario…), no CUÁL trámite. Se quitan de la búsqueda para que
 * «¿cuál es el horario de la tarifa social?» busque «tarifa social».
 */
const DE_INTENCION = new Set(
  "requisito requisitos costo costos precio precios cobran cobra vale sale horario horarios hora horas abren cierran atienden telefono telefonos llamar contacto correo whatsapp plazo tarda tardan demora tiempo dias direccion ubicacion oficina oficinas domicilio queda linea internet online web pagina digital".split(
    " ",
  ),
);

function raiz(p: string) {
  if (p.length > 5 && p.endsWith("es")) return p.slice(0, -2);
  if (p.length > 4 && p.endsWith("s")) return p.slice(0, -1);
  return p;
}

const normalizar = (texto: string) =>
  texto
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase();

export function tokenizar(texto: string, { sinIntencion = false } = {}): string[] {
  return normalizar(texto)
    .split(/[^a-z0-9ñ]+/)
    .filter((p) => p.length > 1 && !VACIAS.has(p) && !(sinIntencion && DE_INTENCION.has(p)))
    .map(raiz);
}

function textoIndexable(t: Tramite) {
  // El nombre y la dependencia pesan más: se repiten.
  return [t.nombre, t.nombre, t.nombre, t.dependencia, t.dependencia, t.sector, t.modalidad, t.objetivo, t.aplicaA, t.requisitos.slice(0, 1500), t.documentoObtenido].join(" ");
}

const K1 = 1.4;
const B = 0.75;

const indice = (() => {
  const docs = TRAMITES.map((t) => {
    const tokens = tokenizar(textoIndexable(t));
    const frec = new Map<string, number>();
    for (const tk of tokens) frec.set(tk, (frec.get(tk) ?? 0) + 1);
    return { frec, largo: tokens.length, nombre: new Set(tokenizar(`${t.nombre} ${nombreTramite(t)}`)) };
  });
  const df = new Map<string, number>();
  for (const d of docs) for (const tk of d.frec.keys()) df.set(tk, (df.get(tk) ?? 0) + 1);
  const promedio = docs.reduce((s, d) => s + d.largo, 0) / docs.length;
  return { docs, df, promedio, n: docs.length };
})();

export type Resultado = { i: number; s: number };

export function buscarBM25(consulta: string, limite = 10): Resultado[] {
  const terminos = [...new Set(tokenizar(consulta, { sinIntencion: true }))];
  const puntajes = indice.docs.map((d, i) => {
    let s = 0;
    for (const t of terminos) {
      const f = d.frec.get(t);
      if (!f) continue;
      const df = indice.df.get(t) ?? 0;
      const idf = Math.log(1 + (indice.n - df + 0.5) / (df + 0.5));
      s += idf * ((f * (K1 + 1)) / (f + K1 * (1 - B + (B * d.largo) / indice.promedio)));
    }
    return { i, s };
  });
  return puntajes
    .filter((p) => p.s > 0)
    .sort((a, b) => b.s - a.s)
    .slice(0, limite);
}

export const tramiteDe = (r: Resultado) => TRAMITES[r.i];

export type Confianza = {
  nivel: "alta" | "baja" | "ninguna";
  tramite: Tramite | null;
  /** Puntaje BM25 del primero, razón entre el primero y el segundo, y cobertura del nombre. */
  puntaje: number;
  margen: number;
  cobertura: number;
};

/** Umbrales calibrados con el examen de calidad (tests/asistente/examen.json). */
export const UMBRALES = { puntaje: 6, margen: 1.3, cobertura: 0.5, coberturaSola: 0.99 };

/**
 * ¿Qué tan seguro es que la consulta se refiere al primer trámite?
 * Alta si el primero destaca claramente (puntaje y margen) y comparte con su nombre al menos la mitad de las
 * palabras de la consulta; si todas las palabras de la consulta están en su nombre y en el de ningún otro; o si
 * la consulta es exactamente su nombre («tarifa social» frente a «tarifa social para el derecho de alumbrado»).
 */
export function confianzaDe(consulta: string, resultados: Resultado[] = buscarBM25(consulta, 5)): Confianza {
  const [primero, segundo] = resultados;
  if (!primero) return { nivel: "ninguna", tramite: null, puntaje: 0, margen: 0, cobertura: 0 };
  const terminos = [...new Set(tokenizar(consulta, { sinIntencion: true }))];
  const nombre = indice.docs[primero.i].nombre;
  const cobertura = terminos.length ? terminos.filter((t) => nombre.has(t)).length / terminos.length : 0;
  const margen = segundo ? primero.s / segundo.s : Infinity;
  const coberturaSegundo = segundo && terminos.length ? terminos.filter((t) => indice.docs[segundo.i].nombre.has(t)).length / terminos.length : 0;
  const destaca = primero.s >= UMBRALES.puntaje && margen >= UMBRALES.margen && cobertura >= UMBRALES.cobertura;
  const nombreUnico = cobertura >= UMBRALES.coberturaSola && coberturaSegundo < UMBRALES.coberturaSola;
  const nombreExacto = terminos.length > 0 && cobertura === 1 && nombre.size === terminos.length;
  return {
    nivel: destaca || nombreUnico || nombreExacto ? "alta" : "baja",
    tramite: TRAMITES[primero.i],
    puntaje: primero.s,
    margen,
    cobertura,
  };
}
