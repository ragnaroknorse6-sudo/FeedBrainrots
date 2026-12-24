// Draws the meter sheet (scope, shot arc, fuel tube, flame, dots): out2/meters.png
const fs=require('fs'),{execFileSync}=require('child_process');const W=process.cwd().replace(/\\/g,'/');
const N='#4a2a1c',P=(a,r=204.8,c=256)=>{const t=a*Math.PI/180;return (c+r*Math.cos(t)).toFixed(1)+' '+(c+r*Math.sin(t)).toFixed(1)};
const arc=`M${P(145)}A204.8 204.8 0 0 0 ${P(35)}`,tube='M80 56Q196 256 60 456';
const st=(d,w,c,o=1)=>`<path d="${d}" fill="none" stroke="${c}" stroke-width="${w}" stroke-opacity="${o}" stroke-linecap="round"/>`;
const ring=(w,c,o)=>`<g fill="none" stroke="${c}" stroke-opacity="${o}" stroke-width="${w}" stroke-linecap="round"><circle cx="256" cy="256" r="186"/><circle cx="256" cy="256" r="92"/>${[0,90,180,270].map(a=>`<g transform="rotate(${a} 256 256)"><path d="M256 34V122M256 186V214"/></g>`).join('')}${[45,135,225,315].map(a=>`<path transform="rotate(${a} 256 256)" d="M256 70V92"/>`).join('')}</g>`;
const dot=(x,a,b,h)=>`<g transform="translate(${x} 512)"><circle cx="64" cy="64" r="50" fill="${a}" stroke="${N}" stroke-width="9"/><circle cx="64" cy="64" r="42" fill="none" stroke="${b}" stroke-width="8"/>${h?'<ellipse cx="50" cy="44" rx="17" ry="11" fill="#fff" transform="rotate(-30 50 44)"/>':''}</g>`;
const svg=`<svg style="display:block" width="1024" height="1024" viewBox="0 0 1024 1024"><defs><linearGradient id="g" x1="0" x2="1"><stop offset="0" stop-color="#fff"/><stop offset="1" stop-color="#cfd6de"/></linearGradient><linearGradient id="f" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#ff7a1e"/><stop offset="1" stop-color="#ffc52e"/></linearGradient></defs>
${ring(20,'#12324a',.45)}${ring(9,'#fff',1)}
<g transform="translate(512 0)">${st(arc,62,N)}${st(arc,52,'#fff7e6')}${st(arc,42,'#23536e')}</g>
<g transform="translate(0 512)">${st(tube,84,N)}${st(tube,72,'#fff7e6')}${st(tube,52,'#23536e')}</g>
<g transform="translate(256 512)">${st(tube,44,'#fff')}<g transform="translate(9 0)">${st(tube,24,'#d3dae2')}</g><g transform="translate(-10 0)">${st('M84 74Q186 256 72 430',7,'#fff')}</g></g>
<g transform="translate(512 512)"><path d="M132 14C150 74 222 108 214 172C208 222 168 244 128 244C84 244 44 220 42 170C40 128 76 112 82 76C100 88 106 104 108 118C130 90 136 52 132 14Z" fill="url(#f)" stroke="${N}" stroke-width="14" stroke-linejoin="round"/><path d="M134 126C142 156 170 168 168 196C166 218 148 228 128 228C106 228 88 216 88 194C88 172 106 166 110 148C118 154 122 160 124 168C132 156 136 142 134 126Z" fill="#fff0a0"/></g>
${dot(768,'#fff','#e3e9ee',1)}${dot(896,'#12324a','#3f7694',0)}</svg>`;
fs.writeFileSync('g.html','<body style="margin:0;background:transparent;overflow:hidden">'+svg);
execFileSync('C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe',['--headless=new','--disable-gpu','--hide-scrollbars','--default-background-color=00000000','--user-data-dir='+W+'/edge','--window-size=1024,1024','--screenshot='+process.cwd()+'\\out2\\meters.png','file:///'+W+'/g.html'],{stdio:'ignore'});
