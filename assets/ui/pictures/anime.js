// Anime pictures of the creatures: node assets/ui/pictures/anime.js [model]
const {execFileSync}=require('child_process'),fs=require('fs'),path=require('path'),os=require('os');
const B='C:/Program Files/Blender Foundation/Blender 5.3/blender.exe',M='C:/Users/Krishive/Downloads/Brainrot Models/',out=__dirname.replace(/\\/g,'/')+'/creatures';
fs.mkdirSync(out,{recursive:true});
const file={RhinoConductor:'v2',BuffaloLocomotive:'_Game',QueenBee:'_Game',StarButterfly:'_Game',LighthouseSeahorse:'_Game'},dir={};
for(const n of ['SneakeroToastini','PagodaPanda','CanoeGondolier','RhinoConductor','QueenBee','LighthouseSeahorse','BuffaloLocomotive','CarouselHorse','StarButterfly','SunMoonKing']){
if(process.argv[2]&&!process.argv[2].split(',').includes(n))continue;const f=path.join(os.tmpdir(),'anime.json');
fs.writeFileSync(f,JSON.stringify({name:n,out,only:n==="SneakeroToastini"?"SneakeroToastini":"",dir:dir[n]||[-.45,-1,.28]}));
const r=execFileSync(B,['-b',`${M}${n}/${file[n]==='v2'?'v2/'+n:n+(file[n]||'')}.blend`,'-P',__dirname+'/anime.py','--',f],{encoding:'utf8',stdio:['ignore','pipe','pipe']});console.log(n,(r.match(/.*Error.*|MESHES.*/g)||[]).slice(0,3).join())}
