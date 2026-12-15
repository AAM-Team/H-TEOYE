import {
  URL_DENUNCIAS,
  URL_HDIGITAL,
  campoLegible,
  direccionLegible,
  fraseFaltante,
  nombreDependencia,
  nombreTramite,
  telefonosLegibles,
  tieneDato,
  type Campo,
  type Tramite,
} from "./catalogo";
import type { Intencion } from "./intenciones";

/**
 * Respuestas con plantilla, armadas sólo con los datos de la ficha oficial (sin IA).
 * Cada sección devuelve también los campos que faltan, para ofrecer el botón «Avísanos que falta este dato».
 */

export type Seccion = { texto: string; faltante?: Campo };

/** Lista de requisitos: una viñeta por renglón del portal (máximo 15; el resto, en el enlace oficial). */
function listaRequisitos(t: Tramite) {
  const lineas = campoLegible(t, "requisitos")
    .split("\n")
    .map((l) => l.replace(/^[-•*\d.)\s]+/, "").trim())
    .filter((l) => l.length > 2);
  const visibles = lineas.slice(0, 15).map((l) => `- ${l}`);
  if (lineas.length > 15) visibles.push(`- …y ${lineas.length - 15} más en la ficha oficial.`);
  return visibles.join("\n");
}

function seccion(t: Tramite, intencion: Intencion): Seccion {
  switch (intencion) {
    case "costo":
      if (!tieneDato(t, "costo")) return { texto: fraseFaltante(t, "costo"), faltante: "costo" };
      return {
        texto:
          `**Costo** (como lo publica el portal): ${campoLegible(t, "costo")}` +
          (/vumav|uma|vsm/i.test(t.costo) ? "\n\nVUMAV, UMA y VSM son unidades de medida: el monto en pesos de este año lo confirma la dependencia." : ""),
      };
    case "requisitos":
      if (!tieneDato(t, "requisitos")) return { texto: fraseFaltante(t, "requisitos"), faltante: "requisitos" };
      return { texto: `**Requisitos:**\n${listaRequisitos(t)}` };
    case "horario":
      if (!tieneDato(t, "horario")) return { texto: fraseFaltante(t, "horario"), faltante: "horario" };
      return { texto: `**Horario:** ${campoLegible(t, "horario").replace(/\n/g, " · ")}` };
    case "telefono": {
      const partes = [
        tieneDato(t, "telefono") && `**Teléfono:** ${telefonosLegibles(t.telefono).join(" · ")}`,
        tieneDato(t, "correo") && `**Correo:** ${t.correo.trim().toLowerCase()}`,
      ].filter(Boolean);
      return partes.length ? { texto: partes.join("\n") } : { texto: fraseFaltante(t, "telefono"), faltante: "telefono" };
    }
    case "plazo":
      if (!tieneDato(t, "plazo")) return { texto: fraseFaltante(t, "plazo"), faltante: "plazo" };
      return /^indefinido\.?$/i.test(t.plazo.trim())
        ? { texto: "**Plazo de respuesta:** el portal lo publica como «indefinido», es decir, no fija un plazo. Pregunta en la dependencia cuánto suele tardar." }
        : { texto: `**Plazo de respuesta:** ${campoLegible(t, "plazo")}` };
    case "donde":
      if (!tieneDato(t, "domicilio")) return { texto: fraseFaltante(t, "domicilio"), faltante: "domicilio" };
      return { texto: `**Dónde:** ${direccionLegible(t.domicilio)} (${nombreDependencia(t)})` };
    case "en_linea":
      if (t.enlaceEnLinea) {
        const hdigital = t.enlaceEnLinea.startsWith(URL_HDIGITAL);
        return { texto: `**En línea:** sí, puedes hacerlo en [${hdigital ? "HDIGITAL" : "el sitio del trámite"}](${t.enlaceEnLinea}).` };
      }
      return {
        texto: `**En línea:** el portal no indica que se pueda hacer en línea. Modalidad publicada: ${t.modalidad ? `«${t.modalidad}»` : "no especificada"}.`,
      };
  }
}

