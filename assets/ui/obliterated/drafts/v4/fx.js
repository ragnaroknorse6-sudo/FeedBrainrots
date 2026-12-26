// Juice. One canvas for coins; it sleeps when nothing is falling.
const G = document.getElementById("game");
const fx = document.createElement("canvas"); fx.id = "fx";
const splash = document.createElement("div"); splash.id = "win";
const calm = () => S.set["Calm effects"] || matchMedia("(prefers-reduced-motion:reduce)").matches;
let coins = [], raf = 0, last = 0, cashShown = null, splashT;
function coin(x, y, vx, vy, r, tx, ty) { if (coins.length < 160) coins.push({ x, y, vx, vy, r, a: Math.random() * 6, s: 2 + Math.random() * 3, tx, ty, t: 0 }); if (!raf) { last = performance.now(); raf = requestAnimationFrame(step) } }
function step(now) {
  const dt = Math.min(.04, (now - last) / 1000); last = now; const W = G.offsetWidth, H = G.offsetHeight; if (fx.width !== W || fx.height !== H) { fx.width = W; fx.height = H }
  const c = fx.getContext("2d"); c.clearRect(0, 0, W, H);
  coins = coins.filter(p => { p.t += dt; p.a += p.s * dt;
    if (p.tx != null && p.t > .45) { p.x += (p.tx - p.x) * Math.min(1, dt * 7); p.y += (p.ty - p.y) * Math.min(1, dt * 7); if (Math.hypot(p.tx - p.x, p.ty - p.y) < 24) return false } else { p.vy += 900 * dt; p.x += p.vx * dt; p.y += p.vy * dt }
    const w = p.r * Math.max(.18, Math.abs(Math.cos(p.a)));
    c.fillStyle = "#7a3b00"; c.beginPath(); c.ellipse(p.x, p.y + p.r * .12, w + 2, p.r + 2, 0, 0, 7); c.fill(); c.fillStyle = "#ffb800"; c.beginPath(); c.ellipse(p.x, p.y, w, p.r, 0, 0, 7); c.fill(); c.fillStyle = "#ffe97a"; c.beginPath(); c.ellipse(p.x, p.y, w * .66, p.r * .66, 0, 0, 7); c.fill();
    return p.y < H + 40 });
  raf = coins.length ? requestAnimationFrame(step) : 0; if (!raf) c.clearRect(0, 0, W, H);
}
const cashAt = () => [G.offsetWidth / 2, phone ? 26 : 52];
function burst(x, y, n, home) { if (calm()) return; const [tx, ty] = cashAt(); for (let i = 0; i < n; i++) { const a = -Math.PI / 2 + (Math.random() - .5) * 2.4, v = (phone ? 220 : 380) * (.5 + Math.random()); coin(x, y, Math.cos(a) * v, Math.sin(a) * v, (phone ? 8 : 15) * (.7 + Math.random() * .6), home ? tx : null, home ? ty : null) } }
function rain(n) { if (calm()) return; for (let i = 0; i < n; i++) coin(Math.random() * G.offsetWidth, -20 - Math.random() * 500, 0, 120 + Math.random() * 120, (phone ? 9 : 18) * (.7 + Math.random() * .7)) }
function flyText(t, x, y) { const e = document.createElement("div"); e.className = "flyn"; e.style.cssText = `left:${x}px;top:${y}px`; e.innerHTML = gt(t); G.append(e); setTimeout(() => e.remove(), calm() ? 700 : 1500) }
// The big one. It fades in and out once; it never blinks.
function huge(word, value) { splash.innerHTML = rays + gt(word, 0, "w wh") + gt(value(0), 0, "v"); splash.classList.add("on"); rain(70); const v = splash.querySelector(".v"), t0 = performance.now(), T = calm() ? 1 : 900; (function up(n) { const k = Math.min(1, (n - t0) / T), t = value(1 - (1 - k) ** 3); v.dataset.t = t; v.textContent = t; if (k < 1) requestAnimationFrame(up) })(t0); clearTimeout(splashT); splashT = setTimeout(() => splash.classList.remove("on"), 2300) }
const word = v => v >= 1e5 ? "OBLITERATED" : v >= 1e4 ? "HUGE" : "NICE";
// Cash rolls towards its real value and earns while you watch.
setInterval(() => { if (scene !== "First minute") S.cash += 124; const e = document.querySelector("#cashN .gt"); if (!e || scene === "First minute") return; if (cashShown == null || calm()) cashShown = S.cash; cashShown += (S.cash - cashShown) * .35; const t = full(cashShown); e.dataset.t = t; e.textContent = t }, 100);
const at = e => { const g = G.getBoundingClientRect(), k = g.width / G.offsetWidth, b = e.getBoundingClientRect(); return [(b.left + b.width / 2 - g.left) / k, (b.top + b.height / 2 - g.top) / k] };
