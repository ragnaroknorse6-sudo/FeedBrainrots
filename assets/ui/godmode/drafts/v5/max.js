// Draft 5 extras, layered over draft 4 without changing it.
S.hype = +(q.get("hype") || 35); S.god = 0; S.hatch = +(q.get("hatch") || 0); S.hud["Brain feed"] = 1; S.bub = [[36, 56], [52, 46], [66, 60], [46, 62]]; HUDIC["Brain feed"] = "bubble2";
SCENES.splice(2, 0, "Hatch");
// Sound: short soft notes that climb with the combo. Off with Sound effects.
let au; const note = (f, t = .12, type = "triangle", d = 0, vol = .07) => { if (!S.set["Sound effects"]) return; try { au ||= new AudioContext(); if (au.state !== "running") return; const o = au.createOscillator(), g = au.createGain(), n = au.currentTime + d; o.type = type; o.frequency.value = f; g.gain.setValueAtTime(vol, n); g.gain.exponentialRampToValueAtTime(.0001, n + t); o.connect(g).connect(au.destination); o.start(n); o.stop(n + t) } catch { } };
const scale = [523, 587, 659, 784, 880, 1047, 1175, 1319, 1568, 1760], ding = i => note(scale[Math.min(9, i)]), fanfare = () => [0, 2, 3, 5, 7].forEach((n, i) => note(scale[n], .35, "triangle", i * .09));
addEventListener("pointerdown", () => { try { au ||= new AudioContext(); au.resume() } catch { } }, true);

