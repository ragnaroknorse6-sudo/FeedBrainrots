from PIL import Image, ImageDraw
S=Image.new('RGB',(3000,1500),'white')
for r,s in enumerate((1234,7,42)):
    for i,n in enumerate(['mY','pY','mX','pX','top','q']):
        S.paste(Image.open(f'clay_{s}_{n}.png').convert('RGB'),(i*500,r*500))
    ImageDraw.Draw(S).text((5,r*500+5),str(s),fill='black')
S.resize((1800,900)).save('clay_sheet.png')
