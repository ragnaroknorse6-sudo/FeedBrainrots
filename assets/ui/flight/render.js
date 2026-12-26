// Draws the parachute buttons' icons in the style of the icon sheet and renders
// them with Chrome: node render.js. Upload them, then put the ids in
// Config.Pictures.Items (chute, glide).
const fs = require("fs"), path = require("path"), { execFileSync } = require("child_process");
const CHROME = "C:/Program Files/Google/Chrome/Application/chrome.exe";
const INK = "#2e1a52";
const dome = "M28 122 A100 94 0 0 1 228 122 Q211 104 194 122 Q161 100 128 122 Q95 100 62 122 Q45 104 28 122 Z";
const cords = "M30 124 L112 196 M64 124 L120 192 M192 124 L136 192 M226 124 L144 196";
const wing = "M128 44 L236 128 Q206 124 186 140 Q160 122 128 140 Q96 122 70 140 Q50 124 20 128 Z";
const outline = (d, w) => `<path d="${d}" fill="${INK}" stroke="${INK}" stroke-width="${w}" stroke-linejoin="round" stroke-linecap="round"/>`;
const shine = `<linearGradient id="s" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#fff" stop-opacity=".35"/><stop offset=".5" stop-color="#fff" stop-opacity="0"/><stop offset="1" stop-color="${INK}" stop-opacity=".3"/></linearGradient>`;
const art = {
  chute: `<defs>${shine}<clipPath id="c"><path d="${dome}"/></clipPath></defs>
    ${outline(dome, 26)}<path d="${cords}" stroke="${INK}" stroke-width="20" stroke-linecap="round" fill="none"/>
    <rect x="98" y="184" width="60" height="54" rx="14" fill="${INK}"/>
    <path d="${cords}" stroke="#e9e2ff" stroke-width="6" stroke-linecap="round" fill="none"/>
    <g clip-path="url(#c)"><rect width="256" height="140" fill="#ff4a5e"/>
      <path d="M62 126 Q66 40 128 24 Q190 40 194 126 Z" fill="#ffd34d"/><path d="M100 126 Q104 50 128 24 Q152 50 156 126 Z" fill="#35b6ff"/>
      <rect width="256" height="140" fill="url(#s)"/></g>
    <path d="M50 92 Q62 58 92 44" stroke="#fff" stroke-width="10" stroke-linecap="round" fill="none" opacity=".9"/>
    <rect x="107" y="193" width="42" height="36" rx="8" fill="#ff9d2e"/><rect x="107" y="193" width="42" height="13" rx="6" fill="#ffc766"/>`,
  glide: `<defs>${shine}<clipPath id="g"><path d="${wing}"/></clipPath></defs>
    ${outline(wing, 26)}
    <g clip-path="url(#g)"><rect width="256" height="160" fill="#35b6ff"/>
      <path d="M128 44 L70 140 L186 140 Z" fill="#8ce0ff"/><path d="M128 44 L128 150 L250 150 L236 128 Z" fill="#1c6fe0" opacity=".45"/>
      <rect y="40" width="256" height="104" fill="url(#s)"/></g>
    <path d="M108 74 L64 108" stroke="#fff" stroke-width="10" stroke-linecap="round" opacity=".9"/>
    ${["M52 176 H150", "M96 204 H204", "M68 232 H132"].map(d => `<path d="${d}" stroke="${INK}" stroke-width="24" stroke-linecap="round"/><path d="${d}" stroke="#ffe27a" stroke-width="10" stroke-linecap="round"/>`).join("")}`,
};
const shoot = (html, out, size, clear) => {
  const file = path.join(__dirname, "_t.html");
  fs.writeFileSync(file, html);
  execFileSync(CHROME, ["--headless=new", "--disable-gpu", "--hide-scrollbars", ...(clear ? ["--default-background-color=00000000"] : []), `--window-size=${size}`, `--screenshot=${out}`, "file:///" + file.replace(/\\/g, "/")], { stdio: "ignore", timeout: 40000 });
  fs.unlinkSync(file);
};
const svg = (k, s) => `<svg width="${s}" height="${s}" viewBox="0 0 256 256">${art[k]}</svg>`;
for (const k in art) shoot(`<body style="margin:0">${svg(k, 256)}`, path.join(__dirname, k + ".png"), "256,256", true);
if (process.argv[2]) shoot(`<body style="margin:0;background:#363279">${Object.keys(art).map(k => svg(k, 240) + svg(k, 48)).join("")}`, process.argv[2], "620,250");
