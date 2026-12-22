import cv2, numpy as np
im=cv2.imread('crop_studded.png'); m=np.zeros(im.shape[:2],np.uint8)
S=[(497,770,40,52),(553,607,36,46),(630,698,36,48),(624,524,34,38),(709,424,38,44),(699,551,34,44),(752,644,34,44),
(828,356,36,52),(828,497,30,44),(839,610,28,42),(897,322,28,42),(915,458,32,44),(958,350,36,52),(992,362,28,30),(1004,512,34,46),(901,572,28,36),(1006,432,22,36)]
for x,y,a,b in S: cv2.ellipse(m,(x,y),(a,b),15,0,360,255,-1)
out=cv2.inpaint(im,m,9,cv2.INPAINT_TELEA)
bl=cv2.GaussianBlur(out,(0,0),7); sm=cv2.GaussianBlur(m,(0,0),5)[...,None]/255.
out=(out*(1-sm)+bl*sm).astype(np.uint8)
bg=(236,224,226)
cv2.rectangle(out,(0,330),(30,520),(int(out[600,5,0]),int(out[600,5,1]),int(out[600,5,2])),-1)
cv2.fillPoly(out,[np.array([(1088,570),(1055,620),(1040,800),(1060,880),(1088,890)])],tuple(int(v) for v in out[950,1000]))
cv2.imwrite('crop_smooth.png',out)
# replace the whole front shell face with a smooth fitted gradient
poly=np.array([(905,252),(985,300),(1030,370),(1048,450),(1043,540),(1015,590),(800,700),(600,810),(430,905),(385,915),(395,860),(440,720),(520,580),(620,450),(730,340),(830,275)])
pm=np.zeros(m.shape,np.uint8); cv2.fillPoly(pm,[poly],255)
use=(pm>0)&(cv2.dilate(m,np.ones((21,21),np.uint8))==0)
yy,xx=np.mgrid[:m.shape[0],:m.shape[1]]; x=xx/1000.; y=yy/1000.
A=np.stack([np.ones_like(x),x,y,x*x,x*y,y*y],-1)
fit=np.stack([A@np.linalg.lstsq(A[use],im[...,c][use].astype(float),rcond=None)[0] for c in range(3)],-1)
a=cv2.GaussianBlur(pm,(0,0),4)[...,None]/255.
out=(out*(1-a)+np.clip(fit,0,255)*a).astype(np.uint8)
cv2.imwrite('crop_smooth.png',out)
