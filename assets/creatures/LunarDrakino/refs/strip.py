# Apex: drop the floating halo and ring pieces from the views, so they are not meshed into the body.
import os, numpy as np
from PIL import Image
from scipy import ndimage
os.chdir(os.path.dirname(os.path.abspath(__file__)))
for v in ("front","right","back","left"):
    a=np.array(Image.open(f"apex_{v}.png"))
    lab,n=ndimage.label(a[...,3]>128)
    keep=1+int(np.argmax(ndimage.sum(a[...,3]>128,lab,range(1,n+1))))
    a[...,3]=np.where(ndimage.binary_dilation(lab==keep,iterations=2),a[...,3],0)
    Image.fromarray(a).save(f"apex_{v}_body.png")
