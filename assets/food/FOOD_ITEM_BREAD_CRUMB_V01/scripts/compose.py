from PIL import Image, ImageDraw
S='.'
ROOT='C:/Users/Krishive/Downloads/FeedBrainrots/assets/food'
names={'GoldenBurger':'GOLDEN_BURGER','IceCream':'ICE_CREAM','HotSauce':'HOT_SAUCE','BreadCrumb':'BREAD_CRUMB'}
import sys
for n,k in names.items():
    sh=Image.open(k+'.png').convert('RGB')
    cells=[('front',(30,100,340,365)),('tq',(680,420,990,700)),('tqb',(1020,420,1330,700)),('side',(690,100,980,365)),('top',(30,420,340,700))]
    c=Image.new('RGB',(5*420,840),(236,238,242))
    for i,(v,box) in enumerate(cells):
        a=sh.crop(box); a.thumbnail((420,420)); a=a.resize((420,int(a.height*420/a.width)),Image.LANCZOS); c.paste(a,(i*420,(420-a.height)//2))
        r=Image.open(f'r_{n}_{v}.png').convert('RGBA').resize((420,420),Image.LANCZOS); c.paste(r,(i*420,420),r)
    ImageDraw.Draw(c).text((8,6),'sheet (top) / render (bottom)',fill=(0,0,0))
    c.save(f'{ROOT}/FOOD_ITEM_{k}_V01/comparison.png')
