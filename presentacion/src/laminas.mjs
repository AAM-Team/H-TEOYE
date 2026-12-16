// Marcado de las 14 láminas. Textos en contenido.json; aquí sólo estructura y SVG.
// Sin atributos style="" (la CSP sólo permite el bloque de estilos con hash).
// Movimiento: cada lámina tiene una sola entrada orquestada; las clases rN, fN (dN = retraso en décimas)
// son la tipografía que sube desde su máscara y los fundidos de apoyo.

const e = (s) => String(s).replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" })[c]);
const f = (d) => `f d${d}`;
/** Titular: cada palabra sube desde su máscara, una tras otra. */
const palabras = (texto, d = 1, paso = 0.6) =>
  String(texto).split(" ").map((p, i) => `<span class="pal"><span class="r d${Math.round(d + i * paso)}">${e(p)}</span></span>`).join(" ");
const titular = (texto, clase = "", d = 1) => `<h2 class="titular ${clase}" aria-label="${e(texto)}"><span aria-hidden="true">${palabras(texto, d)}</span></h2>`;

// ———— Marca H-TEOYE (logotipo del proyecto)
const RAYOS = "M54.5 32L60.5 32M47.91 47.91L52.15 52.15M32 54.5L32 60.5M16.09 47.91L11.85 52.15M9.5 32L3.5 32M16.09 16.09L11.85 11.85M32 9.5L32 3.5M47.91 16.09L52.15 11.85";
const solecito = (clase = "") =>
  `<svg class="${clase}" viewBox="0 0 64 64" aria-hidden="true"><circle cx="32" cy="32" r="15.5" fill="none" stroke="#ef7900" stroke-width="7"/><path d="${RAYOS}" stroke="#ef7900" stroke-width="4.5" stroke-linecap="round" fill="none"/></svg>`;
const hMarca = () =>
  `<svg class="marca-h" viewBox="0 0 87.7 102.5" aria-hidden="true"><rect width="31.3" height="102.5" fill="url(#hb)"/><path d="M-1 102.5V81.5C-1 54.5 22.5 32.7 56.5 32.7V40H40Z" fill="#a8702a" opacity=".55" clip-path="url(#hc)"/><path d="M0 102.5V81.5C0 54.5 23.5 33.5 56.5 33.5V64.5C40.5 64.5 31.3 70.5 31.3 81.5V102.5Z" fill="url(#ha)"/><rect x="56.5" width="31.2" height="102.5" fill="#21908a"/></svg>`;
const marca = (clase = "") =>
  `<span class="marca ${clase}" role="img" aria-label="H-TEOYE"><span aria-hidden="true">${hMarca()}<span class="marca-guion">-</span>TE${solecito("marca-sol")}YE</span></span>`;

// ———— Sol, el asistente (public/marca/sol-asistente.svg, con su animación pasada a esta hoja de estilos)
const RAYOS_SOL = "120.0,8.0 135.6,41.5 162.9,16.5 164.4,53.5 199.2,40.8 186.5,75.6 223.5,77.1 198.5,104.4 232.0,120.0 198.5,135.6 223.5,162.9 186.5,164.4 199.2,199.2 164.4,186.5 162.9,223.5 135.6,198.5 120.0,232.0 104.4,198.5 77.1,223.5 75.6,186.5 40.8,199.2 53.5,164.4 16.5,162.9 41.5,135.6 8.0,120.0 41.5,104.4 16.5,77.1 53.5,75.6 40.8,40.8 75.6,53.5 77.1,16.5 104.4,41.5";
export const sol = (clase = "", etiqueta = "") =>
  `<svg class="sol ${clase}" viewBox="0 0 240 240" ${etiqueta ? `role="img" aria-label="${e(etiqueta)}"` : `aria-hidden="true"`}>
<g class="sol-rayos"><polygon points="${RAYOS_SOL}" fill="#FFA41B" stroke="#FFA41B" stroke-width="6" stroke-linejoin="round"/></g>
<g class="sol-cara"><circle cx="120" cy="120" r="74" fill="#FFB31A"/><circle cx="120" cy="120" r="66" fill="#FFD43B"/>
<g class="sol-ojos" fill="none" stroke="#3A2A1A" stroke-width="5" stroke-linecap="round"><path d="M84 114 Q93 102 102 114"/><path d="M138 114 Q147 102 156 114"/></g>
<ellipse class="sol-mejilla" cx="80" cy="130" rx="11" ry="8" fill="#FF9EB5"/><ellipse class="sol-mejilla" cx="160" cy="130" rx="11" ry="8" fill="#FF9EB5"/>
<path class="sol-boca" d="M112 127 Q120 136 128 127" fill="none" stroke="#3A2A1A" stroke-width="5" stroke-linecap="round"/></g></svg>`;

