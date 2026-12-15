// Marcado de las 14 láminas. Textos en contenido.json; aquí sólo estructura y SVG.
// Sin atributos style="" (la CSP sólo permite el bloque de estilos con hash).
// Lenguaje de movimiento: r = línea que sube desde una máscara, f = fundido con leve ascenso,
// h = línea fina que se traza. dN = retraso de N décimas de segundo.

const e = (s) => String(s).replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" })[c]);
const plano = (s) => String(s).replace(/\|/g, " ");
const f = (d) => `f d${d}`;
const h = (d) => `h d${d}`;
/** Texto partido en líneas ("|"); cada línea sube desde su máscara. */
const lineas = (texto, d = 0, paso = 1) =>
  String(texto).split("|").map((l, i) => `<span class="ln"><span class="r d${d + i * paso}">${e(l)}</span></span>`).join("");
const titulo = (l, d = 1, clase = "") => `<h2 class="titulo ${clase}" aria-label="${e(plano(l.titulo))}"><span aria-hidden="true">${lineas(l.titulo, d)}</span></h2>`;

const RAYOS = "M54.5 32L60.5 32M47.91 47.91L52.15 52.15M32 54.5L32 60.5M16.09 47.91L11.85 52.15M9.5 32L3.5 32M16.09 16.09L11.85 11.85M32 9.5L32 3.5M47.91 16.09L52.15 11.85";
const solecito = (clase = "") =>
  `<svg class="${clase}" viewBox="0 0 64 64" aria-hidden="true"><circle cx="32" cy="32" r="15.5" fill="none" stroke="#ef7900" stroke-width="7"/><path d="${RAYOS}" stroke="#ef7900" stroke-width="4.5" stroke-linecap="round" fill="none"/></svg>`;
const hMarca = () =>
  `<svg class="marca-h" viewBox="0 0 87.7 102.5" aria-hidden="true"><rect width="31.3" height="102.5" fill="url(#hb)"/><path d="M-1 102.5V81.5C-1 54.5 22.5 32.7 56.5 32.7V40H40Z" fill="#a8702a" opacity=".55" clip-path="url(#hc)"/><path d="M0 102.5V81.5C0 54.5 23.5 33.5 56.5 33.5V64.5C40.5 64.5 31.3 70.5 31.3 81.5V102.5Z" fill="url(#ha)"/><rect x="56.5" width="31.2" height="102.5" fill="#21908a"/></svg>`;
const marca = (clase = "") =>
  `<span class="marca ${clase}" role="img" aria-label="H-TEOYE"><span aria-hidden="true">${hMarca()}<span class="marca-guion">-</span>TE${solecito("marca-sol")}YE</span></span>`;

export const defs = `<svg class="defs" aria-hidden="true" focusable="false"><defs>
<linearGradient id="hb" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#e45a28"/><stop offset="1" stop-color="#f29a26"/></linearGradient>
<linearGradient id="ha" x1="0" y1="0" x2="1" y2="0"><stop offset="0" stop-color="#f6ad22"/><stop offset="1" stop-color="#eb8524"/></linearGradient>
<clipPath id="hc"><rect width="31.3" height="102.5"/></clipPath>
<linearGradient id="oro" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#ffd29a"/><stop offset=".45" stop-color="#f3a447"/><stop offset="1" stop-color="#9a4f12"/></linearGradient>
<radialGradient id="disco" cx=".5" cy=".42" r=".6"><stop offset="0" stop-color="#fff1d6"/><stop offset=".55" stop-color="#f6b55e"/><stop offset="1" stop-color="#d9772a"/></radialGradient>
<radialGradient id="aura"><stop offset="0" stop-color="#f3a447" stop-opacity=".5"/><stop offset=".5" stop-color="#f3a447" stop-opacity=".12"/><stop offset="1" stop-color="#f3a447" stop-opacity="0"/></radialGradient>
</defs></svg>`;


const seccion = (l, i, cuerpo, sol, pasos = 1) =>
  `<section class="slide" id="l-${l.id}" data-id="${l.id}" data-sol="${sol}" data-pasos="${pasos}" data-en="0" aria-roledescription="lámina" aria-label="${e(plano(l.titulo))}">
<span class="folio" aria-hidden="true">${String(i).padStart(2, "0")}</span>
${cuerpo}
</section>`;