/** Respuesta directa a una o varias intenciones sobre un trámite. */
export function respuestaDirecta(t: Tramite, intenciones: Intencion[]) {
  const secciones = intenciones.map((i) => seccion(t, i));
  const texto = [`Sobre **${nombreTramite(t)}** (${nombreDependencia(t)}):`, ...secciones.map((s) => s.texto)].join("\n\n");
  return { texto, faltantes: secciones.map((s) => s.faltante).filter((f): f is Campo => Boolean(f)) };
}

/** Ficha resumida del trámite: respaldo cuando la IA no responde o cuando no hay una intención clara. */
export function fichaOficial(t: Tramite, { aviso }: { aviso?: string } = {}) {
  const secciones: Seccion[] = [
    tieneDato(t, "costo") ? seccion(t, "costo") : { texto: fraseFaltante(t, "costo"), faltante: "costo" },
    tieneDato(t, "requisitos") ? seccion(t, "requisitos") : { texto: fraseFaltante(t, "requisitos"), faltante: "requisitos" },
    tieneDato(t, "plazo") ? seccion(t, "plazo") : { texto: fraseFaltante(t, "plazo"), faltante: "plazo" },
    seccion(t, "donde"),
    tieneDato(t, "horario") ? seccion(t, "horario") : { texto: fraseFaltante(t, "horario"), faltante: "horario" },
    seccion(t, "telefono"),
    ...(t.enlaceEnLinea ? [seccion(t, "en_linea")] : []),
  ];
  const descripcion = campoLegible(t, "objetivo").split("\n")[0];
  const texto = [
    aviso,
    `**${nombreTramite(t)}** · ${nombreDependencia(t)}`,
    descripcion && descripcion.length > 3 ? descripcion : null,
    ...secciones.map((s) => s.texto),
  ]
    .filter(Boolean)
    .join("\n\n");
  return { texto, faltantes: [...new Set(secciones.map((s) => s.faltante).filter((f): f is Campo => Boolean(f)))] };
}

export const SALUDO =
  "¡Hola! Soy **Sol**. Pregúntame por un trámite del Ayuntamiento de Hermosillo: requisitos, costo, horario, teléfono, dónde se hace o si es en línea. También te ayudo a evaluar la atención que recibiste o a presentar una queja.";

export function respuestaDenuncia(t: Tramite | null) {
  return [
    "Lamento lo que te pasó. Si una persona servidora pública te pidió un pago que no es oficial, te trató mal o abusó de su cargo, puedes presentar tu queja o denuncia en el sistema oficial del Ayuntamiento: [Denuncias Hermosillo](" +
      URL_DENUNCIAS +
      "). Si hay riesgo inmediato, llama al 911.",
    t && tieneDato(t, "costo")
      ? `Como referencia, el costo publicado de **${nombreTramite(t)}** es: ${campoLegible(t, "costo").split("\n")[0]}`
      : "Si me dices qué trámite era, te digo cuánto cuesta según el portal oficial, para que compares.",
    "También puedes evaluar la atención en H-TEOYE (es anónima: no pedimos tu nombre) y marcar que te pidieron un pago no oficial. H-TEOYE no tramita denuncias.",
  ].join("\n\n");
}

export function respuestaEvaluar(t: Tramite | null) {
  return t
    ? `Puedes evaluar la atención que recibiste en **${nombreTramite(t)}** aquí: [Evaluar este trámite](/evaluar/clave/${t.clave}). Necesitas el folio del trámite y toma unos 2 minutos. Es anónimo: el folio nunca se publica.`
    : "¡Gracias por querer evaluar! Busca tu trámite en [Evaluar un trámite](/dependencias): necesitas el folio, eliges si fue presencial, en línea o por teléfono y calificas 5 aspectos. Toma unos 2 minutos y el folio nunca se publica.";
}

export const SIN_RESULTADOS =
  "No encontré ese trámite en el Portal de Trámites del Ayuntamiento de Hermosillo. Intenta con otras palabras (por ejemplo «predial», «licencia de construcción» o «agua»), o busca la lista completa en [Evaluar un trámite](/dependencias).";
