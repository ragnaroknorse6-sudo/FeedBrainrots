const fs=require('fs');const rd=f=>fs.readFileSync(f,'utf8');
let page=rd('page.html').replace('</style>',()=>rd('skin.css')+'</style>').replace('<div id="game">','<div id=defs></div><div id="game">');
const old=rd('art.js');const tail=old.slice(old.indexOf('const CN=')).split('\n').filter(l=>!/^const (IM|ic)=/.test(l)).join('\n');
const art=`const [A,DEFS]=(()=>{${rd('art3.js')};return [A,DEFS]})();document.getElementById('defs').innerHTML='<svg width=0 height=0 style="position:absolute">'+DEFS+'</svg>';
const sv=b=>'<svg xmlns="http://www.w3.org/2000/svg" width="156" height="156" viewBox="-2 -2 52 52">'+DEFS+b+'</svg>';
${tail.includes('const CN')?tail:''}
const IM={};for(const n in A){const i=new Image();i.src='data:image/svg+xml,'+encodeURIComponent(sv(A[n]));IM[n]=i}
const ic=(n,s=34)=>\`<svg width="\${s}" height="\${s}" viewBox="-2 -2 52 52" style="flex:none" aria-hidden="true">\${A[n]}</svg>\`;\n`;
let app=rd('app.js').replace('class="grp ${','class="grp g${i} ${').replaceAll("'#25444d'","'#4a2f22'");
const b=rd('build.js').split('\n');const src=b.slice(0,-1).join('\n').replace("fs.readFileSync('page.html','utf8')",'page').replace(/fs\.readFileSync\('art\.js','utf8'\)\+fs\.readFileSync\('app\.js','utf8'\)/,'art+app').replace(/^const fs=require\('fs'\),/,'const ').replace(/fs\.writeFileSync\([^\n]*$/,'');
const h=new Function('fs','page','art','app',src+';return h')(fs,page,art,app);
fs.writeFileSync('C:/Users/Krishive/Downloads/FeedBrainrots/ui/Calm_UI.html',h);console.log(h.length);