// 1 ———— Logro
function logro(l) {
  const t = l.textos;
  const bloque = (x, alto, n, d) =>
    `<g class="${f(d)}"><rect class="pd" x="${x}" y="${640 - alto}" width="190" height="${alto}"/><text class="pd-n" x="${x + 95}" y="${640 - alto + 96}" text-anchor="middle">${n}</text></g>`;
  return seccion(l, 1, `
<div class="l1">
  <div class="l1-texto">
    <div class="${f(1)}">${marca("l1-marca")}</div>
    <h1 class="l1-lugar" aria-label="Tercer lugar"><span aria-hidden="true"><span class="ln"><span class="r d4"><span class="l1-num">${e(t.lugar)}</span><br><span class="l1-suf">${e(t.lugarSufijo)}</span></span></span></span></h1>
    <p class="l1-evento" aria-label="${e(plano(t.evento))}"><span aria-hidden="true">${lineas(t.evento, 8)}</span></p>
    <div class="l1-pase"><span class="regla ${h(14)}"></span><p class="${f(16)}">${e(t.pase)}</p></div>
    <p class="l1-org ${f(20)}">${e(t.organiza)}</p>
  </div>
  <svg class="podio" viewBox="0 0 700 720" role="img" aria-label="Podio con el tercer lugar iluminado">
    <circle class="${f(2)} aura" cx="565" cy="390" r="320" fill="url(#aura)"/>
    <clipPath id="sobre-horizonte"><rect x="0" y="0" width="700" height="430"/></clipPath>
    <g clip-path="url(#sobre-horizonte)"><g class="sol-sube"><circle cx="565" cy="400" r="96" fill="url(#disco)"/></g></g>
    ${bloque(40, 290, 2, 6)}
    ${bloque(255, 400, 1, 5)}
    <g><rect class="pd" x="470" y="430" width="190" height="210"/><rect class="pd-luz" x="470" y="430" width="190" height="210" fill="url(#oro)"/><text class="pd-n pd-n3 ${f(16)}" x="565" y="526" text-anchor="middle">3</text></g>
    <rect class="suelo ${h(3)}" x="0" y="640" width="700" height="2"/>
  </svg>
</div>`, "1180,140,1.15");
}

// 2 ———— Reto y equipo
function reto(l) {
  const t = l.textos;
  return seccion(l, 2, `
<div class="marco l2">
  <p class="antetitulo ${f(1)}">${e(t.reto)}</p>
  ${titulo(l, 3, "titulo-xl")}
  <div class="equipo-bloque">
    <span class="regla ${h(10)}"></span>
    <p class="equipo-titulo ${f(11)}">${e(t.equipoTitulo)}</p>
    <ul class="equipo">${t.equipo.map((n, i) => `<li class="${f(12 + i)}">${e(n)}</li>`).join("")}</ul>
  </div>
</div>`, "-200,820,0.9");
}

// 3 ———— La idea
function idea(l) {
  const p = l.textos.pasos;
  return seccion(l, 3, `
<div class="marco">
  ${titulo(l)}
  <div class="flujo">
    <div class="riel"><span class="riel-linea ${h(5)}"></span><span class="pulso" aria-hidden="true"></span><span class="pulso pulso-2" aria-hidden="true"></span></div>
    <ol class="estaciones">${p.map((x, i) => `<li><span class="nodo-punto ${f(7 + i * 4)}" aria-hidden="true"></span><span class="num ${f(7 + i * 4)}">0${i + 1}</span><h3 class="${f(8 + i * 4)}">${e(x.t)}</h3><p class="${f(9 + i * 4)}">${e(x.d)}</p></li>`).join("")}</ol>
  </div>
</div>`, "1500,980,1");
}

// 8 ———— Kiro
function kiro(l) {
  const t = l.textos;
  return seccion(l, 11, `
<div class="marco">
  ${titulo(l)}
  <div class="l8">
    <div class="usos">${t.usos.map((u, i) => `<div class="uso"><span class="regla ${h(4 + i * 3)}"></span><h3 class="${f(5 + i * 3)}">${e(u.t)}</h3><p class="${f(6 + i * 3)}">${e(u.d)}</p></div>`).join("")}</div>
    <div class="ejemplo">
      <h3 class="${f(11)}">${e(t.ejemplo)}</h3>
      <ol>${t.pasos.map((p, i) => `<li class="${f(13 + i * 4)}"><span class="paso-num" aria-hidden="true">${i + 1}</span><span>${e(p)}</span></li>`).join("")}</ol>
    </div>
  </div>
</div>`, "200,-200,1.1");
}

