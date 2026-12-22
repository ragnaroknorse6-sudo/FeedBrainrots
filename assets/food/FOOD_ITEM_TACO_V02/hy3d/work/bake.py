import numpy as np
from scipy.spatial import cKDTree
from scipy import ndimage
from PIL import Image
h=np.load('high.npz'); l=np.load('low.npz')
C,N,lab,ao=h['C'],h['N'],h['lab'],h['ao']
S=2048
P=np.zeros((S,S,3)); Nn=np.zeros((S,S,3)); M=np.zeros((S,S),bool)
for p,n,u in zip(l['P'],l['N'],l['U']):
    q=np.stack([u[:,0]*S,(1-u[:,1])*S],1)-0.5
    x0,y0=np.floor(q.min(0)-1).astype(int); x1,y1=np.ceil(q.max(0)+1).astype(int)
    x0,y0=max(x0,0),max(y0,0); x1,y1=min(x1,S-1),min(y1,S-1)
    xs,ys=np.meshgrid(np.arange(x0,x1+1),np.arange(y0,y1+1))
    d=(q[1,1]-q[2,1])*(q[0,0]-q[2,0])+(q[2,0]-q[1,0])*(q[0,1]-q[2,1])
    if abs(d)<1e-12: continue
    a=((q[1,1]-q[2,1])*(xs-q[2,0])+(q[2,0]-q[1,0])*(ys-q[2,1]))/d
    b=((q[2,1]-q[0,1])*(xs-q[2,0])+(q[0,0]-q[2,0])*(ys-q[2,1]))/d
    w=np.stack([a,b,1-a-b],-1); m=(w>=-0.02).all(-1)
    P[ys[m],xs[m]]=w[m]@p; Nn[ys[m],xs[m]]=w[m]@n; M[ys[m],xs[m]]=True
pts=P[M]; nr=Nn[M]; nr/=np.linalg.norm(nr,axis=1)[:,None]+1e-9
K=0.015
tree=cKDTree(np.hstack([C,N*K]))
d,i=tree.query(np.hstack([pts,nr*K]),k=16,workers=-1)
wt=np.exp(-(d/(d[:,:1]*0.3+0.006))**2)
votes=np.stack([(wt*(lab[i]==c)).sum(1) for c in range(5)],1)
L=votes.argmax(1)
A=(wt*ao[i]).sum(1)/wt.sum(1)
def hx(s): return np.array([int(s[j:j+2],16) for j in (0,2,4)],float)
base=np.array([hx('FFC41A'),hx('6CCB1F'),hx('EE2A12'),hx('9C5424'),hx('8A4A1F')])
dark=np.array([hx('D98200'),hx('2F7A0C'),hx('96100A'),hx('4A2008'),hx('43200A')])
lite=np.array([hx('FFDF4D'),hx('A6EA3C'),hx('FF5A32'),hx('C4773A'),hx('A8662E')])
x,y,z=pts.T
col=base[L].copy()
# painted top light
up=np.clip((nr[:,2]-0.25)/0.7,0,1)
k=np.where(np.isin(L,[1,2,3]),0.75,0.0)*up
col+= (lite[L]-col)*k[:,None]
# shell: soft height gradient, lighter rim around the arc and the open ends
sh=L==0
g=np.clip(z/0.95,0,1)[:,None]
col[sh]=(hx('FFB808')*(1-g)+hx('FFCE26')*g)[sh]
rim=sh&(np.abs(nr[:,1])<0.55)&(nr[:,2]>-0.5)
col[rim]=hx('FFDA3C')
# occlusion toward each part's own deeper shade
t=np.clip((0.97-A)/0.6,0,1)*np.where(sh,0.55,0.9)
col+=(dark[L]-col)*t[:,None]
img=np.zeros((S,S,3)); img[M]=col
# dilate into the gutters
_,(iy,ix)=ndimage.distance_transform_edt(~M,return_indices=True)
img=img[iy,ix]
Image.fromarray(np.clip(img,0,255).astype(np.uint8)).resize((1024,1024),Image.LANCZOS).save('../Taco_Color.png')
