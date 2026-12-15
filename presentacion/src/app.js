/* H-TEOYE · presentación. JavaScript mínimo: navegación por láminas y pasos, videos (se reproducen al entrar y se pausan al salir),
   precarga de la lámina siguiente, View Transitions con respaldo, escalado y luz entre láminas. */
(() => {
  "use strict";
  const params = new URLSearchParams(location.search);
  const raiz = document.documentElement;
  const stage = document.querySelector(".stage");
  const viewport = document.querySelector(".viewport");
  const laminas = Array.from(document.querySelectorAll(".slide"));
  const vivo = document.getElementById("vivo");
  let actual = -1;

  // Movimiento reducido (se actualiza en vivo) y modo estático para capturas
  const mq = window.matchMedia("(prefers-reduced-motion: reduce)");
  const aplicarMovimiento = () => { raiz.dataset.motion = params.get("reduce") === "1" || mq.matches ? "reduce" : "ok"; };
  aplicarMovimiento();
  mq.addEventListener("change", aplicarMovimiento);
  if (params.get("estatico") === "1") raiz.dataset.estatico = "1";
  const quieto = () => raiz.dataset.motion === "reduce" || raiz.hasAttribute("data-estatico");

  // Texto que se escribe carácter por carácter (sólo opacity en <span>)
  document.querySelectorAll("[data-escribir]").forEach((el) => {
    const texto = el.textContent;
    el.setAttribute("aria-label", texto);
    el.textContent = "";
    for (const c of texto) {
      const s = document.createElement("span");
      s.className = "ch";
      s.setAttribute("aria-hidden", "true");
      s.textContent = c;
      el.append(s);
    }
  });

  // Escritura con un reloj propio: cada carácter se enciende a su hora (sólo cambia opacity)
  function escribir(slide) {
    const bloques = [...slide.querySelectorAll("[data-escribir]")];
    if (!bloques.length) return;
    bloques.forEach((b) => b.classList.toggle("escribiendo", !quieto()));
    if (quieto()) return;
    const t0 = performance.now();
    const paso = (t) => {
      if (laminas[actual] !== slide) { bloques.forEach((b) => b.classList.remove("escribiendo")); return; }
      let pendientes = false;
      for (const b of bloques) {
        const inicio = Number(b.dataset.escribir) * 100, ritmo = Number(b.dataset.paso || 30);
        const n = Math.floor((t - t0 - inicio) / ritmo) + 1;
        const chars = b.children;
        for (let k = 0; k < chars.length; k++) chars[k].classList.toggle("on", k < n);
        if (n < chars.length) pendientes = true;
      }
      if (pendientes) requestAnimationFrame(paso);
    };
    requestAnimationFrame(paso);
  }

  // Escalado 16:9 con barras
  const ajustar = () => stage.style.setProperty("--s", String(Math.min(viewport.clientWidth / 1920, viewport.clientHeight / 1080)));
  window.addEventListener("resize", ajustar);

  function contar(slide) {
    slide.querySelectorAll("[data-contar]").forEach((el) => {
      const fin = Number(el.dataset.contar);
      if (quieto()) { el.textContent = String(fin); return; }
      const t0 = performance.now() + Number(el.dataset.retraso || 0);
      el.textContent = "0";
      const paso = (t) => {
        if (laminas[actual] !== slide) { el.textContent = String(fin); return; }
        const p = Math.min(1, Math.max(0, (t - t0) / 1600));
        el.textContent = String(Math.round(fin * (1 - Math.pow(1 - p, 4))));
        if (p < 1) requestAnimationFrame(paso);
      };
      requestAnimationFrame(paso);
    });
  }

  // ———— Videos
  const videosDe = (slide) => [...slide.querySelectorAll("video")];
  // Paso en que aparece un video: el mayor data-paso entre sus contenedores (la capa y, en el dueto, el teléfono)
  const pasoDe = (v) => { let k = 0; for (let n = v.parentElement; n && !n.classList.contains("slide"); n = n.parentElement) k = Math.max(k, Number(n.dataset.paso || 0)); return k; };
  let pausado = false; // tecla P: detiene o reanuda los videos de la lámina actual
  function precargar(slide) {
    if (!slide) return;
    for (const v of videosDe(slide)) if (v.preload !== "auto") { v.preload = "auto"; v.load(); }
  }
  // En cada lienzo suena la capa más reciente (paso ≤ actual); si alguna llegó en este paso, sólo esa.
  function aReproducir(slide) {
    const en = Number(slide.dataset.en);
    const elegidos = [...slide.querySelectorAll(".lienzo")].map((l) =>
      [...l.querySelectorAll("video")].filter((v) => pasoDe(v) <= en).sort((a, b) => pasoDe(b) - pasoDe(a))[0]).filter(Boolean);
    const nuevos = elegidos.filter((v) => pasoDe(v) === en);
    return nuevos.length ? nuevos : elegidos;
  }
  function reproducir(slide) {
    const tocan = aReproducir(slide);
    for (const v of videosDe(slide)) {
      if (tocan.includes(v) && !pausado && !quieto()) {
        if (!v.dataset.sono) { v.currentTime = 0; v.dataset.sono = "1"; }
        v.play().catch(() => {});
      } else { v.pause(); delete v.dataset.sono; }
    }
  }
  const detener = (slide) => slide && videosDe(slide).forEach((v) => { v.pause(); delete v.dataset.sono; });

  function paso(slide, k) {
    pausado = false;
    slide.dataset.en = String(k);
    reproducir(slide);
  }

  function cambiar(i, alFinal) {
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
    s.dataset.en = String(alFinal || raiz.hasAttribute("data-estatico") ? Number(s.dataset.pasos) - 1 : 0);
    s.classList.add("is-active");
    const [x, y, z] = (s.dataset.sol || "1200,200,1").split(",");
    stage.style.setProperty("--sx", x + "px");
    stage.style.setProperty("--sy", y + "px");
    stage.style.setProperty("--ss", z);
    contar(s);
    escribir(s);
    precargar(s);
    // Los videos empiezan cuando terminó la entrada; mientras, se precarga la lámina siguiente
    setTimeout(() => { if (laminas[actual] === s) { reproducir(s); precargar(laminas[i + 1]); } }, quieto() ? 0 : 650);
    if (location.hash !== "#/" + (i + 1)) history.replaceState(null, "", "#/" + (i + 1));
    vivo.textContent = `Lámina ${i + 1} de ${laminas.length}: ${s.getAttribute("aria-label")}`;
  }

  function ir(i, alFinal = false) {
    i = Math.max(0, Math.min(laminas.length - 1, i));
    if (i === actual) return;
    if (document.startViewTransition && !quieto() && actual >= 0) {
      raiz.dataset.vt = "1";
      document.startViewTransition(() => cambiar(i, alFinal));
    } else cambiar(i, alFinal);
  }
  const siguiente = () => {
    const s = laminas[actual];
    const en = Number(s.dataset.en), total = Number(s.dataset.pasos);
    if (en < total - 1) paso(s, en + 1);
    else ir(actual + 1);
  };
  const anterior = () => {
    const s = laminas[actual];
    const en = Number(s.dataset.en);
    if (en > 0) paso(s, en - 1);
    else ir(actual - 1, true);
  };

  function pantallaCompleta() {
    if (document.fullscreenElement) document.exitFullscreen?.();
    else raiz.requestFullscreen?.().catch(() => {});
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
      case "p": case "P": {
        // Pausa o reanuda sin reiniciar; también permite reproducir con movimiento reducido
        const s = laminas[actual];
        pausado = aReproducir(s).some((v) => !v.paused);
        aReproducir(s).forEach((v) => { if (pausado) v.pause(); else v.play().catch(() => {}); });
        break;
      }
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

  // Capturas y PDF: cada lámina en su último paso
  if (raiz.hasAttribute("data-estatico")) laminas.forEach((s) => { s.dataset.en = String(Number(s.dataset.pasos) - 1); });
  ajustar();
  const m = /^#\/(\d+)$/.exec(location.hash);
  ir(m ? Number(m[1]) - 1 : 0);
  window.__lista = true;
})();
