import { TRAMITES, nombreTramite, type Tramite } from "./catalogo";
import { SINONIMOS } from "./sinonimos";

/**
 * Búsqueda léxica BM25 sobre el catálogo (sin red, siempre disponible) y confianza de la recuperación.
 * Módulo puro: lo usan la ruta del asistente, el examen de calidad y las pruebas.
 *
 * La pregunta se corrige antes de buscar (el catálogo, no): sinónimos coloquiales, diminutivos («plaquitas»),
 * errores de ortografía por sonido («rekisitos», «bacuna», «lisencia») y por una o dos letras («orario»).
 */

const VACIAS = new Set(
  "a al algo algun alguna como con cual cuales cuando de del el ella ellos en entre era es esa ese eso esta este esto fue ha hay la las le les lo los mas me mi mis muy no nos o para pero por que quien se sea si sin sobre son su sus te tiene tu tus un una uno unos y ya yo quiero necesito puedo hacer donde cuanto cuesta tramite tramites como saber informacion favor hola oye buenas buenos dias tardes noches gracias ocupo quisiera sacar tramitar ayuda dime me podrias pa pal porfa porfavor ahi aqui hago tengo debo deben puede pueden".split(
    " ",
  ),
);

/**
 * Palabras que indican QUÉ se pregunta (costo, horario…), no CUÁL trámite. Se quitan de la búsqueda para que
 * «¿cuál es el horario de la tarifa social?» busque «tarifa social».
 */
const DE_INTENCION = new Set(
  "requisito requisitos costo costos precio precios cobran cobra vale sale horario horarios hora horas abren cierran atienden telefono telefonos llamar contacto correo whatsapp plazo tarda tardan demora tiempo dias direccion ubicacion oficina oficinas domicilio queda linea internet online web pagina digital fundamento fundamentos ley leyes reglamento reglamentos norma normas articulo articulos basa base sustento marco juridico".split(
    " ",
  ),
);

const normalizar = (texto: string) =>
  texto
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase();

/** Recorte de sufijos: une «contratar», «contratación» y «contratos». */
export function raiz(p: string) {
  for (const s of ["aciones", "iciones", "acion", "icion", "amiento", "imiento", "ando", "iendo", "aron", "ieron", "ados", "idos", "adas", "idas", "ado", "ido", "ada", "ida", "ar", "er", "ir", "es", "s"]) {
    if (p.endsWith(s) && p.length - s.length >= 4) return p.slice(0, -s.length);
  }
  return p;
}

/** Clave fonética del español: une letras que suenan igual (h muda, b/v, s/z/c suave, c/k/qu, ll/y, rr). */
export function claveFonetica(p: string) {
  return p
    .replace(/ch/g, "§")
    .replace(/h/g, "")
    .replace(/§/g, "ch")
    .replace(/qu/g, "k")
    .replace(/c([ei])/g, "s$1")
    .replace(/c/g, "k")
    .replace(/z/g, "s")
    .replace(/v/g, "b")
    .replace(/ll/g, "y")
    .replace(/x/g, "ks")
    .replace(/(.)\1+/g, "$1");
}

function distancia(a: string, b: string, maximo: number) {
  if (Math.abs(a.length - b.length) > maximo) return maximo + 1;
  let previa = Array.from({ length: b.length + 1 }, (_, j) => j);
  for (let i = 1; i <= a.length; i++) {
    const fila = [i];
    let minimo = i;
    for (let j = 1; j <= b.length; j++) {
      fila[j] = Math.min(previa[j] + 1, fila[j - 1] + 1, previa[j - 1] + (a[i - 1] === b[j - 1] ? 0 : 1));
      minimo = Math.min(minimo, fila[j]);
    }
    if (minimo > maximo) return maximo + 1;
    previa = fila;
  }
  return previa[b.length];
}

const palabras = (texto: string) => normalizar(texto).split(/[^a-z0-9ñ]+/).filter(Boolean);

function textoIndexable(t: Tramite) {
  // El nombre y la dependencia pesan más: se repiten.
  return [t.nombre, t.nombre, t.nombre, t.dependencia, t.dependencia, t.sector, t.modalidad, t.objetivo, t.aplicaA, t.requisitos.slice(0, 1500), t.documentoObtenido].join(" ");
}

/* ---------- Vocabulario para corregir la pregunta ---------- */

/**
 * Palabras comunes que no están en el catálogo pero que no son errores: no se «corrigen» (evita convertir
 * «perdieron» en «pudieron» o «carro» en «cargo»).
 */