// 9 ———— Arquitectura
function arquitectura(l) {
  const t = l.textos;
  const nodo = (x, y, w, titulo, detalle, clase, d) =>
    `<g class="nodo ${clase} ${f(d)}"><rect x="${x}" y="${y}" width="${w}" height="180" rx="14"/><text class="nodo-t" x="${x + w / 2}" y="${y + 84}" text-anchor="middle">${e(titulo)}</text><text class="nodo-d" x="${x + w / 2}" y="${y + 130}" text-anchor="middle">${e(detalle)}</text></g>`;
  return seccion(l, 12, `
<div class="marco">
  ${titulo(l)}
  <svg class="arq" viewBox="0 0 1700 640" role="img" aria-label="La persona llega a CloudFront, que pasa a Next.js en el cómputo de Amplify; Next.js consulta el PostgreSQL administrado y llama a Gemini como servicio externo.">
    <defs><marker id="flecha" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="8" markerHeight="8" orient="auto-start-reverse"><path d="M0 1 9 5 0 9" fill="none" stroke="#8a93a3" stroke-width="1.5"/></marker></defs>
    <g class="${f(3)}"><rect class="grupo" x="380" y="10" width="960" height="620" rx="24"/><text class="grupo-t" x="420" y="590">${e(t.amplify)}</text><text class="grupo-r" x="1300" y="590" text-anchor="end">${e(t.region)}</text></g>
    <g class="lineas ${f(11)}"><path d="M342 165H414" marker-end="url(#flecha)"/><path d="M802 165H924" marker-end="url(#flecha)"/><path d="M1120 257V362" marker-end="url(#flecha)"/><path class="externa" d="M1312 165H1394" marker-end="url(#flecha)"/></g>
    <g class="pks" aria-hidden="true">
      ${[0, 1, 2].map((k) => `<circle class="pk pk-a pk${k}" cx="170" cy="165" r="9"/>`).join("")}
      ${[0, 1, 2].map((k) => `<circle class="pk pk-b pk${k}" cx="1120" cy="165" r="9"/>`).join("")}
      ${[0, 1, 2].map((k) => `<circle class="pk pk-c pk${k}" cx="1120" cy="165" r="9"/>`).join("")}
    </g>
    ${nodo(0, 75, 340, t.persona, t.personaDetalle, "n-persona", 2)}
    ${nodo(420, 75, 380, t.cdn, t.cdnDetalle, "n-amp", 5)}
    ${nodo(930, 75, 380, t.computo, t.computoDetalle, "n-amp", 7)}
    ${nodo(930, 365, 380, t.db, t.dbDetalle, "n-amp", 9)}
    ${nodo(1400, 75, 300, t.gemini, t.geminiDetalle, "n-ext", 10)}
  </svg>
  <div class="arq-notas">${[t.nota1, t.nota2].filter(Boolean).map((n, i) => `<p class="${f(15 + i * 2)}">${e(n)}</p>`).join("")}</div>
</div>`, "1300,1150,1.1");
}


// ———— Videos: grabaciones reales del sitio (posproducidas con scripts/postproducir.mjs)
// Cada capa tiene data-paso: aparece en ese paso. «solo» = se oculta al llegar el paso siguiente; si no, se acumula.
function capa(nombre, paso, r, { solo = true } = {}) {
  const m = r.manifiesto[nombre];
  if (!m) throw new Error(`Falta el clip ${nombre} en media/manifiesto.json`);
  const desc = r.descripciones[nombre];
  const medio = r.ligera
    ? `<img src="${r.poster(nombre)}" alt="${e(desc)}">`
    : `<video muted playsinline loop preload="none" poster="${r.poster(nombre)}" aria-label="${e(desc)}" data-clip="${nombre}"><source src="media/${nombre}.webm" type="video/webm"><source src="media/${nombre}.mp4" type="video/mp4"></video>`;
  return `<div class="capa${solo ? " solo" : ""}" data-paso="${paso}">${medio}</div>`;
}
const rotuloClip = (nombre, paso, r, solo = false) => {
  const m = r.manifiesto[nombre];
  const vel = m.velocidad > 1.05 ? ` · acelerada ×${String(m.velocidad).replace(".", ",")}` : "";
  return `<p class="rotulo-clip${solo ? " solo" : ""}"${paso ? ` data-paso="${paso}"` : solo ? ` data-paso="0"` : ""}>${r.ligera ? "Fotograma de la grabación" : "Grabación real"} · ${e(m.entorno)}${vel}</p>`;
};
const navegador = (clips, r, d = 3) =>
  `<figure class="navegador ${f(d)}"><span class="barra" aria-hidden="true"><i></i><i></i><i></i></span><div class="lienzo">${clips.map((n, k) => capa(n, k, r, { solo: k < clips.length - 1 })).join("")}</div></figure>`;
const telefono = (nombre, paso, r) =>
  `<figure class="movil" data-paso="${paso}"><div class="lienzo">${capa(nombre, 0, r, { solo: false })}</div></figure>`;
const puntos = (lista, d = 5) =>
  `<ul class="puntos">${lista.map((p, k) => `<li data-paso="${k}"${k === 0 ? ` class="${f(d)}"` : ""}><span class="regla"></span><span>${e(p)}</span></li>`).join("")}</ul>`;
const tituloVideo = (l) => `<h2 class="titulo titulo-video" aria-label="${e(l.titulo)}"><span aria-hidden="true">${lineas(l.titulo, 1)}</span></h2>`;

