import sys
from pathlib import Path
from PIL import Image, ImageDraw
sd = Path(sys.argv[1] if len(sys.argv)>1 else "D:/")
pdir = sd/"picture"; pdir.mkdir(parents=True,exist_ok=True)
for name,c1,c2,acc in [("Vita_Sunset_960x544.png",(43,16,85),(255,107,53),"#FFE8A3"),("Vita_Aqua_960x544.png",(8,20,26),(0,139,158),"#7CF7FF")]:
    im=Image.new("RGB",(960,544)); d=ImageDraw.Draw(im)
    for y in range(544): d.line([(0,y),(960,y)],fill=tuple(int(c1[i]+(c2[i]-c1[i])*y/544) for i in range(3)))
    d.rectangle([8,8,951,535],outline=acc,width=3); d.text((340,260),"PS VITA OLED/SLIM // "+name.split("_")[1].upper(),fill=acc); im.save(pdir/name)
print("Generated native 960x544 qHD Sunset & Aqua Blue Vita wallpapers!")
