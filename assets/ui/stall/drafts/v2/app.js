// Draws the HUD, runs the clicks. #dev, under the game, only drives the preview.
const G = document.getElementById("game"), q = new URLSearchParams(location.search);
let phone = q.get("d") === "phone", scene = q.get("s") || "Base", open = q.get("w"), sel = 0, toastT;
const SCENES = ["First minute", "Base", "Walk", "Aim", "Bow", "Feed", "Jetpack", "Carry", "Raid", "Boss", "Parachute"];
const X = `<svg viewBox="0 0 20 20" aria-hidden="true"><path d="M4 4l12 12M16 4L4 16"/></svg>`, BACK = `<svg viewBox="0 0 20 20" aria-hidden="true"><path d="M12 3L5 10l7 7"/></svg>`;
G.style.backgroundImage = `url(${IMG.world})`;
const ME = `<svg class="me" style="left:50%;top:50%" viewBox="0 0 20 20" aria-hidden="true"><path d="M10 1l7 17-7-4-7 4z" fill="#cb3a24" stroke="#fff" stroke-width="2" stroke-linejoin="round"/></svg>`;
S.first = +(q.get("first") || 0); S.took = {};
// The first minute shows one job at a time; buttons arrive when they have a use.
const FIRST = [["Pop the bubble", "It has an egg inside", phone0 => phone0 ? "Tap it" : "Click it"], ["Carry the egg home", "Your base is 40 studs away", () => "Carry it"], ["Your egg is hatching", "3 seconds left", () => "Open it"]];
function creature(i, x, y, z) { const c = PETS[i], r = "r" + c.rarity[0]; return `<div class="bb" style="left:${x}%;top:${y}%"><span class="ol n">${c.name}</span><span class="ol r ${r}">${c.rarity}</span><span class="ol g num">$${$n(c.income * (1 + c.lvl / 4))}/s</span><img alt="" width="${z}" height="${z}" src="${IMG[c.model]}">${S.took[i] ? "" : `<button class="ol col1 press num" data-a="take" data-v="${i}">Collect $${$n(c.income * 600)}</button>`}</div>` }
function hud() {
  const s = scene, air = s === "Parachute", boss = s === "Boss", raid = s === "Raid", first = s === "First minute", show = S.hud, h = [];
  sel = { Aim: 0, Bow: 0, Feed: 2, Boss: 2, "First minute": 0 }[s] ?? sel;
  const hp = raid ? 22 : 100, aim = (t, sub, v) => h.push(`<div class="hud" id="aim"><span class="ol">${t}</span>${v != null ? bar(v, "mus") : ""}${sub ? `<span class="ol sm num">${sub}</span>` : ""}</div>`);
  if (raid) h.push(`<div class="hud" id="edge"></div>`);
  if (s === "Base") h.push(...(phone ? [creature(4, 34, 76, 64), creature(3, 53, 70, 64), creature(2, 71, 76, 64)] : [creature(4, 27, 74, 128), creature(3, 63, 66, 112), creature(2, 80, 78, 128)]));
  if (first) {
    const f = FIRST[S.first]; aim(f[0], f[1]);
    h.push(`<button class="press" id="pop" data-a="step">${S.first ? egg("").replace('height="92"', `height="${phone ? 84 : 128}"`) : ic("bub", phone ? 96 : 144)}<span class="ol">${f[2](phone)}</span></button>`);
  } else {
    if (!air) h.push(`<div class="side">${[["Shop", "shop"], ["Index", "book", "New"], ["Menu", "menu", 7]].map(([n, i, b]) => `<button data-a="open" data-v="${n}">${ic(i, 60)}<b>${n}</b>${b === 7 ? `<span class="note">${b}</span>` : ""}</button>`).join("")}</div>`);
    if (boss) aim("Boss Brainrot is hungry", "640 of 1,000, you fed 164", 64);
    else if (air) aim("Land at the Waterpark", "340 studs");
    else if (S.claimed.has("q1") || ["Aim", "Bow"].includes(s)) aim("Pop 20 bubbles", "13 of 20", 65);
    else if (!raid) h.push(`<div class="hud" id="aim"><span class="ol">Quest done</span><button class="btn got" data-a="claim" data-v="q1">Collect 5 min of cash</button></div>`);
    if (show.Quests && !air) h.push(`<div class="hud tray" id="quests"><div class="hh"><span class="d">Quests</span></div>${QUESTS.slice(0, 3).map(x => `<button class="q" data-a="open" data-v="Quests">${art(x[0], 32).replace("<img", '<img width="32" height="32"')}<span><span class="t">${x[1]}</span>${bar(x[2] / x[3] * 100)}</span><span class="num m">${x[2]}/${x[3]}</span></button>`).join("")}</div>`);
    if (show.Map) h.push(`<button class="hud tray" id="mini" data-a="open" data-v="Map" aria-label="Open the map"><span class="sea"><span class="isl">${[1, 2, 3, 4].map(i => pic("map" + i)).join("")}</span>${ME}</span><span class="no d">N</span></button>`);
    if (show["My plot"] && !air) h.push(`<div class="hud tray" id="plot"><div class="hh"><span class="d">My plot</span></div><div class="cs">${PETS.slice(0, 4).map((c, i) => `<button class="pc ${c.rarity} ${c.full ? "" : "hu"}" data-a="pet" data-v="${i}">${art(c.model, 52)}<b>Level ${c.lvl}</b><span class="${c.full ? "" : "hun"}">${c.full ? "Full" : "Hungry"}</span></button>`).join("")}</div></div>`);
    const t = [];
    if (show["Event timer"]) t.push(["clock", "Lucky Bubbles 2:14"]); if (show["Next bubbles"]) t.push(["bub", "Bubbles 0:38"]); if (show.Boosts) t.push(["boost", "2x cash 8:20"]); if (show["Pop luck"]) t.push(["star", "Luck 1.4x"]);
    if (["Base", "Walk", "Aim", "Bow"].includes(s) && !(phone && (show["My plot"] || s !== "Walk"))) h.push(`<div id="tim">${t.map(x => `<div>${ic(x[0], 28)}<span class="ol num">${x[1]}</span></div>`).join("")}</div>`);
  }
  h.push(`<div id="cash"><button data-a="open" data-v="Shop" aria-label="Cash, open the shop"><span class="ol big num">$${$n(first ? 0 : S.cash)}</span>${first ? "" : `<span class="ol rate num">+$1.24K/s</span>`}</button>${first ? "" : `<button data-a="gemshop" aria-label="Gems, get more">${ic("gem", 32)}<span class="ol s num">${S.gems}</span></button>${show["Tear Tokens"] ? `<div class="tears">${ic("tear", 28)}<span class="ol s num">${S.tears}</span></div>` : ""}${show.Speed ? `<div class="spd">${ic("speed", 28)}<span class="ol s num">24</span></div>` : ""}`}</div>`);
  if (!air) h.push(`<div id="low">${s === "Carry" ? `<div id="caps">${["Common", "Rare", "", ""].map(r => `<div class="well ${r}">${r ? '<i class="e"></i>' : ""}</div>`).join("")}</div>` : ""}<div class="two">${bar(hp, "tom").replace("</i>", `</i><span class="num">${hp} HP</span>`)}${bar(first ? 0 : 58, "sky").replace("</i>", `</i><span class="num">Level ${first ? 1 : S.lv}</span>`)}</div><div id="bar">${[[s === "Bow" ? "bow" : "blaster"], ...(first ? [] : [["hammer"], ["taco", S.foods.taco], ["ice", S.foods.ice]])].map(([i, n], k) => `<button class="sl well ${k === sel ? "on" : ""}" data-a="slot" data-v="${k}" aria-label="${i}">${art(i, 46)}<span class="k">${k + 1}</span>${n != null ? `<span class="c num">x${n}</span>` : ""}</button>`).join("")}</div></div>`);
  if (s === "Aim") h.push(`<svg class="hud" id="cross" viewBox="0 0 76 76" aria-hidden="true"><g fill="none" stroke="#fff" stroke-width="2.5" stroke-linecap="round"><path d="M38 28v5M38 43v5M28 38h5M43 38h5"/></g>${Array.from({ length: 8 }, (_, i) => { const a = (i - 3.5) * 17 * Math.PI / 180; return `<circle cx="${38 + 24 * Math.sin(a)}" cy="${38 + 24 * Math.cos(a)}" r="2.6" fill="${i < 5 ? "#ffc928" : "rgba(16,32,47,.65)"}"/>` }).join("")}</svg>`);
  if (s === "Bow") h.push(`<svg class="hud" id="cross" viewBox="0 0 76 76" role="img" aria-label="Bow drawn 70%"><circle cx="38" cy="38" r="2" fill="#fff"/><g fill="none" stroke-width="5" stroke-linecap="round"><path d="M14 38a24 24 0 0 0 48 0" stroke="rgba(16,32,47,.6)"/><path d="M14 38a24 24 0 0 0 48 0" stroke="#ffc928" pathLength="100" stroke-dasharray="70 100"/></g></svg>`);
  if (S.way && !raid && !first) h.push(`<div class="hud" id="way"><svg width="24" height="24" viewBox="0 0 20 20" aria-hidden="true"><path d="M10 1l7 17-7-4-7 4z" fill="#ffc928" stroke="#10202f" stroke-width="2" transform="rotate(35 10 10)"/></svg><span class="ol">${S.way}</span></div>`);
  if (s === "Feed") { const c = PETS[1]; h.push(`<div class="bb" style="left:50%;top:62%"><span class="ol n">${c.name}</span><span class="ol r">Level ${c.lvl}</span><span class="ol g" style="color:#ff7b6b">Hungry</span><img alt="" width="132" height="132" src="${IMG[c.model]}"><span class="ol n">Throw it a taco</span></div>`) }
  if (s === "Jetpack") h.push(`<div class="hud" id="fuel">${pic("jet")}<div class="seg">${Array.from({ length: 10 }, (_, i) => `<i style="${i < S.fuel ? `background:var(--${S.fuel < 3 ? "tom" : S.fuel < 6 ? "mus" : "leaf"})` : ""}"></i>`).join("")}</div></div>`);
  if (s === "Carry") h.push(`<div class="hud tray" id="offer"><div class="pc Legendary">${ic("paw", 56)}</div><div class="col"><b>Your base is full</b><span class="m">Get 5 more creature slots, forever</span><div style="display:flex;gap:8px">${act("robux", "Extra Slots|179", "R$ 179", "rbx")}${act("say", "Offer closed", "Not now", "alt")}</div></div></div>`);
  if (raid) h.push(`<div class="hud" id="alarm"><span class="ol">skyfall22 is taking ${PETS[1].name}</span>${act("guide", "the raider", "Stop them, 0:18")}</div>`);
  if (phone) {
    h.push(`<div class="hud" id="stick"><i></i></div>`);
    const tb = (id, r, b, z, inner, label, tone = "") => `<button class="tb press ${tone}" style="right:${r}px;bottom:${b}px;width:${z}px;height:${z}px" data-a="say" data-v="${label}" aria-label="${label}">${inner}</button>`;
    const P = (n, z) => `<img alt="" width="${z}" height="${z}" src="${IMG[n]}">`, up = `<svg width="30" height="30" viewBox="0 0 30 30"><path d="M15 25V7M7 14l8-8 8 8" fill="none" stroke-width="4" stroke-linecap="round" stroke-linejoin="round"/></svg>`;
    if (air) h.push(tb("c", 28, 28, 68, P("chute", 46), "Parachute"), tb("g", 108, 28, 52, P("glide", 36), "Glide"));
    else { h.push(tb("j", 28, 28, 68, up, "Jump")); if (!first) h.push(tb("d", 108, 24, 48, ic("dash", 32), "Dash")); if (s === "Jetpack") h.push(tb("p", 32, 108, 60, P("jet", 42), "Jetpack")); if (["Aim", "Bow", "Boss", "Feed"].includes(s)) { const g = s === "Aim" ? "blaster" : s === "Bow" ? "bow" : "taco"; h.push(tb("t", 32, 108, 60, P(g, 42), g === "taco" ? "Throw" : "Fire", "mus")) } if (s === "Feed") h.push(tb("e", 100, 84, 48, ic("eat", 32), "Eat")) }
  }
  return h.join("");
}
function win() {
  if (!open || !WIN[open]) return "";
  const w = WIN[open], id = w.id ? `id="${w.id}"` : "", title = open === "Pet" ? PETS[S.pet || 0].name : w.title;
  return `<div id="veil"><section class="win tray w-${w.tone}" ${id} role="dialog" aria-label="${title}" style="--w:${w.w}px;--h:${w.h ? w.h + "px" : "auto"};--ph2:${w.h ? "100%" : "auto"};--pw:${w.pw || (w.w > 800 ? "94%" : w.w > 600 ? "80%" : "66%")}"><header class="wh"><span class="hi well ${w.tone}">${ic(w.icon, 36)}</span><div><h1>${title}</h1>${w.sub ? `<div class="m sub">${w.sub}</div>` : ""}</div><span class="sp"></span>${open === "Menu" ? act("say", "Admin tools, only you see this button", "Admin", "alt") : ""}${w.purse ? `<b class="purse num">${ic("cash", 28)}$${$n(S.cash)}</b><b class="purse num">${ic("gem", 28)}${S.gems}</b>` : ""}${open !== "Menu" && open !== "Map" ? `<button class="x" data-a="open" data-v="${w.back || "Menu"}" aria-label="Back">${BACK}</button>` : ""}<button class="x" data-a="close" aria-label="Close">${X}</button></header><div class="body">${w.body()}</div></section></div>`;
}
function draw(keep) {
  const at = keep && [...G.querySelectorAll(".body,.grid,.col,.tabs")].map(e => e.scrollTop);
  G.innerHTML = hud() + win() + `<div id="toast" class="tray" role="status"></div>`;
  if (keep) { G.querySelectorAll(".body,.grid,.col,.tabs").forEach((e, i) => { e.scrollTop = at[i] || 0 }); const w = G.querySelector(".win"); if (w) w.style.animation = "none" }
  document.getElementById("dev").innerHTML = `<button class="${phone ? "" : "on"}" data-d="pc">PC</button><button class="${phone ? "on" : ""}" data-d="phone">Phone</button><i></i>${SCENES.map(s => `<button class="${s === scene ? "on" : ""}" data-s="${s}">${s}</button>`).join("")}<i></i>${["Orders", "Merchant", "Mastery", "Offline"].map(s => `<button data-w="${s}">${WIN[s].title.replace("While you were away", "Offline")}</button>`).join("")}`;
}
function fit() { const W = phone ? 844 : 1280, H = phone ? 390 : 720, bare = q.has("bare"), k = bare ? 1 : Math.min((innerWidth - 16) / W, (innerHeight - 60) / H); G.className = phone ? "phone" : ""; G.style.cssText += `;width:${W}px;height:${H}px;transform:translate(${bare ? 0 : (innerWidth - W * k) / 2}px,${bare ? 0 : Math.max(4, (innerHeight - 52 - H * k) / 2)}px) scale(${k})` }
function say(t, i) { const e = document.getElementById("toast"); e.innerHTML = (i ? ic(i, 28) : "") + t; e.classList.add("on"); clearTimeout(toastT); toastT = setTimeout(() => e.classList.remove("on"), 1800) }
const A = {
  step: () => { S.first++; if (S.first === 3) { S.first = 0; scene = "Base"; draw(); return say("Your first creature. It earns while you play") } draw() },
  take: v => { const c = PETS[v], n = Math.round(c.income * 600); S.cash += n; S.took[v] = 1; draw(); say("+$" + $n(n)) },
  open: v => { if (v === "Emotes") { open = null; draw(); return say("Opens Roblox's emote wheel", "emote") } open = v; draw() }, close: () => { open = null; draw() },
  tab: v => { const [w, t] = v.split("|"); S.tab[w] = t; delete S.pick[w]; draw(1) }, pick: v => { const [w, i] = v.split("|"); S.pick[w] = i; draw(1) }, sort: v => { S.sort = v; draw(1) }, pay: v => { S.pay = v; draw(1) }, place: v => { S.place = v; draw(1) }, snack: v => { S.snack = v; draw(1) },
  gemshop: () => { S.tab.Shop = "Gems"; open = "Shop"; draw() }, pet: v => { S.pet = +v; open = "Pet"; draw() }, slot: v => { sel = +v; scene = ["Aim", "Walk", "Feed", "Feed"][v]; draw() },
  buy: v => { const p = SHOP[S.tab.Shop || "Weapons"][1].find(x => x.id === v.split("|")[1]); if (p.cur === "rbx") return say("Opens Roblox's purchase window"); S.cash -= p.price; S.own.add(p.id); draw(1); say(p.name + " is yours", "check") },
  food: v => { const [f, n] = v.split("|"), d = FOODS.find(x => x[0] === f); S.cash -= d[2] * n; S.foods[f] += +n; draw(1); say(`${n} ${d[1]}${n > 1 ? "s" : ""} in your bag`, "check") },
  feed: v => { const c = PETS[S.pet || 0]; S.foods[v]--; c.food += v === "bread" ? 1 : 15; c.full = 100; let t = `${c.name} ate it`; if (c.food >= 100 && c.lvl < 10) { c.food -= 100; c.lvl++; t = `${c.name} is now level ${c.lvl}` } draw(1); say(t, "heart") },
  sell: v => say(`Asks first, then sells ${v}`), equip: v => say(v + " equipped", "check"), claim: v => { S.claimed.add(v); draw(1); say("Collected", "check") }, robux: () => say("Opens Roblox's purchase window"), say: v => say(v),
  gems: v => { const [n, p] = v.split("|"); if (S.gems < p) return; S.gems -= p; draw(1); say(n + " is running", "boost") }, tear: v => { const [n, p] = v.split("|"); S.tears -= p; draw(1); say(n + " placed", "check") }, deal: v => { const [i, c, p] = v.split("|"); S[c] -= p; S.claimed.add(i); draw(1); say("In your bag", "check") },
  offline: () => { S.cash += 184000; open = null; draw(); say("$184K collected", "cash") }, guide: v => { open = null; S.way = v[0].toUpperCase() + v.slice(1); draw(); say("Follow the arrow to " + v, "pin") },
  sw: v => { const [k, n] = v.split("|"); S[k][n] = S[k][n] ? 0 : 1; draw(1) },
  spin: () => { if (S.busy) return; S.busy = 1; S.spins--; const n = SPIN.length, tot = SPIN.reduce((s, x) => s + x.weight, 0); let r = Math.random() * tot, i = 0; while ((r -= SPIN[i].weight) > 0) i++; S.rot = (Math.floor((S.rot || 0) / 360) + 5) * 360 - i * 360 / n; document.getElementById("wheel").style.transform = `rotate(${S.rot}deg)`; setTimeout(() => { S.busy = 0; draw(1); say("You won " + SPIN[i].label, "gift") }, 3100) },
};
G.addEventListener("click", e => { const b = e.target.closest("[data-a]"); if (b && b.dataset.a && !b.disabled) A[b.dataset.a](b.dataset.v); else if (e.target.id === "veil") A.close() });
document.getElementById("dev").addEventListener("click", e => { const d = e.target.dataset; if (d.s) { S.first = 0; S.took = {} } if (d.d) { phone = d.d === "phone"; fit() } else if (d.s) { scene = d.s; open = null } else if (d.w) open = d.w; else return; draw() });
addEventListener("keydown", e => { if (/INPUT|TEXTAREA/.test(e.target.tagName)) return; const k = e.key.toLowerCase(); if (k === "b") open === "Menu" ? A.close() : A.open("Menu"); if (k === "m") open === "Map" ? A.close() : A.open("Map"); if (k === "escape") A.close(); if ("1234".includes(k) && !open) A.slot(+k - 1) });
if (q.has("way")) S.way = "Waterpark";
addEventListener("resize", fit); fit(); draw();
