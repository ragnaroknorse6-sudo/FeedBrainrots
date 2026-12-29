import os
from PIL import Image
import numpy as np
from scipy import ndimage
os.chdir(os.path.dirname(os.path.abspath(__file__)))
for name in ("egg","apex","grown","baby"):
    im=np.array(Image.open(name+".webp").convert("RGB")).astype(int)
    fg=(im.max(2)>45)
    # drop the grey frame: keep only the inside of the black panel
    black=im.max(2)<8
    ys,xs=np.where(black); 
    inside=np.zeros_like(fg); inside[ys.min()+4:ys.max()-4, xs.min()+4:xs.max()-4]=True
    fg&=inside
    fg=ndimage.binary_opening(fg,iterations=1)
    fg=ndimage.binary_fill_holes(ndimage.binary_closing(fg,iterations=3))
    lab,n=ndimage.label(fg)
    sizes=ndimage.sum(fg,lab,range(1,n+1))
    big=sorted(np.argsort(sizes)[::-1][:4]+1, key=lambda i: ndimage.center_of_mass(lab==i)[1])
    cents=[ndimage.center_of_mass(lab==i)[1] for i in big]
    groups=[np.zeros_like(fg) for _ in range(4)]
    for i in range(1,n+1):
        if sizes[i-1]<60: continue
        cx=ndimage.center_of_mass(lab==i)[1]
        k=int(np.argmin([abs(cx-c) for c in cents]))
        if i not in big and abs(cx-cents[k])>190: continue
        groups[k]|=lab==i
    for g,v in zip(groups,("front","right","back","left")):
        ys,xs=np.where(g); y0,y1,x0,x1=ys.min(),ys.max()+1,xs.min(),xs.max()+1
        rgba=np.dstack([im,g*255]).astype(np.uint8)[y0:y1,x0:x1]
        c=Image.fromarray(rgba,"RGBA"); s=int(max(c.size)*1.1)
        sq=Image.new("RGBA",(s,s),(0,0,0,0)); sq.paste(c,((s-c.width)//2,(s-c.height)//2))
        sq.resize((1024,1024),Image.LANCZOS).save(f"{name}_{v}.png")
    print(name,n,[ (int(c)) for c in cents])
sheet=Image.new("RGB",(1600,1600),(128,128,128))
for r,name in enumerate(("egg","baby","grown","apex")):
    for k,v in enumerate(("front","right","back","left")):
        t=Image.open(f"{name}_{v}.png").resize((400,400)); sheet.paste(t,(k*400,r*400),t)
sheet.save("check.png")