export const defs = `<svg class="defs" aria-hidden="true" focusable="false"><defs>
<linearGradient id="hb" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#e45a28"/><stop offset="1" stop-color="#f29a26"/></linearGradient>
<linearGradient id="ha" x1="0" y1="0" x2="1" y2="0"><stop offset="0" stop-color="#f6ad22"/><stop offset="1" stop-color="#eb8524"/></linearGradient>
<clipPath id="hc"><rect width="31.3" height="102.5"/></clipPath>
<linearGradient id="podio-luz" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#FFD43B"/><stop offset=".5" stop-color="#ef7900"/><stop offset="1" stop-color="#b14f00"/></linearGradient>
<linearGradient id="podio-vidrio" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#f6f1e7" stop-opacity=".16"/><stop offset="1" stop-color="#f6f1e7" stop-opacity=".03"/></linearGradient>
<linearGradient id="medidor" x1="0" y1="0" x2="1" y2="0"><stop offset="0" stop-color="#e45a28"/><stop offset=".5" stop-color="#FFD43B"/><stop offset="1" stop-color="#009a9c"/></linearGradient>
</defs></svg>`;

const ico = {
  check: `<svg viewBox="0 0 48 48" aria-hidden="true"><path d="m12 25 8 8 16-18" fill="none" stroke="currentColor" stroke-width="4" stroke-linecap="round" stroke-linejoin="round"/></svg>`,
  estrella: `<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M12 2.6l2.9 6 6.5.8-4.8 4.5 1.2 6.5L12 17.3l-5.8 3.1 1.2-6.5L2.6 9.4l6.5-.8z" fill="currentColor"/></svg>`,
};

const seccion = (l, i, cuerpo, luz, clase = "") =>
  `<section class="slide ${clase}" id="l-${l.id}" data-id="${l.id}" data-sol="${luz}" data-pasos="1" data-en="0" aria-roledescription="lámina" aria-label="${e(l.titulo)}">
<span class="folio" aria-hidden="true">${String(i).padStart(2, "0")}</span>
${cuerpo}
</section>`;

// 1 ———— Tercer lugar: Sol sale detrás del bloque del podio
function logro(l, r) {
  const t = l.textos;
  const bloque = (x, alto, n, d) =>
    `<g class="pd ${f(d)}"><rect x="${x}" y="${620 - alto}" width="200" height="${alto}" rx="6" fill="url(#podio-vidrio)"/><text class="pd-n" x="${x + 100}" y="${620 - alto + 104}" text-anchor="middle">${n}</text></g>`;
  return seccion(l, 1, `
<div class="paisaje">${r.cerro("a")}</div>
<div class="l1">
  <div class="l1-texto">
    <div class="${f(1)}">${marca("l1-marca")}</div>
    <p class="l1-evento ${f(3)}">${e(t.evento)}</p>
    <h1 class="l1-lugar" aria-label="${e(l.titulo)}"><span aria-hidden="true">${palabras(l.titulo, 5, 2)}</span></h1>
    <p class="l1-pase ${f(11)}">${e(t.pase)}</p>
    <p class="l1-org ${f(14)}">${e(t.organiza)}</p>
  </div>
  <div class="podio" role="img" aria-label="Podio: Sol, el asistente de H-TEOYE, sobre el tercer lugar">
    <svg class="podio-svg" viewBox="0 0 720 640" aria-hidden="true">
      ${bloque(30, 300, 2, 4)}
      ${bloque(260, 420, 1, 3)}
      <g class="pd pd-3"><rect x="490" y="420" width="200" height="200" rx="6" fill="url(#podio-luz)"/><text class="pd-n pd-n3" x="590" y="540" text-anchor="middle">3</text></g>
    </svg>
    <div class="podio-sol"><div class="podio-sol-sube">${sol("sol-podio")}</div></div>
  </div>
</div>`, "1460,400,1.5", "es-paisaje");
}

// 2 ———— Reto y equipo
function reto(l) {
  const t = l.textos;
  const iniciales = (n) => n.split(" ").map((p) => p[0]).join("");
  return seccion(l, 2, `
<div class="marco l2">
  <p class="l2-reto ${f(1)}">${e(t.reto)}</p>
  ${titular(l.titulo, "titular-xl", 3)}
  <div class="l2-equipo">
    <p class="l2-equipo-t ${f(14)}">${e(t.equipoTitulo)}</p>
    <ul>${t.equipo.map((n, i) => `<li class="${f(15 + i * 2)}"><span class="avatar av${i % 3}" aria-hidden="true">${e(iniciales(n))}</span><span>${e(n)}</span></li>`).join("")}</ul>
  </div>
</div>`, "1700,-100,1.3");
}

