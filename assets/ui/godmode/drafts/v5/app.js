// Draws the HUD, runs the clicks. #dev, under the game, only drives the preview.
const q = new URLSearchParams(location.search);
let phone = q.get("d") === "phone", scene = q.get("s") || "Base", open = q.get("w"), sel = 0, toastT;
const SCENES = ["First minute", "Base", "Walk", "Aim", "Bow", "Feed", "Jetpack", "Carry", "Raid", "Boss", "Parachute"];
const X = `<svg viewBox="0 0 20 20" aria-hidden="true"><path d="M4 4l12 12M16 4L4 16"/></svg>`, BACK = `<svg viewBox="0 0 20 20" aria-hidden="true"><path d="M12 3L5 10l7 7"/></svg>`;
G.style.backgroundImage = `url(${IMG.world})`;
const ME = `<svg class="me" style="left:50%;top:50%" viewBox="0 0 20 20" aria-hidden="true"><path d="M10 1l7 17-7-4-7 4z" fill="#cb3a24" stroke="#fff" stroke-width="2" stroke-linejoin="round"/></svg>`;
const HOME = ["Snacks", "Bag", "Index", "Trips", "Gifts", "Daily", "Spin", "Rebirth", "Speed", "Defend", "Ranks", "Friends", "Emotes", "Settings", "Offer"], DOCK = ["Shop", "Creatures", "Quests", "Map"], BADGE = { Quests: 2, Gifts: 1, Daily: 1, Spin: 2, Trips: 1 };
S.first = +(q.get("first") || 0); S.took = {}; S.combo = +(q.get("combo") || 0); S.bub = [[34, 58], [52, 50], [68, 62], [44, 72]];
const gt = (t, z, c = "") => `<span class="gt num ${c}" ${z ? `style="--z:${z}px"` : ""} data-t="${t}">${t}</span>`;
const full = v => "$" + Math.round(v).toLocaleString("en"), rays = `<span class="rays"></span>`;
const icon = n => `<button class="ap" style="--ac:${APP[n][1]}" data-a="open" data-v="${n}"><span class="q">${ic(APP[n][0], 64)}${BADGE[n] ? `<span class="note">${BADGE[n]}</span>` : ""}</span><span>${n}</span></button>`;
const hg = (n, k, z = 100) => `<button class="hg" data-a="open" data-v="${n}"><span class="b${k}">${ic(APP[n][0], z)}</span>${gt(n)}${BADGE[n] ? `<span class="note">${BADGE[n]}</span>` : ""}</button>`;
function creature(i, x, y, z) { const c = PETS[i]; return `<div class="say" style="left:${x}%;top:${y}%">${rays}<div class="bub">${gt(c.name, phone ? 14 : 21, "wh")}${S.took[i] ? gt(`$${$n(c.income * (1 + c.lvl / 4))}/s`, phone ? 18 : 30, "gn") : `<button data-a="take" data-v="${i}" aria-label="Collect from ${c.name}">${gt("$" + $n(c.income * 600), phone ? 28 : 50)}</button>`}</div><img alt="" width="${z}" height="${z}" src="${IMG[c.model]}"></div>` }
function hud() {
  const s = scene, air = s === "Parachute", raid = s === "Raid", first = s === "First minute", show = S.hud, h = [];
  sel = { Aim: 0, Bow: 0, Feed: 2, Boss: 2, "First minute": 0 }[s] ?? sel;
  const hp = raid ? 22 : 100, goal = (t, m, v, ok) => h.push(`<button id="goal" class="${ok ? "ok" : ""} shine" style="--v:${v}" data-a="${ok ? "claim" : "open"}" data-v="${ok ? "q1" : "Quests"}"><i></i><span class="x num"><span>${t}</span><span>${m}</span></span></button>`);
  if (raid) h.push(`<div id="edge"></div>`);
  if (s === "Base") h.push(...(phone ? [creature(4, 37, 80, 78), creature(3, 53, 74, 78), creature(2, 69, 80, 78)] : [creature(4, 33, 80, 176), creature(3, 51, 72, 160), creature(2, 69, 80, 176)]));
  h.push(`<div id="jack">${first ? "" : rays}<button data-a="open" data-v="Shop" aria-label="Cash, open the shop"><span id="cashN">${gt(full(first ? 0 : S.cash), 0, "c")}</span>${first ? "" : gt("+$1,240 a second", 0, "r gn")}</button></div>`);
  if (first) { const f = [["Pop the bubble", phone ? "TAP" : "CLICK"], ["Carry the egg home", "CARRY"], ["Your egg is ready", "OPEN"]][S.first]; goal(f[0], `${S.first + 1} of 3`, (S.first + .3) / 3); h.push(`<button class="press" id="pop" data-a="step">${rays}${S.first ? egg("").replace('height="92"', `height="${phone ? 110 : 210}"`) : ic("bub", phone ? 120 : 230)}${gt(f[1], phone ? 30 : 64)}</button>`) }
  else if (s === "Boss") goal("Feed the boss", "640 / 1,000", .64); else if (air) goal("Waterpark", "340 studs", .7);
  else if (!raid && show.Quests) (!S.claimed.has("q1") && !["Aim", "Bow"].includes(s)) ? goal("Quest done", "Claim", 1, 1) : goal("Pop 20 bubbles", `${Math.min(20, 13 + S.combo)} / 20`, Math.min(1, (13 + S.combo) / 20));
  if (!first) {
    if (show.Map) h.push(`<button id="mini" class="press" data-a="open" data-v="Map" aria-label="Open the map"><span class="sea"><span class="isl">${[1, 2, 3, 4].map(i => pic("map" + i)).join("")}</span>${ME}</span></button>`);
    h.push(`<div id="gems"><button class="rw" data-a="gemshop" aria-label="Gems, get more">${ic("gem", 48)}${gt(S.gems, 0, "vi")}</button>${show["Tear Tokens"] ? `<div class="rw hide">${ic("tear", 44)}${gt(S.tears, 0, "wh")}</div>` : ""}${show.Speed ? `<div class="rw hide">${ic("speed", 44)}${gt(24, 0, "wh")}</div>` : ""}</div>`);
    if (!air) h.push(`<div class="col8 l">${(phone ? ["Shop", "Spin", "Gifts"] : ["Shop", "Spin", "Gifts", "Daily"]).map((n, i) => hg(n, i % 3 + 1)).join("")}</div>`);
    if (!open && !(phone && s === "Jetpack")) h.push(phone ? "" : `<div class="col8 r">${["Offer", "Rebirth"].map((n, i) => hg(n, 3 - i, 112)).join("")}</div>`);
    if (["Base", "Walk", "Aim", "Bow"].includes(s)) h.push(`<div id="tim">${[show.Boosts && ["boost", "2x cash 8:20"], show["Next bubbles"] && ["bub", "Bubbles 0:38"], show["Event timer"] && ["clock", "Lucky 2:14"], show["Pop luck"] && ["star", "Luck 1.4x"]].filter(Boolean).map(t => `<div>${ic(t[0], 40)}${gt(t[1], 0, "wh")}</div>`).join("")}</div>`);
    if (S.way && !raid) h.push(`<div id="way"><svg width="34" height="34" viewBox="0 0 20 20" aria-hidden="true"><path d="M10 1l7 17-7-4-7 4z" fill="#ffd23a" stroke="#3b1400" stroke-width="1.6" transform="rotate(35 10 10)"/></svg>${gt(S.way)}</div>`);
    if (!open) h.push(`<button id="dockb" data-a="open" data-v="Menu" aria-label="Open the phone, 7 new"><span class="sm">${["Shop", "Creatures", "Quests", "Map", "Index", "Bag"].slice(0, phone ? 4 : 6).map(n => `<i class="z" style="--ac:${APP[n][1]};background:${APP[n][1]}">${ic(APP[n][0], 50)}</i>`).join("")}</span><span class="note">7</span></button>`);
  }
  if (raid) h.push(`<div id="ban"><div class="nt call"><span class="av Common">${pic(PETS[1].model)}</span><div>${gt("STOP THE THIEF", phone ? 24 : 44)}<div class="num"><b>skyfall22 has ${PETS[1].name}. 0:18 left</b></div></div><div class="kv">${act("say", "They got away with it", "Ignore", "no")}${act("guide", "the raider", "Chase")}</div></div></div>`);
  if (s === "Carry") h.push(`<div id="ban"><div class="nt call" style="background:#3a0f60;border-color:#ffc21a;box-shadow:0 0 40px rgba(255,190,0,.7)"><span class="av Legendary">${ic("paw", phone ? 48 : 88)}</span><div>${gt("BASE FULL", phone ? 24 : 44)}<div><b>5 more creature slots, forever</b></div></div><div class="kv">${act("robux", "", "R$ 179", "rbx")}${act("say", "Offer closed", "Not now", "alt")}</div></div></div>`);
  if (!air && !(open && phone)) h.push(`<div id="low">${s === "Carry" ? `<div id="caps">${["Common", "Rare", "", ""].map(r => `<div class="${r}">${r ? egg("") : ""}</div>`).join("")}</div>` : ""}<div class="two">${bar(hp, "red").replace("</i>", `</i><span class="num">${hp} HP</span>`)}${bar(first ? 0 : 58, "blue").replace("</i>", `</i><span class="num">LEVEL ${first ? 1 : S.lv}</span>`)}</div><div id="bar">${[[s === "Bow" ? "bow" : "blaster"], ...(first ? [] : [["hammer"], ["taco", S.foods.taco], ["ice", S.foods.ice]])].map(([i, n], k) => `<button class="sl ${k === sel ? "on" : ""}" data-a="slot" data-v="${k}" aria-label="${i}">${art(i, 70)}<span class="k">${k + 1}</span>${n != null ? `<span class="c num">${n}</span>` : ""}</button>`).join("")}</div></div>`);
  if (["Aim", "Bow"].includes(s)) {
    h.push(S.bub.map((b, i) => `<button class="bb2" style="left:${b[0]}%;top:${b[1]}%" data-a="popb" data-v="${i}" aria-label="Pop a bubble">${ic("bub", phone ? 64 : 128)}</button>`).join(""));
    if (S.combo) h.push(`<div id="combo">${gt("x" + S.combo, 0, "n")}${gt(S.combo >= 10 ? "OBLITERATED" : S.combo >= 5 ? "ON FIRE" : "COMBO", 0, "w wh")}</div>`);
    h.push(`<svg id="cross" viewBox="0 0 76 76" style="pointer-events:none" aria-hidden="true"><g fill="none" stroke="#fff" stroke-width="2.5" stroke-linecap="round"><path d="M38 28v5M38 43v5M28 38h5M43 38h5"/></g>${s === "Bow" ? `<path d="M14 38a24 24 0 0 0 48 0" fill="none" stroke="#3b1400" stroke-width="7" stroke-linecap="round"/><path d="M14 38a24 24 0 0 0 48 0" fill="none" stroke="#ffd23a" stroke-width="4" stroke-linecap="round" pathLength="100" stroke-dasharray="70 100"/>` : Array.from({ length: 8 }, (_, i) => { const a = (i - 3.5) * 17 * Math.PI / 180; return `<circle cx="${38 + 24 * Math.sin(a)}" cy="${38 + 24 * Math.cos(a)}" r="3" fill="${i < 5 ? "#ffd23a" : "rgba(59,20,0,.7)"}"/>` }).join("")}</svg>`);
  }
  if (s === "Feed") { const c = PETS[1], z = phone ? 100 : 230; h.push(`<div class="say" style="left:50%;top:${phone ? 76 : 80}%">${rays}<div class="bub">${gt(c.name, phone ? 16 : 26, "wh")}${gt("HUNGRY", phone ? 28 : 52)}</div><img alt="" style="width:${z}px;height:${z}px" src="${IMG[c.model]}"></div>`) }
  if (s === "Jetpack") h.push(`<div id="fuel">${pic("jet")}<div class="seg" role="img" aria-label="Fuel ${S.fuel * 10}%">${Array.from({ length: 10 }, (_, i) => `<i style="${i < S.fuel ? "background:linear-gradient(#d6ffb8,#4fe04a 50%,#139a35)" : ""}"></i>`).join("")}</div></div>`);
  if (phone) {
    h.push(`<div id="stick"><i></i></div>`);
    if (!open) { const tb = (r, b, z, inner, label, tone = "") => `<button class="tb press ${tone}" style="right:${r}px;bottom:${b}px;width:${z}px;height:${z}px" data-a="say" data-v="${label}" aria-label="${label}">${inner}</button>`, P = (n, z) => `<img alt="" width="${z}" height="${z}" src="${IMG[n]}">`, up = `<svg width="38" height="38" viewBox="0 0 30 30"><path d="M15 25V7M7 14l8-8 8 8" fill="none" stroke="#3b1400" stroke-width="5" stroke-linecap="round" stroke-linejoin="round"/></svg>`;
      if (air) h.push(tb(24, 24, 80, P("chute", 62), "Parachute"), tb(116, 24, 62, P("glide", 48), "Glide"));
      else { h.push(tb(24, 24, 80, up, "Jump")); if (!first) h.push(tb(114, 22, 56, ic("dash", 42), "Dash")); if (s === "Jetpack") h.push(tb(28, 116, 70, P("jet", 56), "Jetpack")); if (["Aim", "Bow", "Boss", "Feed"].includes(s)) { const g = s === "Aim" ? "blaster" : s === "Bow" ? "bow" : "taco"; h.push(tb(28, 116, 72, P(g, 60), g === "taco" ? "Throw" : "Fire", "hot")) } if (s === "Feed") h.push(tb(108, 90, 54, ic("eat", 40), "Eat")) } }
  }
  return h.join("");
}
function win() {
  if (!open) return "";
  const stat = `<div class="stat num"><span>${ic("gem", 18)}${S.gems}</span><span>${ic("cash", 18)}$${$n(S.cash)}</span></div>`;
  const nav = `<button class="nav" data-a="${open === "Menu" ? "close" : "open"}" data-v="Menu" aria-label="${open === "Menu" ? "Put the phone away" : "Home"}"><i></i></button>`;
  if (open === "Menu") return `<div id="ph" role="dialog" aria-label="Phone"><div id="scr" class="home">${stat}<div class="in"><div class="wid"><div><span>Your creatures earn</span><div class="big num">$1.24K a second</div></div>${act("open", "Creatures", "Feed", "")}</div><div class="apps">${HOME.map(n => icon(n, 48)).join("")}</div><div class="dock">${DOCK.map(n => icon(n, 48)).join("")}</div></div>${nav}</div></div>`;
  const a = APP[open], t = open === "Pet" ? PETS[S.pet || 0].name : a[4] || open;
  return `<div id="ph" role="dialog" aria-label="${t}"><div id="scr" class="app" style="--ac:${a[1]}">${stat}<div class="in"><header class="hd"><button data-a="open" data-v="${open === "Pet" ? "Creatures" : open === "News" ? "Friends" : "Menu"}" aria-label="Back">${BACK}</button><h1>${t}</h1><button data-a="close" aria-label="Close">${X}</button></header><div class="sc">${a[2]()}</div></div>${nav}</div></div>`;
}
function draw(keep) {
  const at = keep && [...G.querySelectorAll(".sc,.chips")].map(e => e.scrollTop || e.scrollLeft);
  G.innerHTML = hud() + win() + `<div id="toast" role="status"></div>`;
  G.append(splash, fx);
  G.classList.toggle("calm", !!calm());
  if (keep) { G.querySelectorAll(".sc,.chips").forEach((e, i) => { e[e.className === "chips" ? "scrollLeft" : "scrollTop"] = at[i] || 0 }); const w = G.querySelector("#ph"); if (w) w.style.animation = "none" }
  document.getElementById("dev").innerHTML = `<button class="${phone ? "" : "on"}" data-d="pc">PC</button><button class="${phone ? "on" : ""}" data-d="phone">Phone</button><i></i>${SCENES.map(s => `<button class="${s === scene ? "on" : ""}" data-s="${s}">${s}</button>`).join("")}<i></i>${["Orders", "Merchant", "Mastery", "Offline"].map(s => `<button data-w="${s}">${(s === "Mastery" ? "Skills" : s)}</button>`).join("")}`;
}
function fit() { const W = phone ? 844 : 1280, H = phone ? 390 : 720, bare = q.has("bare"), k = bare ? 1 : Math.min((innerWidth - 16) / W, (innerHeight - 60) / H); G.classList.toggle("phone", phone); G.style.cssText += `;width:${W}px;height:${H}px;transform:translate(${bare ? 0 : (innerWidth - W * k) / 2}px,${bare ? 0 : Math.max(4, (innerHeight - 52 - H * k) / 2)}px) scale(${k})` }
function say(t, i) { const e = document.getElementById("toast"); e.innerHTML = (i ? ic(i, 28) : "") + t; e.classList.add("on"); clearTimeout(toastT); toastT = setTimeout(() => e.classList.remove("on"), 1800) }
const A = {
  step: () => { S.first++; if (S.first === 3) { S.first = 0; scene = "Base"; draw(); return huge("NEW CREATURE", () => PETS[0].name) } draw() },
  take: v => { const c = PETS[v], n = Math.round(c.income * 600); S.cash += n; S.took[v] = 1; const [x, y] = at(G.querySelector(`[data-a=take][data-v="${v}"]`)); draw(); burst(x, y, 26, 1); if (n >= 1e5) huge(word(n), k => full(n * k)); else flyText("+$" + $n(n), x, y) },
  popb: v => { const b = S.bub[v], x = b[0] / 100 * G.offsetWidth, y = b[1] / 100 * G.offsetHeight; S.combo++; const n = 500 * S.combo; S.cash += n; S.bub[v] = [30 + Math.random() * 42, 46 + Math.random() * 26]; draw(1); burst(x, y, 9, 1); flyText("+$" + $n(n), x, y); if (S.combo === 10) huge("OBLITERATED", k => "x" + Math.max(1, Math.round(10 * k))) },
  open: v => { if (v === "Emotes") { open = null; draw(); return say("Opens Roblox's emote wheel", "emote") } open = v; draw() }, close: () => { open = null; draw() },
  tab: v => { const [w, t] = v.split("|"); S.tab[w] = t; delete S.pick[w]; draw(1) }, pick: v => { const [w, i] = v.split("|"); S.pick[w] = i; draw(1) }, sort: v => { S.sort = v; draw(1) }, pay: v => { S.pay = v; draw(1) }, place: v => { S.place = v; draw(1) }, snack: v => { S.snack = v; draw(1) },
  gemshop: () => { S.tab.Shop = "Gems"; open = "Shop"; draw() }, pet: v => { S.pet = +v; open = "Pet"; draw() }, slot: v => { sel = +v; scene = ["Aim", "Walk", "Feed", "Feed"][v]; draw() },
  buy: v => { const p = SHOP[S.tab.Shop || "Weapons"][1].find(x => x.id === v.split("|")[1]); if (p.cur === "rbx") return say("Opens Roblox's purchase window"); S.cash -= p.price; S.own.add(p.id); draw(1); rain(40); say(p.name + " is yours", "check") },
  food: v => { const [f, n] = v.split("|"), d = FOODS.find(x => x[0] === f); S.cash -= d[2] * n; S.foods[f] += +n; draw(1); say(`${n} ${d[1]}${n > 1 ? "s" : ""} in your bag`, "check") },
  feed: v => { const c = PETS[S.pet || 0]; S.foods[v]--; c.food += v === "bread" ? 1 : 15; c.full = 100; let t = `${c.name} ate it`; if (c.food >= 100 && c.lvl < 10) { c.food -= 100; c.lvl++; t = `${c.name} is now level ${c.lvl}` } draw(1); say(t, "heart") },
  sell: v => say(`Asks first, then sells ${v}`), equip: v => say(v + " equipped", "check"), claim: v => { S.claimed.add(v); draw(1); const n = 372000; if (v === "q1") { S.cash += n; huge(word(n), k => full(n * k)) } else { rain(24); say("Collected", "check") } }, robux: () => say("Opens Roblox's purchase window"), say: v => say(v),
  gems: v => { const [n, p] = v.split("|"); if (S.gems < p) return; S.gems -= p; draw(1); say(n + " is running", "boost") }, tear: v => { const [n, p] = v.split("|"); S.tears -= p; draw(1); say(n + " placed", "check") }, deal: v => { const [i, c, p] = v.split("|"); S[c] -= p; S.claimed.add(i); draw(1); say("In your bag", "check") },
  offline: () => { S.cash += 184000; open = null; draw(); huge(word(184000), k => full(184000 * k)) }, guide: v => { open = null; S.way = v[0].toUpperCase() + v.slice(1); draw(); say("Follow the arrow to " + v, "pin") },
  sw: v => { const [k, n] = v.split("|"); S[k][n] = S[k][n] ? 0 : 1; draw(1) },
  spin: () => { if (S.busy) return; S.busy = 1; S.spins--; const n = SPIN.length, tot = SPIN.reduce((s, x) => s + x.weight, 0); let r = Math.random() * tot, i = 0; while ((r -= SPIN[i].weight) > 0) i++; S.rot = (Math.floor((S.rot || 0) / 360) + 5) * 360 - i * 360 / n; document.getElementById("wheel").style.transform = `rotate(${S.rot}deg)`; setTimeout(() => { S.busy = 0; draw(1); huge("YOU WON", () => SPIN[i].label) }, 3100) },
};
G.addEventListener("click", e => { const b = e.target.closest("[data-a]"); if (b && b.dataset.a && !b.disabled) A[b.dataset.a](b.dataset.v); });
document.getElementById("dev").addEventListener("click", e => { const d = e.target.dataset; if (d.s) { S.first = 0; S.took = {}; S.combo = 0 } if (d.d) { phone = d.d === "phone"; fit() } else if (d.s) { scene = d.s; open = null } else if (d.w) open = d.w; else return; draw() });
addEventListener("keydown", e => { if (/INPUT|TEXTAREA/.test(e.target.tagName)) return; const k = e.key.toLowerCase(); if (k === "b") open === "Menu" ? A.close() : A.open("Menu"); if (k === "m") open === "Map" ? A.close() : A.open("Map"); if (k === "escape") A.close(); if ("1234".includes(k) && !open) A.slot(+k - 1) });
if (q.has("way")) S.way = "Waterpark";
addEventListener("resize", fit); fit(); draw();
if (q.has("win")) { S.cash += 372000; huge("OBLITERATED", k => full(372000 * k)); }
