// The icons shown large (shops) at 256 px a cell; the rest stay on icons.png.
const fs=require('fs');const src=fs.readFileSync('gen2.js','utf8');
const names=["cash","gem","speed","trail","skin","lock","boost","star","luckytaco","hand","shield","gift","spin","paw","heart","tear"];
const head=src.slice(0,src.indexOf("shot(S+")).replace(/const A=new Function.*\n/,'');
eval(head.replace(/const names=[^;]*;/,'')+"shot(S+`d.innerHTML=${JSON.stringify(names)}.map((n,i)=>'<svg style=\"position:absolute;left:'+((i%4)*256+8)+'px;top:'+((i>>2)*256+8)+'px\" width=240 height=240 viewBox=\"-3 -3 54 54\"><g style=\"filter:url(#pop)\">'+A[n]+'</g></svg>').join('')</script>`,'icons_big.png',1024)");
fs.copyFileSync('out2/icons_big.png','icons_big.png');
