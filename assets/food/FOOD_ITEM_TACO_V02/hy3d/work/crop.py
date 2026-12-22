from PIL import Image
im=Image.open('../../reference/reference_sheet.webp').convert('RGB')
c=im.crop((662,415,934,669)); c.resize((c.width*4,c.height*4),Image.LANCZOS).save('crop_studded.png')