// 3 ———— De una calificación a una mejora pública: tres actos encadenados
function idea(l) {
  const t = l.textos;
  const estrellas = (n, d) => `<span class="ev-estrellas">${[1, 2, 3, 4, 5].map((k) => `<span class="ev-e${k <= n ? " llena" : ""} ${k <= n ? `pop d${d + k}` : ""}">${ico.estrella}</span>`).join("")}</span>`;
  const tarjeta = (notas, clase, d) =>
    `<div class="ev ${clase}"><span class="ev-folio">Folio ········</span>${t.dimensiones.map((dim, i) => `<span class="ev-fila"><span>${e(dim)}</span>${estrellas(notas[i], d + i * 2)}</span>`).join("")}</div>`;
  const barras = [0.82, 0.64, 0.47, 0.71, 0.58];
  return seccion(l, 3, `
<div class="marco l3">
  ${titular(l.titulo, "", 1)}
  <div class="actos">
    <div class="acto acto-1">
      <div class="acto-vis">
        ${tarjeta([4, 3, 5, 2, 4], "ev-c ev-atras", 0)}
        ${tarjeta([5, 4, 4, 3, 4], "ev-b ev-medio", 0)}
        ${tarjeta([5, 4, 4, 3, 5], "ev-a", 9)}
      </div>
      <h3 class="${f(6)}">${e(t.actos[0].t)}</h3><p class="${f(7)}">${e(t.actos[0].d)}</p>
    </div>
    <div class="flujo flujo-1" aria-hidden="true"><span class="chispa c1"></span><span class="chispa c2"></span><span class="chispa c3"></span></div>
    <div class="acto acto-2">
      <div class="acto-vis tablero-mini">
        <svg class="medidor" viewBox="0 0 220 124" aria-hidden="true"><path d="M14 112a96 96 0 0 1 192 0" fill="none" stroke="rgba(246,241,231,.12)" stroke-width="18" stroke-linecap="round"/><path class="medidor-arco" d="M14 112a96 96 0 0 1 192 0" fill="none" stroke="url(#medidor)" stroke-width="18" stroke-linecap="round" pathLength="100"/><g class="aguja"><path d="M110 112 L110 30" stroke="#f6f1e7" stroke-width="5" stroke-linecap="round"/><circle cx="110" cy="112" r="10" fill="#f6f1e7"/></g></svg>
        <ul class="barras">${t.dimensiones.map((dim, i) => `<li><span>${e(dim)}</span><span class="barra"><span class="barra-v b${i}" data-v="${barras[i]}"></span></span></li>`).join("")}</ul>
      </div>
      <h3 class="${f(22)}">${e(t.actos[1].t)}</h3><p class="${f(23)}">${e(t.actos[1].d)}</p>
    </div>
    <div class="flujo flujo-2" aria-hidden="true"><span class="chispa c4"></span><span class="chispa c5"></span><span class="chispa c6"></span></div>
    <div class="acto acto-3">
      <div class="acto-vis">
        <div class="accion">
          <span class="accion-t">Acción de mejora</span>
          <strong>${e(t.accion)}</strong>
          <span class="estados">${t.estados.map((s, i) => `<span class="estado e${i}">${i === 2 ? ico.check : ""}${e(s)}</span>`).join("")}</span>
        </div>
        <span class="sello" aria-hidden="true">${ico.check}</span>
      </div>
      <h3 class="${f(40)}">${e(t.actos[2].t)}</h3><p class="${f(41)}">${e(t.actos[2].d)}</p>
    </div>
  </div>
</div>`, "960,1150,1.6");
}

// ———— Videos con guion sincronizado
// Cada clip va en su capa; si una lámina tiene dos, se reproducen en secuencia. El guion marca, en el tiempo de
// cada clip, qué se está viendo: la línea activa se ilumina y su barra avanza con el video.
function medio(nombre, r, orden) {
  const desc = r.descripciones[nombre];
  return r.ligera
    ? `<img src="${r.poster(nombre)}" alt="${e(desc)}">`
    : `<video muted playsinline preload="none" poster="${r.poster(nombre)}" aria-label="${e(desc)}" data-clip="${nombre}" data-orden="${orden}"><source src="media/${nombre}.webm" type="video/webm"><source src="media/${nombre}.mp4" type="video/mp4"></video>`;
}
const navegador = (clips, r, clase = "") =>
  `<figure class="dispositivo navegador ${clase}"><span class="barra-nav" aria-hidden="true"><i></i><i></i><i></i></span><div class="lienzo">${clips.map(([n, k]) => `<div class="capa" data-clip-capa="${n}">${medio(n, r, k)}</div>`).join("")}</div></figure>`;
