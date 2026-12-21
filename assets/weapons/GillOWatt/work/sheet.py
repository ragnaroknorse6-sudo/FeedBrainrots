import sys
from PIL import Image
P=sys.argv[1]; W=Image.new('RGB',(2100,1400))
for i,n in enumerate(['left','right','quarter','front','back','top']):
    W.paste(Image.open(f'{P}/{n}.png').convert('RGB'),((i%3)*700,(i//3)*700))
W.save(P+'/all.png')
