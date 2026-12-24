const fs=require('fs');const src=fs.readFileSync('clean.js','utf8');const OL='stroke="#123045" stroke-width="1.7" stroke-linejoin="round" stroke-linecap="round"';
const stall=src.match(/const STALL=sv\(`([\s\S]*?)`\);/)[1].replace('${OL}',OL);
const c=['#ec6a5c','#ffd98a','#4bb3a6','#ffd98a'];let aw='';for(let i=-1;i<5;i++){const x=i*128;aw+=`<path d="M${x} 0h128v118a64 54 0 0 1-128 0z" fill="${c[(i+4)%4]}"/><path d="M${x} 118a64 54 0 0 0 128 0" fill="none" stroke="#0e3145" stroke-width="6"/>`}
const flags=`<path d="M0 12Q260 150 500 8" fill="none" stroke="#dfe9f0" stroke-width="7"/>${['#4bb3a6','#ffd36a','#ec6a5c','#4bb3a6','#ffd36a'].map((c,i)=>{const u=.1+i*.18,X=500*u*(1.04-.04*u),Y=2*u*(1-u)*150+12*(1-u)*(1-u)+8*u*u;return `<path d="M${X-30} ${Y-5}h66l-30 68z" fill="${c}" stroke="#0e3145" stroke-width="6" stroke-linejoin="round"/>`}).join('')}`;
const rays=`<g transform="translate(256 256)" fill="#fff">${Array.from({length:14},(_,i)=>`<path d="M0 0L-26 -256L26 -256z" transform="rotate(${i*25.714})"/>`).join('')}</g>`;
fs.writeFileSync('sheet.html',`<style>body{margin:0;background:transparent}svg,canvas{position:absolute}</style><canvas id=c width=256 height=256 style="left:0;top:0"></canvas>
<svg style="left:264px;top:8px" width=240 height=240 viewBox="0 0 48 48">${stall}</svg>
<svg style="left:512px;top:0;overflow:hidden" width=512 height=190>${aw}<path d="M0 0h512v34H0z" fill="#fff" opacity=".18"/></svg>
<svg style="left:0;top:262px" width=500 height=190>${flags}</svg>
<svg style="left:512px;top:512px;overflow:hidden" width=512 height=512>${rays}</svg>
<script>const i=new Image();i.src='data:image/webp;base64,${fs.readFileSync('fuel.webp').toString('base64')}';i.onload=()=>{const w=164,h=170,Z=256/170,g=c.getContext('2d');g.imageSmoothingQuality='high';g.drawImage(i,66,263,w,h,0,0,w*Z,h*Z);const d=g.getImageData(0,0,256,256),p=d.data,B=[253,249,240];
for(let n=0;n<65536;n++){const x=(n%256)/Z-82,y=(n>>8)/Z-84,r=Math.hypot(x,y),f=r<96&&x<-35&&y>35;let a=Math.max(0,Math.min(1,(79-r)*1.5));if(f&&a<1){const e=Math.hypot(p[n*4]-B[0],p[n*4+1]-B[1],p[n*4+2]-B[2]);a=Math.max(a,Math.min(1,Math.max(0,(e-45)/50)))}p[n*4+3]*=a}g.putImageData(d,0,0)}</script>`);