const telefono = (nombre, k, r) =>
  `<figure class="dispositivo movil"><span class="isla" aria-hidden="true"></span><div class="lienzo"><div class="capa" data-clip-capa="${nombre}">${medio(nombre, r, k)}</div></div></figure>`;

function tiempoDe(g, r) {
  const m = r.manifiesto[g.clip];
  if (!m) throw new Error(`Falta el clip ${g.clip}`);
  if (g.marca === undefined) return g.t ?? 0;
  const x = m.marcas?.[g.marca];
  if (x === undefined) throw new Error(`El clip ${g.clip} no tiene la marca «${g.marca}»`);
  return Math.max(0, +(x + (g.delta || 0) - 0.3).toFixed(2));
}
function guion(l, r) {
  const clips = l.textos.clips;
  const items = l.textos.guion.map((g) => ({ ...g, orden: clips.indexOf(g.clip), seg: tiempoDe(g, r) }));
  return `<ol class="guion">${items.map((g, i) => `<li class="${f(8 + i * 2)}" data-orden="${g.orden}" data-t="${g.seg}"><span class="guion-n" aria-hidden="true">${i + 1}</span><span class="guion-t">${e(g.texto)}</span><span class="guion-barra" aria-hidden="true"><span></span></span></li>`).join("")}</ol>`;
}

function escena(l, n, luz, r, { dispositivo, conSol = false, clase = "" }) {
  return seccion(l, n, `
<div class="escena ${clase}">
  <div class="escena-texto">
    ${titular(l.titulo, "titular-escena", 1)}
    ${guion(l, r)}
  </div>
  <div class="escena-video">
    <div class="resplandor" aria-hidden="true"></div>
    ${dispositivo}
    ${conSol ? `<div class="sol-guia ${f(14)}">${sol("sol-guia-svg")}</div>` : ""}
  </div>
</div>`, luz, "es-video");
}

function ciudadania(l, r) {
  const [cartel, movil] = l.textos.clips;
  return escena(l, 4, "1500,900,1.2", r, { clase: "escena-dueto", dispositivo: `<div class="dueto">${navegador([[cartel, 0]], r, "nav-dueto")}${telefono(movil, 1, r)}</div>` });
}
const video = (n, luz, conSol = false) => (l, r) =>
  escena(l, n, luz, r, { conSol, dispositivo: navegador(l.textos.clips.map((c, k) => [c, k]), r) });

// 12 ———— Una noche con Kiro: línea de tiempo real del repositorio
function kiro(l) {
  const t = l.textos;
  const min = (h) => { const [a, b] = h.split(":").map(Number); return ((a < 12 ? a + 24 : a) * 60 + b); };
  const t0 = min(t.inicio), t1 = min(t.fin);
  const pos = (h) => ((min(h) - t0) / (t1 - t0));
  return seccion(l, 12, `
<div class="marco l12">
  ${titular(l.titulo, "", 1)}
  <div class="noche-cifras">
    <p class="${f(5)}"><span class="cifra">${e(t.duracion)}</span><span>de ${e(t.inicio)} a ${e(t.fin)}</span></p>
    <p class="${f(7)}"><span class="cifra">${e(t.commits)}</span><span>${e(t.commitsTexto)}</span></p>
  </div>
  <div class="linea-noche" role="list" aria-label="Hitos de la noche">
    <span class="riel" aria-hidden="true"><span class="riel-luz"></span></span>
    <span class="cometa" aria-hidden="true"></span>
    ${t.hitos.map((x, i) => `<div role="listitem" class="hito h${i}${i % 2 ? " abajo" : ""}" data-x="${pos(x.h).toFixed(4)}"><span class="hito-punto" aria-hidden="true"></span><span class="hito-h">${e(x.h)}</span><span class="hito-t">${e(x.t)}</span></div>`).join("")}
  </div>
  <p class="l12-como ${f(60)}">${e(t.como)}</p>
</div>`, "300,-150,1.3");
}