const COMUNES = new Set(
  "queda quedan quede perdi perdio perdieron perdida perdido llevaron llevo llevar saco sacarlo sacarla quitaron robaron casa calle familia quiero quieren ocupo ocupamos hacer poner ponerle levantar prende llega llego nueva nuevo cobran cobraron cobro pidieron pidio dieron dio paso pasa pasar hablo hablar mande manda sirve funciona esquina vecino vecina mama papa hijo hija esposo esposa trabajo escuela dinero pesos mes ano semana manana hoy ayer bien mal gracias".split(" "),
);

const PALABRAS_DE_PREGUNTA = "requisitos horario horarios telefono costo cuesta cuanto precio plazo tarda direccion donde oficina linea internet evaluar calificar queja denuncia".split(" ");

const vocabulario = (() => {
  const frecuencia = new Map<string, number>();
  for (const t of TRAMITES) for (const p of palabras(textoIndexable(t) + " " + nombreTramite(t))) if (p.length > 2) frecuencia.set(p, (frecuencia.get(p) ?? 0) + 1);
  for (const p of [...PALABRAS_DE_PREGUNTA, ...Object.values(SINONIMOS).flatMap((v) => v.split(" "))]) frecuencia.set(p, (frecuencia.get(p) ?? 0) + 50);
  const raices = new Set([...frecuencia.keys()].map(raiz));
  const porFonetica = new Map<string, string>();
  for (const [p, f] of [...frecuencia].sort((a, b) => b[1] - a[1])) {
    const k = claveFonetica(p);
    if (!porFonetica.has(k)) porFonetica.set(k, p);
    void f;
  }
  const porInicial = new Map<string, string[]>();
  for (const p of frecuencia.keys()) if (p.length >= 4) porInicial.set(p[0], [...(porInicial.get(p[0]) ?? []), p]);
  return { frecuencia, raices, porFonetica, porInicial };
})();

const cacheCorreccion = new Map<string, string>();

/** Corrige una palabra de la pregunta contra el vocabulario del catálogo (o la deja igual). */
export function corregirPalabra(p: string): string {
  if (p.length < 3 || /\d/.test(p) || vocabulario.frecuencia.has(p) || VACIAS.has(p) || COMUNES.has(p) || SINONIMOS[p] || vocabulario.raices.has(raiz(p))) return p;
  const guardada = cacheCorreccion.get(p);
  if (guardada) return guardada;
  let r = p;
  // Diminutivos: «plaquitas» → «placas», «perrito» → «perro», «puestito» → «puesto».
  const diminutivo = p.match(/^(.{3,}?)(qu|gu|c)?it(o|a|os|as)$/);
  const base = diminutivo && diminutivo[1] + ({ qu: "c", gu: "g", c: "" }[diminutivo[2] ?? ""] ?? "") + diminutivo[3];
  if (base && vocabulario.frecuencia.has(base)) r = base;
  else {
    // Por sonido, también en singular («bekas» → «becas» → «beca»).
    const fonetica = vocabulario.porFonetica.get(claveFonetica(p)) ?? (p.endsWith("s") ? vocabulario.porFonetica.get(claveFonetica(p.slice(0, -1))) : undefined);
    if (fonetica) r = fonetica;
    else if (p.length >= 5) {
      const maximo = p.length >= 8 ? 2 : 1;
      let mejor: [string, number, number] | null = null;
      for (const c of vocabulario.porInicial.get(p[0]) ?? []) {
        const d = distancia(p, c, maximo);
        const f = vocabulario.frecuencia.get(c) ?? 0;
        if (d <= maximo && (!mejor || d < mejor[1] || (d === mejor[1] && f > mejor[2]))) mejor = [c, d, f];
      }
      if (mejor) r = mejor[0];
    }
  }
  cacheCorreccion.set(p, r);
  return r;
}

/** Aplica sinónimos (frases primero) y corrige cada palabra. Devuelve texto normalizado. */
export function corregirPregunta(texto: string) {
  let t = ` ${palabras(texto).join(" ")} `;
  for (const frase of Object.keys(SINONIMOS).sort((a, b) => b.length - a.length)) {
    if (t.includes(` ${frase} `)) t = t.replace(` ${frase} `, ` ${frase} ${SINONIMOS[frase]} `);
  }
  return t
    .trim()
    .split(" ")
    .map(corregirPalabra)
    .join(" ");
}