const BEAM = { Common: "#e8f1ff", Uncommon: "#6dff5c", Rare: "#3fa9ff", Epic: "#b74dff", Legendary: "#ffc21a", Mythic: "#ff4d5e", Secret: "#fff" };
const creature4 = creature; creature = (i, x, y, z) => creature4(i, x, y - (phone ? (y < 78 ? 4 : 11) : 7), phone ? 60 : z).replace(rays, `<span class="beam" style="--b:${BEAM[PETS[i].rarity]}"></span>` + rays);
const bigEgg = (n, h) => `<svg viewBox="0 0 60 72" height="${h}" style="transform:scale(${1 + n * .06})"><path d="M30 4C46 4 56 28 56 44a26 25 0 0 1-52 0C4 28 14 4 30 4z" fill="#b74dff" stroke="#3b1400" stroke-width="2.5"/><path d="M12 24c4-9 9-15 14-17" fill="none" stroke="#f3d4ff" stroke-width="3.4" stroke-linecap="round"/><path d="M6 44q6 7 12 0t12 0 12 0 12 0" fill="none" stroke="#ffd23a" stroke-width="5"/><circle cx="19" cy="57" r="4" fill="#ffd23a"/><circle cx="40" cy="58" r="5" fill="#ffd23a"/><g fill="none" stroke="#fff8d8" stroke-width="2.2" stroke-linejoin="round">${["M30 5l-4 9 7 5-5 8", "M33 19l9 4-3 8 8 5", "M28 27l-10 3 2 9-10 5", "M39 31l-7 9 6 8-6 11"].slice(0, n).map(d => `<path d="${d}"/>`).join("")}</g></svg>`;
const hud4 = hud; hud = () => {
  let h = hud4(); const first = scene === "First minute";
  if (!first) h = h.replace('<div id="bar">', `<div id="hype" style="--h:${S.hype / 100}"><i></i>${gt(S.god ? "GOD MODE" : "HYPE", 0, "wh")}${gt(S.god ? "x5 cash" : Math.round(S.hype) + "%", 0, "")}</div><div id="bar">`);
  if (scene === "Hatch" && !open) h += `<button id="egg" class="${S.hatch ? "hit" : ""}" data-a="smash">${rays}${bigEgg(S.hatch, phone ? 170 : 330)}${gt(["SMASH IT", "AGAIN", "HARDER", "ONE MORE"][S.hatch], phone ? 36 : 84)}</button>`;
  return `<div id="aura"></div>` + h;
};
// Hype fills with everything you do. Full means god mode: 12 seconds of x5 cash.
let godT;
function hype(n) { if (S.god || scene === "First minute") return; S.hype = Math.min(100, S.hype + n); if (S.hype >= 100) { S.god = 1; G.classList.add("god"); draw(1); setTimeout(() => { huge("GOD MODE", () => "x5 CASH"); fanfare() }, 650); godT = performance.now() } else bump() }
function bump() { const e = document.getElementById("hype"); if (!e) return; e.style.setProperty("--h", S.hype / 100); const t = e.querySelectorAll(".gt")[1]; if (!S.god) t.dataset.t = t.textContent = Math.round(S.hype) + "%" }
setInterval(() => { if (S.god) { S.hype = Math.max(0, 100 - (performance.now() - godT) / 120); if (!S.hype) { S.god = 0; G.classList.remove("god"); draw(1) } bump() } }, 200);
// The splash: letters land one by one, with whoever did it on top.
let pal = null; const huge4 = huge;
huge = (w, value) => { huge4(w, value); const z = Math.min(phone ? 58 : 124, G.offsetWidth * .92 / (w.length * .66)); splash.querySelector(".w").outerHTML = `<div class="ws">${[...w].map((c, i) => c === " " ? `<span style="width:${z * .3}px"></span>` : gt(c, z, "wh").replace('style="', `style="animation-delay:${i * .045}s;`)).join("")}</div>`; if (String(value(1)).length > 9) splash.querySelector(".v").classList.add("long"); if (pal) splash.querySelector(".ws").insertAdjacentHTML("beforebegin", `<img class="pal" alt="" src="${IMG[pal]}">`); pal = null; fanfare(); rain(50); if (!calm()) world() };
// One soft thud, on the splash only, so the game view stays still.
function world() { splash.animate([{ transform: "none" }, { transform: "translate(-7px,6px)" }, { transform: "translate(5px,-4px)" }, { transform: "none" }], { duration: 420, delay: 380, easing: "ease-out" }) }
const wrap = (n, f) => { const o = A[n]; A[n] = v => { const c = S.cash; o(v); f(v, S.cash - c) } };
wrap("popb", (v, n) => { S.bub[v][1] = Math.min(64, S.bub[v][1]); ding(S.combo - 1); if (S.god) { S.cash += n * 4; flyText("x5", G.offsetWidth * .5, G.offsetHeight * .45) } hype(8) });
wrap("take", (v, n) => { if (S.god) S.cash += n * 4; [0, 1, 2, 3].forEach(i => note(scale[i + 3], .1, "triangle", i * .06)); hype(18) });
wrap("claim", () => hype(22)); wrap("feed", () => { ding(3); hype(16) }); wrap("buy", () => { ding(5); hype(20) }); wrap("open", () => note(392, .07));
const take4 = A.take; A.take = v => { pal = PETS[v].model; take4(v); pal = null };
A.smash = () => { S.hatch++; note(110 + S.hatch * 40, .2, "square", 0, .05); const x = G.offsetWidth / 2, y = G.offsetHeight * .45; if (S.hatch < 4) { draw(1); burst(x, y, 10 + S.hatch * 6); return } S.hatch = 0; scene = "Base"; draw(); burst(x, y, 60); const c = CREATURES[8]; pal = c.model; huge(c.rarity.toUpperCase(), () => c.name); hype(30) };
A.jump = () => { if (run.y === 0) { run.v = 330; note(660, .1) } };
G.addEventListener("pointerdown", e => { const g = G.getBoundingClientRect(), k = g.width / G.offsetWidth; burst((e.clientX - g.left) / k, (e.clientY - g.top) / k, 3) });
// Brain feed: a tiny runner that plays itself. Click it to jump.
const feed = document.createElement("canvas"); feed.id = "feed"; feed.width = 508; feed.height = 300; feed.dataset.a = "jump"; feed.setAttribute("aria-label", "Brain feed, a runner that plays itself");
const run = { y: 0, v: 0, d: 0, n: 0, t: 0, face: new Image(), got: new Set() }; run.face.src = IMG[PETS[0].model];
function feedStep(now) {
  requestAnimationFrame(feedStep); const dt = Math.min(.04, (now - run.t) / 1000 || 0); run.t = now; if (!feed.isConnected) return;
  const c = feed.getContext("2d"), W = 508, H = 300, gy = 232; if (!calm()) run.d += dt * 150; const d = run.d;
  c.fillStyle = "#6fd0ff"; c.fillRect(0, 0, W, H); c.fillStyle = "#fff"; for (let i = 0; i < 4; i++) { const x = ((i * 170 - d * .25) % 680 + 680) % 680 - 80; c.beginPath(); c.ellipse(x, 50 + i % 2 * 30, 44, 15, 0, 0, 7); c.fill() }
  c.fillStyle = "#8b2bff"; for (let i = 0; i < 6; i++) { const x = ((i * 130 - d * .5) % 780 + 780) % 780 - 130; c.fillRect(x, 130 + i % 3 * 22, 84, 110) }
  c.fillStyle = "#3fc84a"; c.fillRect(0, gy, W, H); c.fillStyle = "#ffd23a"; for (let i = 0; i < 9; i++)c.fillRect(((i * 70 - d) % 630 + 630) % 630 - 60, gy + 22, 40, 12);
  const px = 90, k0 = Math.floor(d / 300); for (let k = k0 - 1; k < k0 + 3; k++) { const x = k * 300 + 340 - d; c.fillStyle = "#ff3d3d"; c.beginPath(); c.roundRect(x, gy - 38, 42, 38, 8); c.fill(); if (x < 172 && x > 120 && run.y === 0) run.v = 330;
    for (let j = 0; j < 3; j++) { const cx = x + 100 + j * 44, id = k * 3 + j; if (cx < px + 40) { if (!run.got.has(id) && cx > px - 40) { run.got.add(id); run.n++; if (run.got.size > 60) run.got = new Set([...run.got].slice(-12)) } continue } c.fillStyle = "#7a3b00"; c.beginPath(); c.arc(cx, gy - 40, 17, 0, 7); c.fill(); c.fillStyle = "#ffc21a"; c.beginPath(); c.arc(cx, gy - 40, 13, 0, 7); c.fill() } }
  if (run.v || run.y) { run.y += run.v * dt; run.v -= 760 * dt; if (run.y <= 0) { run.y = 0; run.v = 0 } }
  if (run.face.complete) c.drawImage(run.face, px - 48, gy - 100 - run.y + (run.y ? 0 : Math.sin(d / 14) * 3), 100, 100);
  c.font = "44px Head"; c.lineWidth = 10; c.lineJoin = "round"; c.strokeStyle = "#3b1400"; c.strokeText(run.n, 20, 52); c.fillStyle = "#ffd23a"; c.fillText(run.n, 20, 52);
}
requestAnimationFrame(feedStep);
const draw4 = draw; draw = k => { draw4(k); G.classList.toggle("god", !!S.god); G.classList.toggle("isopen", !!open); SCENES.forEach(s => G.classList.toggle("s-" + s.replace(" ", ""), s === scene)); if (S.hud["Brain feed"] && !open && !phone && ["Base", "Walk", "Aim", "Bow", "Feed"].includes(scene)) G.insertBefore(feed, G.querySelector("#toast")); else feed.remove() };
if (q.has("god")) { S.god = 1; S.hype = 90; godT = performance.now() - 1200 }
if (q.has("epic")) { pal = CREATURES[8].model; huge("EPIC", () => CREATURES[8].name) }
draw();
