// Screenshots for checking: node shots.js outDir "d=pc&s=Walk" "d=phone&w=Shop" ...
const { execFile } = require("child_process"), path = require("path"), os = require("os");
const [out, ...qs] = process.argv.slice(2);
Promise.all(qs.map((q, i) => new Promise(r => execFile("C:/Program Files/Google/Chrome/Application/chrome.exe", ["--headless=new", "--disable-gpu", "--hide-scrollbars", `--user-data-dir=${path.join(os.tmpdir(), "godmode" + i)}`, "--window-size=" + (q.includes("phone") ? "844,442" : "1280,772"), "--virtual-time-budget=2100", `--screenshot=${path.join(out, i + ".png")}`, `file:///${__dirname.replace(/\\/g, "/")}/godmode.html?bare&${q}`], { timeout: 60000 }, e => { console.log(i, q, e ? "failed" : "ok"); r() }))));
