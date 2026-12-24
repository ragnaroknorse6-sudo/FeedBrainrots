const fs=require('fs'),{execFileSync}=require('child_process');
const L=fs.readFileSync('C:/Users/Krishive/Downloads/FeedBrainrots/src/shared/Config/IslandLayout.luau','utf8');const R=n=>JSON.stringify(L.slice(L.indexOf(n)).match(/Radii = \{([^}]*)\}/)[1].split(',').map(x=>x.trim()).filter(Boolean).map(Number));
const art=fs.readFileSync('art.js','utf8').replace(/const IM=[\s\S]*?IM\[n\]=i\}/,'')+fs.readFileSync('art2.js','utf8');
let app=fs.readFileSync('app.js','utf8');const isl=app.slice(app.indexOf('function island('),app.indexOf('function things('));
const names=new Function(art+';return NAMES')();
const wrap=b=>`<html><body style="margin:0;background:transparent;overflow:hidden">${b}</body></html>`;
fs.writeFileSync('icons.html',wrap(`<div id=d></div><script>${art}
d.innerHTML=NAMES.map((n,i)=>'<svg style="position:absolute;left:'+((i%8)*128+8)+'px;top:'+((i>>3)*128+8)+'px" width=112 height=112 viewBox="0 0 48 48">'+A[n]+'</svg>').join('')</script>`));
const P=[[615,-1524],[-615,-1524],[434,-1089],[0,-2139],[-464,-1927],[-434,-1089],[434,-1958],[0,-909],[-988,1252],[-1157,828],[-2218,1252],[-1603,638],[-2038,817],[-1168,1686],[-2038,1686],[-1603,1867],[2213,1326],[1475,651],[992,1326],[2038,817],[1168,1686],[1168,817],[1485,1855],[2038,1686],[-989,-600],[-2219,-600],[-1170,-165],[-1604,-1215],[-2068,-1003],[-2038,-165],[-1170,-1034],[-1604,15],[616,2176],[447,1752],[-614,2176],[1,1562],[-434,1741],[436,2610],[-434,2610],[1,2791],[2213,-526],[1475,-1201],[992,-526],[2038,-1035],[1168,-166],[1168,-1035],[1485,3],[2038,-166]];
const map=(ox,oy)=>wrap(`<canvas id=c width=1024 height=1024 style="display:block"></canvas><script>const TAU=Math.PI*2,RB=${R('Main_World')},RA=${R('Floating_Island_A')},RI=${R('Floating_Island_B')},P=${JSON.stringify(P)};
const bear=(d,r)=>({x:-Math.sin(d*Math.PI/180)*r,z:-Math.cos(d*Math.PI/180)*r});
const ISL=[{id:'hub',x:0,z:0,R:RB,s:.48,yaw:0}];[[0,-1524,0],[-1603.2,1252,120],[1603.2,1252,240],[-1604,-600,0],[0.8,2176,120],[1603.2,-600,240]].forEach(([x,z,yaw],i)=>ISL.push({id:'a'+i,x,z,R:RB,s:1.5,arena:1,yaw}));[[-531,-300,2.8,RA,20],[540,1000,2,RI,140],[531,-300,2.8,RA,260]].forEach(([x,z,s,R,y],i)=>ISL.push({id:'s'+i,x,z,R,s,secret:1,yaw:y}));ISL.push({id:'w',x:0,z:652,R:RB,s:.62,water:1,yaw:0});
const PADS=[{from:'hub',x:0,z:-185},{from:'hub',x:-160,z:92},{from:'hub',x:160,z:92},{from:'hub',x:-184,z:4},{from:'hub',x:0,z:184},{from:'hub',x:184,z:4},{from:'w',x:-40,z:394}];
ISL.forEach(I=>{const p=new Path2D(),t=-I.yaw*Math.PI/180;I.R.forEach((r,k)=>{const a=-k*TAU/72+t;p[k?'lineTo':'moveTo'](Math.cos(a)*r*I.s,Math.sin(a)*r*I.s)});p.closePath();I.p=p});
${isl}
const x=c.getContext('2d');const K=2048/5600;x.setTransform(K,0,0,K,-${ox}+1024,-${oy}+1024-326*K);
x.lineJoin='round';ISL.forEach(I=>{if(I.arena){const A=I;island2(x,I)}else island(x,I,1)});
function island2(c,I){const q={...I,arena:0};island(c,q,1);c.save();c.translate(I.x,I.z);c.strokeStyle='#efdcb4';c.lineCap='round';c.lineWidth=30;c.beginPath();c.arc(0,0,520,0,TAU);c.stroke();P.forEach(p=>{const dx=p[0]-I.x,dz=p[1]-I.z,d=Math.hypot(dx,dz);if(d>700)return;c.beginPath();c.moveTo(dx/d*90,dz/d*90);c.lineTo(dx,dz);c.stroke()});c.fillStyle='#efdcb4';c.beginPath();c.arc(0,0,96,0,TAU);c.fill();c.fillStyle='#f8ecd0';c.beginPath();c.arc(0,0,66,0,TAU);c.fill();c.restore()}
P.forEach(p=>{x.save();x.translate(...p);x.fillStyle='#d3c4a4';x.beginPath();x.roundRect(-60,-50,120,120,24);x.fill();x.fillStyle='#fbf2de';x.beginPath();x.roundRect(-60,-60,120,120,24);x.fill();x.restore()});
PADS.forEach(p=>{x.fillStyle='#48a9cf';x.beginPath();x.arc(p.x,p.z+4,24,0,TAU);x.fill();x.fillStyle='#8fd9f2';x.beginPath();x.arc(p.x,p.z,24,0,TAU);x.fill();x.strokeStyle='#fffaf0';x.lineWidth=6;x.beginPath();x.moveTo(p.x-9,p.z+5);x.lineTo(p.x,p.z-6);x.lineTo(p.x+9,p.z+5);x.stroke()});
</script>`);
fs.mkdirSync('out',{recursive:true});const shot=(html,out,s=1024)=>execFileSync('C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe',['--headless=new','--disable-gpu','--hide-scrollbars','--default-background-color=00000000','--virtual-time-budget=2000','--user-data-dir='+process.cwd().replace(/\\/g,'/')+'/edge',`--window-size=${s},${s}`,'--screenshot='+process.cwd()+'\\out\\'+out,'file:///'+process.cwd().replace(/\\/g,'/')+'/'+html],{stdio:'ignore'});
shot('icons.html','icons.png');[[0,0],[1024,0],[0,1024],[1024,1024]].forEach(([a,b],i)=>{fs.writeFileSync('m.html',map(a,b));shot('m.html',`map${i+1}.png`)});
fs.writeFileSync('dot.html',wrap(`<script>${art}document.body.innerHTML='<svg style="display:block" width=512 height=512 viewBox="0 0 48 48">'+A.dot+'</svg>'</script>`));shot('dot.html','dot.png',512);
fs.writeFileSync('names.json',JSON.stringify(names));console.log(names.length,names.map((n,i)=>i+n).join(' '));
