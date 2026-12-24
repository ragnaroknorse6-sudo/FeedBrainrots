// Draws the anime arrow and map pin (UI/Pointer) as SVG and renders them with
// Chrome: node render.js. Then upload the PNGs and put the ids in
// Config.Map.Pointer.Images and Config.Pictures.Items.pin.
const fs = require("fs"), path = require("path"), { execFileSync } = require("child_process");
const CHROME = "C:/Program Files/Google/Chrome/Application/chrome.exe";
const INK = "#1c1446";
const ARROW = "M256 52 L446 250 L344 250 L344 442 L168 442 L168 250 L66 250 Z";
const round = (d, fill, w) => `<path d="${d}" fill="${fill}" stroke="${fill}" stroke-width="${w}" stroke-linejoin="round"/>`;
const art = {
  arrow: `<defs><clipPath id="c"><path d="${ARROW}"/></clipPath></defs>
    ${round(ARROW, INK, 62)}${round(ARROW, "#ffc81e", 22)}
    <g clip-path="url(#c)">
      <path d="M256 30 L500 270 L350 270 L350 460 L286 460 L286 214 Z" fill="#ff8a1c"/>
      <path d="M352 150 L500 270 L352 270 L352 460 L322 460 L322 236 L398 236 Z" fill="#f4511e"/>
      <path d="M250 52 L62 252 L112 252 L262 92 Z" fill="#fff6b0"/>
      <path d="M168 262 L196 262 L196 442 L168 442 Z" fill="#fff6b0"/>
    </g>
    <path d="M236 116 L150 208" stroke="#fff" stroke-width="16" stroke-linecap="round"/>
    <circle cx="128" cy="232" r="8" fill="#fff"/>
    <path d="M216 290 L216 372" stroke="#fff" stroke-width="13" stroke-linecap="round"/><circle cx="216" cy="400" r="6.5" fill="#fff"/>
    <path d="M168 442 L344 442" stroke="#27b4ff" stroke-width="22" stroke-linecap="round"/>`,
  arrowSide: `${round(ARROW, INK, 62)}${round(ARROW, "#c43a12", 26)}`,
  streaks: `<g stroke-linecap="round" fill="none">
    <path d="M256 40 L256 330" stroke="#fff" stroke-width="26"/><path d="M256 380 L256 440" stroke="#7fe3ff" stroke-width="18"/>
    <path d="M150 110 L150 300" stroke="#4fd0ff" stroke-width="20"/><path d="M150 350 L150 384" stroke="#4fd0ff" stroke-width="14"/>
    <path d="M362 110 L362 300" stroke="#4fd0ff" stroke-width="20"/><path d="M362 350 L362 384" stroke="#4fd0ff" stroke-width="14"/></g>`,
  pin: (() => {
    const d = "M256 474 C226 404 96 318 96 196 A160 160 0 0 1 416 196 C416 318 286 404 256 474 Z";
    return `<defs><clipPath id="p"><path d="${d}"/></clipPath></defs>
    ${round(d, "#35c3ff", 68)}${round(d, INK, 48)}<path d="${d}" fill="#ff2f4a"/>
    <g clip-path="url(#p)">
      <path d="M330 20 C420 160 372 300 236 480 L460 480 L460 20 Z" fill="#c9123f"/>
      <path d="M60 380 L460 380 L460 520 L60 520 Z" fill="#1f8dff"/><path d="M262 380 L460 380 L460 520 L250 520 Z" fill="#1259d6"/>
      <path d="M60 372 L460 372" stroke="${INK}" stroke-width="12"/>
    </g>
    <circle cx="256" cy="196" r="82" fill="${INK}"/><circle cx="256" cy="196" r="68" fill="#2aa8ff"/>
    <path d="M256 128 A68 68 0 0 1 256 264 A92 92 0 0 0 256 128 Z" fill="#1259d6"/>
    <circle cx="256" cy="196" r="36" fill="#fff"/>
    <path d="M126 196 A130 130 0 0 1 208 75" stroke="#fff" stroke-width="20" stroke-linecap="round" fill="none"/>
    <circle cx="134" cy="238" r="10" fill="#fff"/>`;
  })(),
  ring: `<ellipse cx="256" cy="256" rx="220" ry="92" fill="none" stroke="${INK}" stroke-width="42"/><ellipse cx="256" cy="256" rx="220" ry="92" fill="none" stroke="#35c3ff" stroke-width="24"/><path d="M60 214 A220 92 0 0 1 210 168" stroke="#fff" stroke-width="12" fill="none" stroke-linecap="round"/>`,
};
const shoot = (html, out, size) => {
  const file = path.join(__dirname, "_t.html");
  fs.writeFileSync(file, html);
  execFileSync(CHROME, ["--headless=new", "--disable-gpu", "--hide-scrollbars", "--default-background-color=00000000", `--window-size=${size}`, `--screenshot=${path.join(__dirname, out)}`, "file:///" + file.replace(/\\/g, "/")], { stdio: "ignore" });
  fs.unlinkSync(file);
};
const svg = (k, s) => `<svg width="${s}" height="${s}" viewBox="0 0 512 512">${art[k]}</svg>`;
for (const k in art) shoot(`<body style="margin:0">${svg(k, 512)}`, k + ".png", "512,512");
if (process.argv[2]) shoot(`<body style="margin:0;background:#7ec46a">${Object.keys(art).map(k => svg(k, 256)).join("")}<br>${["arrow", "pin"].map(k => svg(k, 48) + svg(k, 24)).join(" ")}`, "sheet.png", "1300,340");