// 13 ———— En producción con AWS Amplify
function amplify(l) {
  const t = l.textos;
  const nodo = (x, y, w, titulo, detalle, clase, d) =>
    `<g class="nodo ${clase} ${f(d)}"><rect x="${x}" y="${y}" width="${w}" height="150" rx="18"/><text class="nodo-t" x="${x + w / 2}" y="${y + 70}" text-anchor="middle">${e(titulo)}</text><text class="nodo-d" x="${x + w / 2}" y="${y + 112}" text-anchor="middle">${e(detalle)}</text></g>`;
  return seccion(l, 13, `
<div class="marco l13">
  ${titular(l.titulo, "", 1)}
  <svg class="arq" viewBox="0 0 1680 420" role="img" aria-label="La ciudadanía llega a CloudFront, que pasa a Next.js en el cómputo de Amplify; Next.js consulta PostgreSQL administrado y llama a Gemini como servicio externo. Región us-east-2.">
    <defs><marker id="flecha" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse"><path d="M0 1 9 5 0 9" fill="none" stroke="#4cc4bd" stroke-width="1.6"/></marker></defs>
    <g class="${f(3)}"><rect class="grupo" x="300" y="6" width="1060" height="408" rx="28"/><text class="grupo-t" x="336" y="392">AWS Amplify Gen 3</text><text class="grupo-r" x="336" y="346">${e(t.region)}</text></g>
    <g class="lineas ${f(9)}"><path d="M262 120H330" marker-end="url(#flecha)"/><path d="M700 120H800" marker-end="url(#flecha)"/><path d="M1010 197V232" marker-end="url(#flecha)"/><path class="externa" d="M1222 120H1418" marker-end="url(#flecha)"/></g>
    <g aria-hidden="true">${[0, 1, 2].map((k) => `<circle class="pk pk-a pk${k}" cx="130" cy="120" r="9"/><circle class="pk pk-b pk${k}" cx="1010" cy="120" r="9"/><circle class="pk pk-c pk${k}" cx="1010" cy="120" r="9"/>`).join("")}</g>
    ${nodo(0, 45, 260, t.persona, "Navegador o celular", "n-persona", 2)}
    ${nodo(334, 45, 366, t.cdn, t.cdnDetalle, "n-amp", 4)}
    ${nodo(800, 45, 420, t.computo, t.computoDetalle, "n-amp", 6)}
    ${nodo(800, 236, 420, t.db, t.dbDetalle, "n-amp", 8)}
    ${nodo(1420, 45, 260, t.ia, t.iaDetalle, "n-ext", 10)}
  </svg>
  <div class="aws-datos">${t.datos.map((x, i) => `<div class="${f(16 + i * 3)}"><p class="cifra">${e(x.cifra)}</p><p>${e(x.t)}</p></div>`).join("")}</div>
</div>`, "1750,1000,1.2");
}

// 14 ———— Cierre
function cierre(l, r, equipo) {
  const t = l.textos;
  const dominio = r.url.replace(/^https?:\/\//, "").replace(/\/$/, "");
  return seccion(l, 14, `
<div class="paisaje">${r.cerro("b")}</div>
<div class="l14">
  <div class="l14-texto">
    <div class="${f(1)}">${marca("l14-marca")}</div>
    ${titular(l.titulo, "titular-xxl", 3)}
    <p class="l14-url ${f(9)}">${e(dominio)}</p>
    <p class="l14-sigue ${f(12)}">${e(t.sigue)}</p>
    <p class="l14-gracias ${f(16)}">${e(t.gracias)}</p>
  </div>
  <div class="l14-qr ${f(5)}">
    <div class="qr-marco">${r.qrSitio}</div>
    <div class="qr-sol">${sol("sol-qr")}</div>
    <p class="l14-equipo">${equipo.map(e).join("<br>")}</p>
    <p class="l14-demo">${e(t.demo)}</p>
  </div>
</div>`, "1500,420,1.6", "es-paisaje");
}

export function renderLaminas(contenido, r) {
  const L = Object.fromEntries(contenido.laminas.map((l) => [l.id, l]));
  return [
    logro(L.logro, r), reto(L.reto), idea(L.idea), ciudadania(L.ciudadania, r),
    video(5, "1700,-120,1.1", true)(L.sol, r), video(6, "1750,200,1.2", true)(L["sol-ia"], r), video(7, "-100,900,1.1", true)(L["sol-foto"], r),
    video(8, "-200,200,1.1", true)(L.cobro, r), video(9, "-300,200,1.1")(L.datos, r), video(10, "1500,1100,1.1")(L.coordinacion, r),
    video(11, "1600,-100,1.1")(L.mejora, r), kiro(L.kiro), amplify(L.amplify), cierre(L.cierre, r, L.reto.textos.equipo),
  ].join("\n");
}
