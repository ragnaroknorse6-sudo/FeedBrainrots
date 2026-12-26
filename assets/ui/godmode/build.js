// Builds the god mode UI preview (draft 5) into one file: node build.js, then open godmode.html.
// Preview only: nothing here is synced into the game. Names and prices are
// read from src/shared/Config so they cannot drift.
const fs = require("fs"), path = require("path"), { execFileSync } = require("child_process");
const ROOT = path.join(__dirname, "../../.."), CFG = path.join(ROOT, "src/shared/Config");
const CHROME = "C:/Program Files/Google/Chrome/Application/chrome.exe";
const read = f => fs.readFileSync(path.join(CFG, f + ".luau"), "utf8");
const num = s => Number(s.replace(/_/g, ""));
const uri = (f, type) => `data:${type};base64,${fs.readFileSync(f).toString("base64")}`;

const creatures = [...read("Creatures").matchAll(/displayName = "([^"]+)",\s*rarity = "(\w+)",([\s\S]*?)\n\t\}/g)].map(m => ({
  name: m[1], rarity: m[2],
  price: num((m[3].match(/\n\s*price = ([\d_]+)/) || [0, "0"])[1]),
  income: num((m[3].match(/baseIncome = ([\d_]+)/) || [0, "0"])[1]),
  model: (m[3].match(/modelName = "(\w+)"/) || [])[1],
}));
const spin = [...read("Spin").matchAll(/label = "([^"]+)",\s*weight = ([\d.]+)/g)].map(m => ({ label: m[1].replace("!", ""), weight: +m[2] }));
const cache = path.join(__dirname, ".cache"); fs.mkdirSync(cache, { recursive: true });
// Shrinks a picture once, with Chrome, so the preview stays small.
function small(file, size, key) {
  const out = path.join(cache, key + ".webp");
  if (!fs.existsSync(out)) {
    const html = path.join(cache, "_.html");
    fs.writeFileSync(html, `<canvas id=c></canvas><pre id=o></pre><script>const i=new Image();i.onload=()=>{const k=Math.min(1,${size}/Math.max(i.width,i.height));c.width=i.width*k;c.height=i.height*k;const g=c.getContext('2d');g.imageSmoothingQuality='high';g.drawImage(i,0,0,c.width,c.height);o.textContent='@@'+c.toDataURL('image/webp',.86)+'@@'};i.src='${uri(file, file.endsWith("jpg") ? "image/jpeg" : "image/png")}'</script>`);
    const dom = execFileSync(CHROME, ["--headless=new", "--disable-gpu", "--virtual-time-budget=4000", "--dump-dom", "file:///" + html.replace(/\\/g, "/")], { maxBuffer: 1 << 28, stdio: ["ignore", "pipe", "ignore"] }).toString();
    fs.writeFileSync(out, Buffer.from(dom.split("@@").find(s => s.startsWith("data:image/webp")).split(",")[1], "base64"));
  }
  return uri(out, "image/webp");
}
const img = {};
const pics = path.join(ROOT, "assets/ui/pictures");
for (const f of fs.readdirSync(pics)) if (f.endsWith(".png") && f !== "icons_big.png") img[f.slice(0, -4)] = small(path.join(pics, f), 256, f.slice(0, -4));
for (const f of fs.readdirSync(pics + "/creatures")) img[f.slice(0, -4)] = small(path.join(pics, "creatures", f), 256, f.slice(0, -4));
for (const f of ["chute", "glide"]) img[f] = small(path.join(ROOT, `assets/ui/flight/${f}.png`), 160, f);
for (let i = 1; i < 5; i++) img["map" + i] = small(path.join(ROOT, `assets/ui/calm/map${i}.png`), 640, "map" + i);
img.world = small(path.join(__dirname, "world.jpg"), 1600, "world");
const versions = path.join(process.env.LOCALAPPDATA, "Roblox/Versions");
const fonts = fs.readdirSync(versions).map(v => path.join(versions, v, "content/fonts")).filter(d => fs.existsSync(d + "/LuckiestGuy-Regular.ttf")).pop();
const face = (name, file, weight) => `@font-face{font-family:${name};font-weight:${weight};src:url(${uri(path.join(fonts, file), "font/ttf")})}`;
const css = [face("Head", "LuckiestGuy-Regular.ttf", 400), face("Builder", "BuilderSans-Medium.otf", 500), face("Builder", "BuilderSans-Bold.otf", 700)].join("\n")
  + `\n:root{--sheet:url(${small(path.join(ROOT, "assets/ui/calm/icons.png"), 1024, "sheet")})}\n` + ["base.css", "gold.css", "max.css"].map(f => fs.readFileSync(path.join(__dirname, f), "utf8")).join("\n");
const names = JSON.parse(fs.readFileSync(path.join(ROOT, "assets/ui/calm/names.json"), "utf8"));
const page = `<!DOCTYPE html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Feed a Brainrot, god mode UI</title><style>${css}</style></head><body>
<div id="game"></div><nav id="dev" aria-label="Preview controls"></nav>
<script>const IMG=${JSON.stringify(img)},NAMES=${JSON.stringify(names)},CREATURES=${JSON.stringify(creatures)},SPIN=${JSON.stringify(spin)};
${fs.readFileSync(path.join(__dirname, "data.js"), "utf8")}
${fs.readFileSync(path.join(__dirname, "apps.js"), "utf8")}
${fs.readFileSync(path.join(__dirname, "fx.js"), "utf8")}
${fs.readFileSync(path.join(__dirname, "app.js"), "utf8")}
${fs.readFileSync(path.join(__dirname, "max.js"), "utf8")}</script></body></html>`;
fs.writeFileSync(path.join(__dirname, "godmode.html"), page);
console.log("godmode.html", (page.length / 1e6).toFixed(1) + " MB", creatures.length + " creatures", spin.length + " wheel slices", creatures.filter(c => img[c.model]).length + " with pictures");
