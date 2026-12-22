from PIL import Image
import numpy as np
from scipy import ndimage as nd
names=['front','back','left','right','top','bottom']
for f in ['GOLDEN_BURGER','ICE_CREAM','HOT_SAUCE','BREAD_CRUMB']:
    a=np.array(Image.open(f+'.png').convert('RGB')).astype(float)
    bg=a[5,5]
    m=nd.binary_fill_holes(nd.binary_opening(np.abs(a-bg).sum(2)>28))
    lab,n=nd.label(m); obj=nd.find_objects(lab)
    big=[i for i,s in enumerate(obj) if (lab[s]==i+1).sum()>2000]
    big.sort(key=lambda i:((obj[i][0].start>378),obj[i][1].start))
    out={}
    for nm,i in zip(names,big):
        s=obj[i]; mm=lab[s]==i+1
        er=nd.binary_erosion(mm,iterations=3)
        _,(iy,ix)=nd.distance_transform_edt(~er,return_indices=True)
        out[nm]=a[s][iy,ix].astype(np.uint8); out[nm+'_m']=mm
        print(f,nm,'x',s[1].start,s[1].stop,'y',s[0].start,s[0].stop)
        if nm=='front':
            h,w=mm.shape
            prof=[]
            for k in range(21):
                r=min(h-1,int(k/20*h)); c=np.where(mm[r])[0]
                prof.append((round(1-r/h,2),int(c.min()-w/2) if len(c) else 0,int(c.max()-w/2) if len(c) else 0))
            print(prof)
    np.savez(f+'.npz',**out)
    Image.fromarray(out['front']).resize((out['front'].shape[1]*5,out['front'].shape[0]*5)).save(f+'_front.png')
