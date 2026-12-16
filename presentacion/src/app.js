/* H-TEOYE · presentación. JavaScript mínimo: navegación, escalado, luz entre láminas, View Transitions con respaldo,
   videos que se reproducen al entrar (en secuencia si hay dos) y se pausan al salir, guion sincronizado con el video
   y precarga de la lámina siguiente. */
(() => {
  "use strict";
  const params = new URLSearchParams(location.search);
  const raiz = document.documentElement;
  const stage = document.querySelector(".stage");
  const viewport = document.querySelector(".viewport");
  const laminas = Array.from(document.querySelectorAll(".slide"));
  const vivo = document.getElementById("vivo");
  let actual = -1;

  // Movimiento reducido (se actualiza en vivo) y modo estático para capturas y PDF
  const mq = window.matchMedia("(prefers-reduced-motion: reduce)");
  const aplicarMovimiento = () => { raiz.dataset.motion = params.get("reduce") === "1" || mq.matches ? "reduce" : "ok"; };
  aplicarMovimiento();
  mq.addEventListener("change", aplicarMovimiento);
  if (params.get("estatico") === "1") raiz.dataset.estatico = "1";
  const quieto = () => raiz.dataset.motion === "reduce" || raiz.hasAttribute("data-estatico");

  // Posiciones y valores que vienen del marcado (data-x, data-v) pasan a variables CSS (la CSP no admite atributos de estilo)
  document.querySelectorAll("[data-x]").forEach((el) => el.style.setProperty("--x", el.dataset.x));
  document.querySelectorAll("[data-v]").forEach((el) => el.style.setProperty("--v", el.dataset.v));

  // Escalado 16:9 con barras
  const ajustar = () => stage.style.setProperty("--s", String(Math.min(viewport.clientWidth / 1920, viewport.clientHeight / 1080)));
  window.addEventListener("resize", ajustar);

  // ———— Videos en secuencia y guion sincronizado
  const videosDe = (s) => [...s.querySelectorAll("video")].sort((a, b) => a.dataset.orden - b.dataset.orden);
  let pausado = false;
  let reloj = 0;
  function precargar(s) {
    if (!s) return;
    for (const v of videosDe(s)) if (v.preload !== "auto") { v.preload = "auto"; v.load(); }
  }
  // En cada lienzo se ve la capa del clip en curso; un lienzo con un solo clip siempre se ve
  function mostrarCapa(s, orden) {
    s.querySelectorAll(".lienzo").forEach((l) => {
      const capas = [...l.querySelectorAll(".capa")];
      capas.forEach((c, k) => {
        const v = c.querySelector("video, img");
        const o = Number(v?.dataset.orden ?? k);
        c.classList.toggle("activa", capas.length === 1 || o === orden);
      });
    });
    s.dataset.clip = String(orden);
  }
  function tocar(s, orden) {
    const vs = videosDe(s);
    const v = vs[orden];
    if (!v) return;
    vs.forEach((x) => { if (x !== v) x.pause(); });
    mostrarCapa(s, orden);
    v.currentTime = 0;
    if (!pausado) v.play().catch(() => {});
  }
  function alTerminar(ev) {
    const v = ev.target;
    const s = v.closest(".slide");
    if (s !== laminas[actual]) return;
    const vs = videosDe(s);
    // Algunos navegadores dejan el lienzo en negro tras «ended»; volver un instante deja visible el último cuadro
    if (vs.length > 1) v.currentTime = Math.max(0, v.duration - 0.05);
    tocar(s, (vs.indexOf(v) + 1) % vs.length);
  }
  document.querySelectorAll("video").forEach((v) => v.addEventListener("ended", alTerminar));

  function sincronizar() {
    cancelAnimationFrame(reloj);
    const s = laminas[actual];
    const items = s ? [...s.querySelectorAll(".guion li")] : [];
    const vs = s ? videosDe(s) : [];
    if (!items.length || !vs.length || quieto()) return;
    const paso = () => {
      if (laminas[actual] !== s) return;
      const orden = Number(s.dataset.clip || 0);
      const v = vs[orden];
      const t = v ? v.currentTime : 0;
      let activo = 0;
      items.forEach((li, k) => { const o = Number(li.dataset.orden), x = Number(li.dataset.t); if (o < orden || (o === orden && x <= t + 0.05)) activo = k; });
      const li = items[activo];
      const sig = items[activo + 1];
      const fin = sig && Number(sig.dataset.orden) === orden ? Number(sig.dataset.t) : v?.duration || 1;
      const p = Math.max(0, Math.min(1, (t - Number(li.dataset.t)) / Math.max(0.1, fin - Number(li.dataset.t))));
      items.forEach((x, k) => x.classList.toggle("activo", k === activo));
      li.style.setProperty("--p", p.toFixed(3));
      reloj = requestAnimationFrame(paso);
    };
    reloj = requestAnimationFrame(paso);
  }
  function iniciarVideos(s) {
    const vs = videosDe(s);
    mostrarCapa(s, 0);
    if (!vs.length) return;
    if (quieto()) { vs.forEach((v) => v.pause()); return; }
    tocar(s, 0);
    sincronizar();
  }
  const detener = (s) => s && videosDe(s).forEach((v) => v.pause());

  // ———— Pasos dentro de una lámina (sólo la 12): cada pulsación muestra la tarjeta siguiente
  const pasosDe = (s) => Number(s.dataset.pasos || 1);
  function ponerPaso(s, n) {
    s.dataset.en = String(n);
    s.querySelectorAll("[data-paso]").forEach((el) => el.classList.toggle("visto", Number(el.dataset.paso) <= n));
  }

  // ———— Navegación
  function cambiar(i, atras = false) {
    const previa = laminas[actual];
    if (previa) {
      detener(previa);
      previa.classList.remove("is-active");
      if (!raiz.dataset.vt) {
        previa.classList.add("is-leaving");
        setTimeout(() => previa.classList.remove("is-leaving"), 600);
      }
    }
    actual = i;
    pausado = false;
    laminas.forEach((s, k) => { s.setAttribute("aria-hidden", String(k !== i)); s.inert = k !== i; });
    const s = laminas[i];
    s.classList.add("is-active");
    // Con movimiento reducido, o al volver desde la lámina siguiente, se ve completa
    ponerPaso(s, quieto() || atras ? pasosDe(s) - 1 : 0);
    const [x, y, z] = (s.dataset.sol || "1200,200,1").split(",");
    stage.style.setProperty("--sx", x + "px");
    stage.style.setProperty("--sy", y + "px");
    stage.style.setProperty("--ss", z);
    mostrarCapa(s, 0);
    precargar(s);
    // Los videos empiezan cuando el dispositivo terminó de llegar; mientras, se precarga la lámina siguiente
    setTimeout(() => { if (laminas[actual] === s) { iniciarVideos(s); precargar(laminas[i + 1]); } }, quieto() ? 0 : 900);
    if (location.hash !== "#/" + (i + 1)) history.replaceState(null, "", "#/" + (i + 1));
    vivo.textContent = `Lámina ${i + 1} de ${laminas.length}: ${s.getAttribute("aria-label")}`;
  }
  function ir(i, atras = false) {
    i = Math.max(0, Math.min(laminas.length - 1, i));
    if (i === actual) return;
    if (document.startViewTransition && !quieto() && actual >= 0) {
      raiz.dataset.vt = "1";
      document.startViewTransition(() => cambiar(i, atras));
    } else cambiar(i, atras);
  }
  function siguiente() {
    const s = laminas[actual];
    const en = Number(s.dataset.en || 0);
    if (en < pasosDe(s) - 1) {
      ponerPaso(s, en + 1);
      const h = s.querySelector(`[data-paso="${en + 1}"] h3`);
      if (h) vivo.textContent = h.textContent;
      return;
    }
    ir(actual + 1);
  }
  function anterior() {
    const s = laminas[actual];
    const en = Number(s.dataset.en || 0);
    if (en > 0) { ponerPaso(s, en - 1); return; }
    ir(actual - 1, true);
  }

  function pantallaCompleta() {
    if (document.fullscreenElement) document.exitFullscreen?.();
    else raiz.requestFullscreen?.().catch(() => {});
  }
  // Tecla P: pausa o reanuda el video en curso (con movimiento reducido, también lo inicia)
  function alternarVideo() {
    const s = laminas[actual];
    const vs = videosDe(s);
    if (!vs.length) return;
    const v = vs[Number(s.dataset.clip || 0)];
    if (v.paused) { pausado = false; v.play().catch(() => {}); sincronizar(); }
    else { pausado = true; v.pause(); }
  }

  document.addEventListener("keydown", (ev) => {
    if (ev.ctrlKey || ev.metaKey || ev.altKey) return;
    switch (ev.key) {
      case "ArrowRight": case "ArrowDown": case "PageDown": case "Enter": siguiente(); break;
      case " ": if (ev.shiftKey) anterior(); else siguiente(); break;
      case "ArrowLeft": case "ArrowUp": case "PageUp": case "Backspace": anterior(); break;
      case "Home": ir(0); break;
      case "End": ir(laminas.length - 1); break;
      case "f": case "F": pantallaCompleta(); break;
      case "p": case "P": alternarVideo(); break;
      default: return;
    }
    ev.preventDefault();
  });

  let ignorarClic = 0;
  stage.addEventListener("click", () => { if (Date.now() > ignorarClic && !String(window.getSelection?.() || "")) siguiente(); });
  let toque = null;
  stage.addEventListener("touchstart", (ev) => { const p = ev.changedTouches[0]; toque = { x: p.clientX, y: p.clientY }; }, { passive: true });
  stage.addEventListener("touchend", (ev) => {
    if (!toque) return;
    const p = ev.changedTouches[0];
    const dx = p.clientX - toque.x, dy = p.clientY - toque.y;
    toque = null;
    if (Math.abs(dx) > 50 && Math.abs(dx) > Math.abs(dy)) { ignorarClic = Date.now() + 500; if (dx < 0) siguiente(); else anterior(); }
  }, { passive: true });
  window.addEventListener("hashchange", () => { const m = /^#\/(\d+)$/.exec(location.hash); if (m) ir(Number(m[1]) - 1); });

  // El cursor se oculta cuando no se mueve
  let quietoCursor;
  document.addEventListener("pointermove", () => {
    raiz.classList.remove("oculta-cursor");
    clearTimeout(quietoCursor);
    quietoCursor = setTimeout(() => raiz.classList.add("oculta-cursor"), 1800);
  });

  ajustar();
  laminas.forEach((s) => mostrarCapa(s, 0));
  const m = /^#\/(\d+)$/.exec(location.hash);
  ir(m ? Number(m[1]) - 1 : 0);
  window.__lista = true;
})();
