// Draws arrow_tex.png for build_arrow.py: left half the painted face, right half
// flat colours for the sides (top to bottom: side, bright rim, tail).
const fs = require("fs"), path = require("path"), { execFileSync } = require("child_process");
const face = `<rect width="512" height="512" fill="#ffc81e"/>
<path d="M256 0 L512 0 L512 512 L286 512 L286 214 L256 30 Z" fill="#ff8a1c"/>
<path d="M352 150 L512 282 L352 282 L352 512 L322 512 L322 236 L398 236 Z" fill="#f4511e"/>
<path d="M250 30 L40 262 L112 262 L262 92 Z" fill="#fff6b0"/><path d="M140 262 L196 262 L196 512 L140 512 Z" fill="#fff6b0"/>
<path d="M236 116 L150 208" stroke="#fff" stroke-width="16" stroke-linecap="round"/><circle cx="128" cy="232" r="8" fill="#fff"/>
<path d="M216 290 L216 372" stroke="#fff" stroke-width="13" stroke-linecap="round"/><circle cx="216" cy="400" r="6.5" fill="#fff"/>`;
const html = `<body style="margin:0"><svg width="1024" height="512">${face}
<rect x="512" width="512" height="171" fill="#e0481a"/><rect x="512" y="171" width="512" height="171" fill="#ffe680"/><rect x="512" y="342" width="512" height="170" fill="#e0481a"/></svg>`;
const f = path.join(__dirname, "_t.html"); fs.writeFileSync(f, html);
execFileSync("C:/Program Files/Google/Chrome/Application/chrome.exe", ["--headless=new", "--disable-gpu", "--hide-scrollbars", "--window-size=1024,512", `--screenshot=${path.join(__dirname, "arrow_tex.png")}`, "file:///" + f.replace(/\\/g, "/")], { stdio: "ignore" });
fs.unlinkSync(f);
