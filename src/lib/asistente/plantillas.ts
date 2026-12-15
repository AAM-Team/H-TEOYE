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
import { montosPublicados, pesos } from "./cobros";
import { fundamentoDe, textoFundamento } from "./fundamento";
import { textoLegible } from "@/lib/catalogo/reglas";

/**
 * Respuestas con plantilla, armadas sólo con los datos de la ficha oficial (sin IA).
 * Cada sección devuelve también los campos que faltan, para ofrecer el botón «Avísanos que falta este dato».
 */

export type Seccion = { texto: string; faltante?: Campo };

export type Requisito = { cantidad: number | null; tipo: "original" | "copia" | null; documento: string; detalle: string };

/**
 * Requisitos del portal agrupados: cada uno empieza con «N ORIGINAL - DOCUMENTO» o «N COPIA - DOCUMENTO» y los
 * renglones siguientes son su detalle («DEL SOLICITANTE»). Si un texto no tiene ese formato, cada renglón es un
 * requisito. No cambia palabras ni cifras (sólo mayúsculas y ortografía con textoLegible).
 */
export function agruparRequisitos(texto: string): Requisito[] {
  const lineas = textoLegible(texto)
    .split("\n")
    .map((l) => l.replace(/^[-•*]\s*/, "").trim())
    .filter((l) => l.length > 1);
  const encabezado = /^(\d+)\s+(original|copia)s?\s*-\s*(.+)$/i;
  if (!lineas.some((l) => encabezado.test(l))) return lineas.map((l) => ({ cantidad: null, tipo: null, documento: l, detalle: "" }));
  const lista: Requisito[] = [];
  for (const l of lineas) {
    const m = l.match(encabezado);
    if (m) lista.push({ cantidad: Number(m[1]), tipo: m[2].toLowerCase() as "original" | "copia", documento: m[3].replace(/_/g, ",").trim(), detalle: "" });
    else if (lista.length) {
      // Cada renglón de detalle se une con «; » y sin mayúscula inicial (salvo siglas).
      const r = lista[lista.length - 1];
      const parte = /^[A-ZÁÉÍÓÚÑ]{2,}\b/.test(l) ? l : l.charAt(0).toLocaleLowerCase("es-MX") + l.slice(1);
      r.detalle = r.detalle ? `${r.detalle.replace(/[.:]$/, "")}; ${parte}` : parte;
    }
    else lista.push({ cantidad: null, tipo: null, documento: l, detalle: "" });
  }
  return lista;
}

/** Un requisito en una viñeta: «- 1 original: Identificación oficial (del solicitante)». */
function textoRequisito(r: Requisito) {
  const cuantos = r.cantidad && r.tipo ? `${r.cantidad} ${r.tipo === "copia" ? (r.cantidad > 1 ? "copias" : "copia") : r.cantidad > 1 ? "originales" : "original"}: ` : "";
  // Sólo cambia la primera letra: el resto ya viene en tipo oración y con las siglas (INE, INM) en mayúsculas.
  const primera = (x: string, mayuscula: boolean) => (/^[A-ZÁÉÍÓÚÑ]{2,}\b/.test(x) ? x : (mayuscula ? x.charAt(0).toLocaleUpperCase("es-MX") : x.charAt(0).toLocaleLowerCase("es-MX")) + x.slice(1));
  return `- ${cuantos}${primera(r.documento, !cuantos)}${r.detalle ? ` (${primera(r.detalle.replace(/[.:]$/, ""), false)})` : ""}`;
}

/** Todos los requisitos en renglones legibles, sin viñeta (para «Mis trámites»). */
export function requisitosLegibles(t: Tramite): string[] {
  return agruparRequisitos(t.requisitos).map((r) => textoRequisito(r).replace(/^- /, ""));
}

/** Lista de requisitos: una viñeta por requisito (máximo 12; el resto, en el enlace oficial). */
function listaRequisitos(t: Tramite) {
  const lista = agruparRequisitos(t.requisitos);
  const visibles = lista.slice(0, 12).map(textoRequisito);
  if (lista.length > 12) visibles.push(`- …y ${lista.length - 12} más en la ficha oficial.`);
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
    case "fundamento": {
      const f = fundamentoDe(t);
      return f ? { texto: textoFundamento(f) } : { texto: fraseFaltante(t, "fundamento"), faltante: "fundamento" };
    }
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

/**
 * Queja o cobro indebido. Con el trámite reconocido, el enlace a la encuesta lleva la pregunta del pago no oficial ya
 * marcada (/evaluar/clave/<clave>?pago=si). Si la persona dijo cuánto le cobraron, el orquestador agrega la comparación.
 */
export function respuestaDenuncia(t: Tramite | null, { conMonto = false } = {}) {
  const montos = t ? montosPublicados(t) : [];
  const referencia = !t
    ? "Si me dices qué trámite era, te digo cuánto cuesta según el portal oficial, para que compares."
    : conMonto
      ? null
      : !tieneDato(t, "costo")
        ? `El Ayuntamiento no publica el costo de **${nombreTramite(t)}** en su portal; pide siempre un recibo oficial.`
        : montos.length
          ? `Como referencia, el portal publica para **${nombreTramite(t)}** ${montos.length === 1 ? "este monto" : "estos montos"}: ${montos.map(pesos).join(", ")}.`
          : `Como referencia, el portal publica el costo de **${nombreTramite(t)}** así: «${campoLegible(t, "costo").split("\n")[0]}».`;
  return [
    "Lamento lo que te pasó. Si una persona servidora pública te pidió un pago que no es oficial, te trató mal o abusó de su cargo, puedes presentar tu queja o denuncia en el sistema oficial del Ayuntamiento: [Denuncias Hermosillo](" +
      URL_DENUNCIAS +
      "). Si hay riesgo inmediato, llama al 911.",
    referencia,
    t
      ? `También puedes [evaluar la atención de ${nombreTramite(t)}](/evaluar/clave/${t.clave}?pago=si) con la pregunta del pago no oficial ya marcada. Es anónimo: no pedimos tu nombre. H-TEOYE no tramita denuncias.`
      : "También puedes evaluar la atención en H-TEOYE (es anónima: no pedimos tu nombre) y marcar que te pidieron un pago no oficial. H-TEOYE no tramita denuncias.",
  ]
    .filter(Boolean)
    .join("\n\n");
}

export function respuestaEvaluar(t: Tramite | null) {
  return t
    ? `Puedes evaluar la atención que recibiste en **${nombreTramite(t)}** aquí: [Evaluar este trámite](/evaluar/clave/${t.clave}). Necesitas el folio del trámite y toma unos 2 minutos. Es anónimo: el folio nunca se publica.`
    : "¡Gracias por querer evaluar! Busca tu trámite en [Evaluar un trámite](/dependencias): necesitas el folio, eliges si fue presencial, en línea o por teléfono y calificas 5 aspectos. Toma unos 2 minutos y el folio nunca se publica.";
}

export const RECHAZO =
  "Sólo puedo ayudarte con los trámites del Ayuntamiento de Hermosillo: requisitos, costos, horarios, teléfonos y dónde se hacen, además de evaluar la atención o presentar una queja. ¿Qué trámite necesitas?";

export const SIN_RESULTADOS =
  "No encontré ese trámite en el Portal de Trámites del Ayuntamiento de Hermosillo. Intenta con otras palabras (por ejemplo «predial», «licencia de construcción» o «agua»), o busca la lista completa en [Evaluar un trámite](/dependencias).";
