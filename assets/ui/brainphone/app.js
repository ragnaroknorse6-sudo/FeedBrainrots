// Draws the HUD, runs the clicks. #dev, under the game, only drives the preview.
const G = document.getElementById("game"), q = new URLSearchParams(location.search);
let phone = q.get("d") === "phone", scene = q.get("s") || "Base", open = q.get("w"), sel = 0, toastT;
const SCENES = ["First minute", "Base", "Walk", "Aim", "Bow", "Feed", "Jetpack", "Carry", "Raid", "Boss", "Parachute"];
const X = `<svg viewBox="0 0 20 20" aria-hidden="true"><path d="M4 4l12 12M16 4L4 16"/></svg>`, BACK = `<svg viewBox="0 0 20 20" aria-hidden="true"><path d="M12 3L5 10l7 7"/></svg>`;
G.style.backgroundImage = `url(${IMG.world})`;
const ME = `<svg class="me" style="left:50%;top:50%" viewBox="0 0 20 20" aria-hidden="true"><path d="M10 1l7 17-7-4-7 4z" fill="#cb3a24" stroke="#fff" stroke-width="2" stroke-linejoin="round"/></svg>`;
const HOME = ["Snacks", "Bag", "Index", "Trips", "Gifts", "Daily", "Spin", "Rebirth", "Speed", "Defend", "Ranks", "Friends", "Emotes", "Settings", "Offer"], DOCK = ["Shop", "Creatures", "Quests", "Map"], BADGE = { Quests: 2, Gifts: 1, Daily: 1, Spin: 2, Trips: 1 };
S.first = +(q.get("first") || 0); S.took = {};
const icon = (n, z) => `<button class="ap" style="--ac:${APP[n][1]}" data-a="open" data-v="${n}"><span class="q">${ic(APP[n][0], z)}${BADGE[n] ? `<span class="note">${BADGE[n]}</span>` : ""}</span><span>${n}</span></button>`;
const nt = (app, t, m, v, end = "", a = "open", d = app) => `<button class="nt press" style="--ac:${APP[app][1]}" data-a="${a}" data-v="${d}"><span class="q">${ic(APP[app][0], 36)}</span><span><span class="kv num"><b>${t}</b></span><span class="m num" style="font-size:14px">${m}</span>${v != null ? bar(v, "blue") : ""}</span>${end}</button>`;
function creature(i, x, y, z) { const c = PETS[i]; return `<div class="say" style="left:${x}%;top:${y}%"><div class="bub"><b>${c.name}</b><div class="num">${S.took[i] ? `$${$n(c.income * (1 + c.lvl / 4))} a second` : `<button data-a="take" data-v="${i}">Collect $${$n(c.income * 600)}</button>`}</div></div><img alt="" width="${z}" height="${z}" src="${IMG[c.model]}"></div>` }
function hud() {
  const s = scene, air = s === "Parachute", raid = s === "Raid", first = s === "First minute", show = S.hud, h = [], ban = [];
  sel = { Aim: 0, Bow: 0, Feed: 2, Boss: 2, "First minute": 0 }[s] ?? sel;
  const hp = raid ? 22 : 100;
  if (raid) h.push(`<div id="edge"></div>`);
  if (s === "Base") h.push(...(phone ? [creature(4, 33, 78, 64), creature(3, 54, 70, 64), creature(2, 74, 72, 64)] : [creature(4, 26, 74, 128), creature(3, 46, 62, 112), creature(2, 66, 78, 128)]));
  if (first) { const f = [["Pop the bubble", "It has an egg inside", phone ? "Tap it" : "Click it"], ["Carry the egg home", "Your base is 40 studs away", "Carry it"], ["Your egg is ready", "See who is inside", "Open it"]][S.first]; ban.push(nt("Quests", f[0], f[1], null, "", "step")); h.push(`<button class="press" id="pop" data-a="step">${S.first ? egg("").replace('height="92"', `height="${phone ? 84 : 128}"`) : ic("bub", phone ? 96 : 144)}<span class="bub" style="order:-1"><b>${f[2]}</b></span></button>`) }
  else if (raid) ban.push(`<div class="nt call"><span class="av Common">${pic(PETS[1].model)}</span><div><b>skyfall22 is taking ${PETS[1].name}</b><div class="m num">0:18 left to stop them</div></div><div class="kv">${act("say", "They got away with it", "Ignore", "no")}${act("guide", "the raider", "Stop them")}</div></div>`);
  else if (s === "Boss") ban.push(nt("Snacks", "Boss Brainrot is hungry", "640 of 1,000, you fed 164", 64));
  else if (air) ban.push(nt("Map", "Land at the Waterpark", "340 studs", null));
  else if (s === "Carry") ban.push(nt("Creatures", "Your base is full", "5 more slots, forever", null, `<span class="btn rbx">R$ 179</span>`, "robux", ""));
  else if (show.Quests) ban.push(!S.claimed.has("q1") && !["Aim", "Bow"].includes(s) ? nt("Quests", "Feed 5 Tacos, done", "5 min of income", null, `<span class="btn">Claim</span>`, "claim", "q1") : nt("Quests", "Pop 20 bubbles", "13 of 20", 65));
  if (!raid && !first && S.way) ban.push(nt("Map", S.way, "Follow the arrow", null, `<svg width="28" height="28" viewBox="0 0 20 20" aria-hidden="true"><path d="M10 1l7 17-7-4-7 4z" fill="#1f6fd6" transform="rotate(35 10 10)"/></svg>`));
  if (!(open && phone)) h.push(`<div id="ban">${ban.join("")}</div>`);
  if (show.Map && !first) h.push(`<button id="mini" class="press" data-a="open" data-v="Map" aria-label="Open the map"><span class="sea"><span class="isl">${[1, 2, 3, 4].map(i => pic("map" + i)).join("")}</span>${ME.replace("#cb3a24", "#d9342b")}</span></button>`);
  const p = (i, t, c = "", a = "") => `<${a ? "button" : "div"} class="pill num ${c}" ${a}>${ic(i, 26)}${t}</${a ? "button" : "div"}>`, w = [p("cash", `<span class="big">$${$n(first ? 0 : S.cash)}</span>${first ? "" : "<em>+1.24K/s</em>"}`, "c", 'data-a="open" data-v="Shop"')];
  if (!first) { w.push(`<div class="rw">${p("gem", S.gems, "", 'data-a="gemshop" aria-label="Gems, get more"')}${show["Tear Tokens"] ? p("tear", S.tears, "hide") : ""}${show.Speed ? p("speed", 24, "hide") : ""}</div>`); if (["Base", "Walk", "Aim", "Bow"].includes(s)) w.push(`<div class="rw hide">${show.Boosts ? p("boost", "2x 8:20", "s") : ""}${show["Next bubbles"] ? p("bub", "0:38", "s") : ""}</div><div class="rw hide">${show["Event timer"] ? p("clock", "Lucky Bubbles 2:14", "s") : ""}${show["Pop luck"] ? p("star", "1.4x", "s") : ""}</div>`) }
  h.push(`<div id="wal" ${first || !show.Map ? `style="left:${phone ? 12 : 16}px"` : ""}>${w.join("")}</div>`);
  if (!open && !first) h.push(`<button id="dockb" data-a="open" data-v="Menu" aria-label="Open the phone, 7 new"><span class="sm">${["Shop", "Creatures", "Quests", "Map", "Spin", "Bag"].slice(0, phone ? 4 : 6).map(n => `<i class="z" style="--ac:${APP[n][1]}">${ic(APP[n][0], 32)}</i>`).join("")}</span><span class="note">7</span></button>`);
  if (!air && !(open && phone)) h.push(`<div id="low">${s === "Carry" ? `<div id="caps">${["Common", "Rare", "", ""].map(r => `<div class="${r}">${r ? egg("") : ""}</div>`).join("")}</div>` : ""}<div class="two">${bar(hp, "red").replace("</i>", `</i><span class="num">${hp} HP</span>`)}${bar(first ? 0 : 58, "blue").replace("</i>", `</i><span class="num">Level ${first ? 1 : S.lv}</span>`)}</div><div id="bar">${[[s === "Bow" ? "bow" : "blaster"], ...(first ? [] : [["hammer"], ["taco", S.foods.taco], ["ice", S.foods.ice]])].map(([i, n], k) => `<button class="sl ${k === sel ? "on" : ""}" data-a="slot" data-v="${k}" aria-label="${i}">${art(i, 44)}<span class="k">${k + 1}</span>${n != null ? `<span class="c num">${n}</span>` : ""}</button>`).join("")}</div></div>`);
  if (s === "Aim") h.push(`<svg id="cross" viewBox="0 0 76 76" aria-hidden="true"><g fill="none" stroke="#fff" stroke-width="2.5" stroke-linecap="round"><path d="M38 28v5M38 43v5M28 38h5M43 38h5"/></g>${Array.from({ length: 8 }, (_, i) => { const a = (i - 3.5) * 17 * Math.PI / 180; return `<circle cx="${38 + 24 * Math.sin(a)}" cy="${38 + 24 * Math.cos(a)}" r="2.6" fill="${i < 5 ? "#ffd34d" : "rgba(29,36,51,.65)"}"/>` }).join("")}</svg>`);
  if (s === "Bow") h.push(`<svg id="cross" viewBox="0 0 76 76" role="img" aria-label="Bow drawn 70%"><circle cx="38" cy="38" r="2" fill="#fff"/><g fill="none" stroke-width="5" stroke-linecap="round"><path d="M14 38a24 24 0 0 0 48 0" stroke="rgba(29,36,51,.6)"/><path d="M14 38a24 24 0 0 0 48 0" stroke="#ffd34d" pathLength="100" stroke-dasharray="70 100"/></g></svg>`);
  if (s === "Feed") { const c = PETS[1]; h.push(`<div class="say" style="left:46%;top:${phone ? 66 : 64}%"><div class="bub"><b>${c.name}, level ${c.lvl}</b><div style="color:#b3261e;font-weight:700">Hungry, throw it food</div></div><img alt="" width="132" height="132" src="${IMG[c.model]}"></div>`) }
  if (s === "Jetpack") h.push(`<div id="fuel">${pic("jet")}<div class="seg" role="img" aria-label="Fuel ${S.fuel * 10}%">${Array.from({ length: 10 }, (_, i) => `<i style="${i < S.fuel ? `background:var(--${S.fuel < 3 ? "red" : S.fuel < 6 ? "mus" : "leaf"})` : ""}"></i>`).join("")}</div></div>`);
  if (show["My plot"] && s === "Walk" && !phone && !open) h.push(`<div style="position:absolute;right:24px;top:24px;display:flex;gap:6px">${PETS.slice(0, 4).map((c, i) => `<button class="av ${c.rarity}" style="box-shadow:0 0 0 3px ${c.full ? "#fff" : "var(--red)"}" data-a="pet" data-v="${i}" aria-label="${c.name}, ${c.full ? "full" : "hungry"}">${art(c.model, 44)}</button>`).join("")}</div>`);
  if (phone) {
    h.push(`<div id="stick"><i></i></div>`);
    if (!open) { const tb = (r, b, z, inner, label, tone = "") => `<button class="tb press ${tone}" style="right:${r}px;bottom:${b}px;width:${z}px;height:${z}px" data-a="say" data-v="${label}" aria-label="${label}">${inner}</button>`, P = (n, z) => `<img alt="" width="${z}" height="${z}" src="${IMG[n]}">`, up = `<svg width="30" height="30" viewBox="0 0 30 30"><path d="M15 25V7M7 14l8-8 8 8" fill="none" stroke="#1d2433" stroke-width="4" stroke-linecap="round" stroke-linejoin="round"/></svg>`;
      if (air) h.push(tb(28, 28, 68, P("chute", 46), "Parachute"), tb(108, 28, 52, P("glide", 36), "Glide"));
      else { h.push(tb(28, 28, 68, up, "Jump")); if (!first) h.push(tb(108, 24, 48, ic("dash", 32), "Dash")); if (s === "Jetpack") h.push(tb(32, 108, 60, P("jet", 42), "Jetpack")); if (["Aim", "Bow", "Boss", "Feed"].includes(s)) { const g = s === "Aim" ? "blaster" : s === "Bow" ? "bow" : "taco"; h.push(tb(32, 108, 60, P(g, 42), g === "taco" ? "Throw" : "Fire", "hot")) } if (s === "Feed") h.push(tb(100, 84, 48, ic("eat", 32), "Eat")) } }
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
  if (keep) { G.querySelectorAll(".sc,.chips").forEach((e, i) => { e[e.className === "chips" ? "scrollLeft" : "scrollTop"] = at[i] || 0 }); const w = G.querySelector("#ph"); if (w) w.style.animation = "none" }
  document.getElementById("dev").innerHTML = `<button class="${phone ? "" : "on"}" data-d="pc">PC</button><button class="${phone ? "on" : ""}" data-d="phone">Phone</button><i></i>${SCENES.map(s => `<button class="${s === scene ? "on" : ""}" data-s="${s}">${s}</button>`).join("")}<i></i>${["Orders", "Merchant", "Mastery", "Offline"].map(s => `<button data-w="${s}">${(s === "Mastery" ? "Skills" : s)}</button>`).join("")}`;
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
G.addEventListener("click", e => { const b = e.target.closest("[data-a]"); if (b && b.dataset.a && !b.disabled) A[b.dataset.a](b.dataset.v); });
document.getElementById("dev").addEventListener("click", e => { const d = e.target.dataset; if (d.s) { S.first = 0; S.took = {} } if (d.d) { phone = d.d === "phone"; fit() } else if (d.s) { scene = d.s; open = null } else if (d.w) open = d.w; else return; draw() });
addEventListener("keydown", e => { if (/INPUT|TEXTAREA/.test(e.target.tagName)) return; const k = e.key.toLowerCase(); if (k === "b") open === "Menu" ? A.close() : A.open("Menu"); if (k === "m") open === "Map" ? A.close() : A.open("Map"); if (k === "escape") A.close(); if ("1234".includes(k) && !open) A.slot(+k - 1) });
if (q.has("way")) S.way = "Waterpark";
addEventListener("resize", fit); fit(); draw();