/** Tokens de un texto del catálogo (sin corrección). */
function tokenizarCatalogo(texto: string) {
  return palabras(texto)
    .filter((p) => p.length > 1 && !VACIAS.has(p))
    .map(raiz);
}

/** Tokens de una pregunta: corregida, sin palabras vacías y, si se pide, sin las que indican la intención. */
export function tokenizar(texto: string, { sinIntencion = false } = {}): string[] {
  return corregirPregunta(texto)
    .split(" ")
    .filter((p) => p.length > 1 && !VACIAS.has(p) && !(sinIntencion && DE_INTENCION.has(p)))
    .map(raiz);
}

const K1 = 1.4;
const B = 0.75;

const indice = (() => {
  const docs = TRAMITES.map((t) => {
    const tokens = tokenizarCatalogo(textoIndexable(t));
    const frec = new Map<string, number>();
    for (const tk of tokens) frec.set(tk, (frec.get(tk) ?? 0) + 1);
    return { frec, largo: tokens.length, nombre: new Set(tokenizarCatalogo(`${t.nombre} ${nombreTramite(t)}`)) };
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

/**
 * Palabras coloquiales que un sinónimo ya tradujo («troca», «corralón», «carnita asada»): su traducción está en la
 * consulta, así que no cuentan dos veces para la cobertura.
 */
const ORIGENES_SINONIMO = (() => {
  const destino = new Set(Object.values(SINONIMOS).flatMap((v) => v.split(" ")).map(raiz));
  return new Set(Object.keys(SINONIMOS).flatMap((k) => k.split(" ")).filter((p) => p.length > 1 && !VACIAS.has(p)).map(raiz).filter((r) => !destino.has(r)));
})();

/**
 * Palabras de la consulta que cuentan para la cobertura: las que existen en el catálogo (una palabra que no aparece en
 * ningún trámite no ayuda a distinguir entre ellos) y que no son el original de un sinónimo ya traducido.
 */
function terminosCobertura(consulta: string, { soloConocidos = true } = {}) {
  return [...new Set(tokenizar(consulta, { sinIntencion: true }))].filter((t) => (!soloConocidos || indice.df.has(t)) && !ORIGENES_SINONIMO.has(t));
}

/** Cobertura estricta: cuenta también las palabras que no están en el catálogo («receta», «chiste»). */
function coberturaEstricta(consulta: string, i: number) {
  const terminos = terminosCobertura(consulta, { soloConocidos: false });
  const nombre = indice.docs[i].nombre;
  return terminos.length ? terminos.filter((t) => nombre.has(t)).length / terminos.length : 0;
}

/** Proporción de las palabras de la consulta (las que cuentan) que están en el nombre del trámite. */
export function coberturaNombre(consulta: string, i: number) {
  const terminos = terminosCobertura(consulta);
  const nombre = indice.docs[i].nombre;
  return terminos.length ? terminos.filter((t) => nombre.has(t)).length / terminos.length : 0;
}

/** ¿El nombre del trámite tiene exactamente las palabras de la consulta? («licencia de uso de suelo»). */
function nombreExacto(terminos: string[], i: number) {
  const nombre = indice.docs[i].nombre;
  return terminos.length > 0 && nombre.size === terminos.length && terminos.every((t) => nombre.has(t));
}

export type Confianza = {
  nivel: "alta" | "baja" | "ninguna";
  tramite: Tramite | null;
  /** Puntaje BM25 del primero, razón entre el primero y el segundo, y cobertura del nombre. */
  puntaje: number;
  margen: number;
  cobertura: number;
  /** Cobertura contando también las palabras que no existen en el catálogo (para la «ficha más parecida»). */
  estricta: number;
};

/** Umbrales calibrados con la partición de ajuste del examen de calidad (tests/asistente/examen.json). */
export const UMBRALES = { puntaje: 6, margen: 1.3, cobertura: 0.5, coberturaSola: 0.99 };

/**
 * ¿Qué tan seguro es que la consulta se refiere a un trámite?
 *  - Si algún trámite de los 5 primeros tiene exactamente las palabras de la consulta en su nombre, es ése (alta).
 *  - Alta si el primero destaca claramente (puntaje y margen) y comparte con su nombre al menos la mitad de las
 *    palabras de la consulta, o si todas las palabras de la consulta están en su nombre y en el de ningún otro.
 */
export function confianzaDe(consulta: string, resultados: Resultado[] = buscarBM25(consulta, 5)): Confianza {
  const [primero, segundo] = resultados;
  if (!primero) return { nivel: "ninguna", tramite: null, puntaje: 0, margen: 0, cobertura: 0, estricta: 0 };
  const terminos = [...new Set(tokenizar(consulta, { sinIntencion: true }))];
  const exacto = resultados.find((r) => nombreExacto(terminos, r.i));
  if (exacto) return { nivel: "alta", tramite: TRAMITES[exacto.i], puntaje: exacto.s, margen: exacto === primero && segundo ? primero.s / segundo.s : Infinity, cobertura: 1, estricta: 1 };
  const cobertura = coberturaNombre(consulta, primero.i);
  const margen = segundo ? primero.s / segundo.s : Infinity;
  const destaca = primero.s >= UMBRALES.puntaje && margen >= UMBRALES.margen && cobertura >= UMBRALES.cobertura;
  // «Todas las palabras están en su nombre y en el de ningún otro» se mide con la cobertura estricta: una sola palabra
  // conocida rodeada de palabras ajenas («receta de carne asada») no basta.
  const estricta = coberturaEstricta(consulta, primero.i);
  const nombreUnico = estricta >= UMBRALES.coberturaSola && !(segundo && coberturaEstricta(consulta, segundo.i) >= UMBRALES.coberturaSola);
  return {
    nivel: destaca || nombreUnico ? "alta" : "baja",
    tramite: TRAMITES[primero.i],
    puntaje: primero.s,
    margen,
    cobertura,
    estricta,
  };
}

/* ---------- Ambigüedad ---------- */

export type Opcion = { tramite: Tramite; etiqueta: string };

/**
 * Consulta ambigua: varios trámites tienen todas sus palabras en el nombre («licencia», «tarifa social»,
 * «traslado de dominio»). Devuelve 2 a 4 opciones para aclarar, o null si no es ambigua.
 * Con muchos candidatos se agrupa por la palabra que sigue en el nombre («licencia de construcción», «licencia
 * de funcionamiento»…), y cada opción lleva a una consulta más precisa.
 */
export function opcionesAclaracion(consulta: string): { pregunta: string; opciones: Opcion[] } | null {
  const terminos = [...new Set(tokenizar(consulta, { sinIntencion: true }))];
  if (!terminos.length || terminos.length > 4) return null;
  const candidatos = indice.docs
    .map((d, i) => ({ i, d }))
    .filter(({ d }) => terminos.every((t) => d.nombre.has(t)))
    .map(({ i }) => TRAMITES[i]);
  if (candidatos.length < 2) return null;
  const legible = palabras(corregirPregunta(consulta)).filter((p) => !VACIAS.has(p) && !DE_INTENCION.has(p)).join(" ");
  const ordenar = (lista: Tramite[]) => [...lista].sort((a, b) => nombreTramite(a).length - nombreTramite(b).length);
  if (candidatos.length <= 4) {
    return { pregunta: `Hay ${candidatos.length} trámites de «${legible}». ¿Cuál necesitas?`, opciones: ordenar(candidatos).map((t) => ({ tramite: t, etiqueta: nombreTramite(t) })) };
  }
  // Agrupar por las dos palabras siguientes a la última palabra de la consulta en el nombre.
  const ultimo = terminos[terminos.length - 1];
  const grupos = new Map<string, Tramite[]>();
  for (const t of candidatos) {
    const ps = palabras(nombreTramite(t));
    const pos = ps.findIndex((p) => raiz(p) === ultimo);
    const siguiente = ps.slice(pos + 1).filter((p) => !["de", "del", "la", "el", "para", "y", "en", "a", "o", "por"].includes(p))[0];
    const clave = siguiente ? `${ps.slice(0, pos + 1).join(" ")} … ${siguiente}` : ps.slice(0, pos + 1).join(" ");
    grupos.set(clave, [...(grupos.get(clave) ?? []), t]);
  }
  const mayores = [...grupos.values()].sort((a, b) => b.length - a.length || nombreTramite(ordenar(a)[0]).length - nombreTramite(ordenar(b)[0]).length).slice(0, 4);
  return {
    pregunta: `Hay ${candidatos.length} trámites de «${legible}». ¿Cuál de estos se parece al tuyo?`,
    opciones: mayores.map((g) => ({ tramite: ordenar(g)[0], etiqueta: nombreTramite(ordenar(g)[0]) })),
  };
}