function escena(l, n, sol, r, { lado, cuerpo, rotulos }) {
  const pasos = Math.max(l.textos.clips.length, (l.textos.puntos || []).length || 1);
  return seccion(l, n, `
<div class="marco">
  ${tituloVideo(l)}
  <div class="escena">
    <div class="escena-lado">${lado}</div>
    <div class="escena-video">${cuerpo}<div class="rotulos">${rotulos}</div></div>
  </div>
</div>`, sol, pasos);
}

// 4 ———— Ciudadanía: cartel QR (escritorio) y encuesta (teléfono)
function ciudadania(l, r) {
  const [cartel, movil] = l.textos.clips;
  return escena(l, 4, "1600,900,1.1", r, {
    lado: puntos(l.textos.puntos),
    cuerpo: `<div class="dueto">${navegador([cartel], r)}${telefono(movil, 1, r)}</div>`,
    rotulos: rotuloClip(cartel, 0, r, true) + rotuloClip(movil, 1, r),
  });
}
// 5–10 ———— Un navegador con uno o dos clips en secuencia
function video(n, sol) {
  return (l, r) => escena(l, n, sol, r, {
    lado: puntos(l.textos.puntos),
    cuerpo: navegador(l.textos.clips, r),
    rotulos: l.textos.clips.map((c, k, a) => rotuloClip(c, k, r, k < a.length - 1)).join(""),
  });
}
function coordinacion(l, r) {
  const roles = `<ul class="roles">${l.textos.roles.map((x, i) => `<li class="${f(5 + i * 2)}"><strong>${e(x.nombre)}</strong><span>${e(x.detalle)}</span></li>`).join("")}</ul>`;
  return escena(l, 9, "1500,1100,1", r, { lado: roles, cuerpo: navegador(l.textos.clips, r), rotulos: rotuloClip(l.textos.clips[0], 0, r) });
}

// 13 ———— Lo que aprendimos con Amplify
function amplify(l) {
  const [a, b, c] = l.textos.items;
  return seccion(l, 13, `
<div class="marco">
  ${titulo(l)}
  <div class="aprendido">
    <div class="ap ap-grande ${f(3)}">
      <h3>${e(a.t)}</h3>
      <p class="comando">${e(a.codigo)}</p>
      <p class="ap-cifra">${e(a.cifra)}</p>
      <p>${e(a.d)}</p>
    </div>
    ${[b, c].map((x, i) => `<div class="ap ${f(6 + i * 3)}"><span class="regla"></span><h3>${e(x.t)}</h3><p>${e(x.d)}</p></div>`).join("")}
  </div>
</div>`, "1750,1000,1");
}

// 14 ———— Cierre
function cierre(l, qr, url, equipo) {
  const t = l.textos;
  const dominio = url.replace(/^https?:\/\//, "").replace(/\/$/, "");
  return seccion(l, 14, `
<div class="l12">
  <div class="l12-texto">
    <div class="${f(1)}">${marca("l12-marca")}</div>
    <h2 class="l12-titulo" aria-label="${e(l.titulo)}"><span aria-hidden="true">${lineas(l.titulo, 3)}</span></h2>
    <p class="l12-url ${f(7)}">${e(dominio)}</p>
    <p class="tenue ${f(9)}">${e(t.demo)}</p>
    <div class="l12-sigue"><span class="regla ${h(11)}"></span><p class="antetitulo ${f(12)}">${e(t.sigue)}</p>
      <ul>${[t.sigue1, t.sigue2].filter(Boolean).map((x, i) => `<li class="${f(13 + i * 2)}">${e(x)}</li>`).join("")}</ul></div>
    <p class="l12-gracias" aria-label="${e(t.gracias)}"><span aria-hidden="true">${lineas(t.gracias, 20)}</span></p>
  </div>
  <div class="l12-qr ${f(4)}">
    <div class="qr-grande">${qr}<span class="escaner"></span></div>
    <p class="l12-equipo">${equipo.map(e).join(" · ")}</p>
  </div>
</div>`, "1500,560,1.5");
}

export function renderLaminas(contenido, r) {
  const L = Object.fromEntries(contenido.laminas.map((l) => [l.id, l]));
  return [
    logro(L.logro), reto(L.reto), idea(L.idea), ciudadania(L.ciudadania, r),
    video(5, "1700,-120,1")(L.sol, r), video(6, "1750,200,1.1")(L["sol-foto"], r), video(7, "-200,900,1")(L.cobro, r),
    video(8, "-300,200,1")(L.datos, r), coordinacion(L.coordinacion, r), video(10, "1500,1100,1")(L.mejora, r),
    kiro(L.kiro), arquitectura(L.arquitectura), amplify(L.amplify), cierre(L.cierre, r.qrSitio, r.url, L.reto.textos.equipo),
  ].join("\n");
}
