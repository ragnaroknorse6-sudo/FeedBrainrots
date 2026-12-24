// Renders every picture: node assets/ui/pictures/render.js [name]
const {execFileSync}=require('child_process'),fs=require('fs'),path=require('path');
const B='C:/Program Files/Blender Foundation/Blender 5.3/blender.exe',D='C:/Users/Krishive/Downloads/',F=D+'FeedBrainrots/assets/',out=F+'ui/pictures';
const looks={Chalk:[235,235,235],Mint:[110,225,130],Ocean:[70,140,255],Amethyst:[170,90,255],Gilded:[255,200,40],Nebula:[255,80,190]};
const skins=w=>Object.fromEntries(Object.entries(looks).map(([k,v])=>[`Skin${w}${k}`,v]));
const food=(name,file)=>({name,file:F+'food/'+file,dir:[.7,-1,.55]});
const jobs=[
{name:'blaster',file:D+'Brainrot Models/GillOWatt/GillOWatt.blend',dir:[-1,-.45,.3],tints:skins('BubbleBlaster')},
{name:'bow',file:D+'Brainrot Models/FantasyBow_v2.blend',dir:[.25,-1,.12],roll:-35,hide:['Arrow'],tints:skins('SkyBow')},
{name:'jet',file:D+'Brainrot Models/Floating_Waterpark_Project/02_Blender_Project/Individual_Assets/WATERPARK_TECH_JETPACK_STATION_V01.blend',only:['WATERPARK_TECH_CHARGING_ARM_V01_JETPACK'],dir:[.45,-1,.25]},
{name:'incubator',file:D+'ContainmentCapsule.blend',dir:[.6,-1,.35]},
food('taco','FOOD_ITEM_TACO_V02/hy3d/Taco.blend'),food('bread','FOOD_ITEM_BREAD_CRUMB_V01/BreadCrumb.blend'),
food('sauce','FOOD_ITEM_HOT_SAUCE_V01/HotSauce.blend'),food('burger','FOOD_ITEM_GOLDEN_BURGER_V01/GoldenBurger.blend'),food('ice','FOOD_ITEM_ICE_CREAM_V01/IceCream.blend')];
for(const j of jobs){if(process.argv[2]&&!process.argv[2].split(',').includes(j.name))continue;const f=path.join(require('os').tmpdir(),'job.json');
if(process.env.QUICK)delete j.tints;fs.writeFileSync(f,JSON.stringify({exposure:-.3,...j,out}));
const r=execFileSync(B,['-b',j.file,'-P',out+'/render.py','--',f],{encoding:'utf8',stdio:['ignore','pipe','pipe']});console.log(j.name,(r.match(/.*Error.*/g)||[]).slice(0,3).join())}
