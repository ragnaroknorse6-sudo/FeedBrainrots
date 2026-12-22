from PIL import Image
R='../renders/'
a=Image.open('crop_studded.png').convert('RGB'); a=a.resize((int(a.width*900/a.height),900))
b=Image.open(R+'three_quarter.png'); bg=Image.new('RGB',b.size,(233,231,246)); bg.paste(b,(0,0),b)
c=Image.new('RGB',(a.width+920,900),(233,231,246)); c.paste(a,(0,0)); c.paste(bg,(a.width+20,0)); c.save('../comparison.png')
for n in ['front','side','top','three_quarter','three_quarter_back']:
    b=Image.open(R+n+'.png').convert('RGBA'); bg=Image.new('RGB',b.size,(233,231,246)); bg.paste(b,(0,0),b); bg.save(R+n+'.png')
