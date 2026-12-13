import sys
from PIL import Image, ImageDraw, ImageFont
P='/Users/eric/Documents/Apps/App Ideas/pantheon-legends/'
import json
SPEC=json.load(open(sys.argv[1])); out=sys.argv[2]
W,H=960,540
F=ImageFont.truetype(P+'assets/fonts/PixelifySans.ttf',22)
FS=ImageFont.truetype(P+'assets/fonts/PixelifySans.ttf',20)
FB=ImageFont.truetype(P+'assets/fonts/PixelifySans.ttf',16)
def nine(img,w,h,c=12):
    img=img.convert('RGBA'); iw,ih=img.size; o=Image.new('RGBA',(w,h))
    def cut(x0,y0,x1,y1): return img.crop((x0,y0,x1,y1))
    xs=[(0,c,0,c),(c,iw-c,c,w-c),(iw-c,iw,w-c,w)]; ys=[(0,c,0,c),(c,ih-c,c,h-c),(ih-c,ih,h-c,h)]
    for sx0,sx1,dx0,dx1 in xs:
        for sy0,sy1,dy0,dy1 in ys:
            if dx1>dx0 and dy1>dy0: o.alpha_composite(cut(sx0,sy0,sx1,sy1).resize((dx1-dx0,dy1-dy0),Image.NEAREST),(dx0,dy0))
    return o
plaque=Image.open(P+'assets/ui/ui_plaque.png'); button=Image.open(P+'assets/ui/ui_button.png')
CAP=SPK=SP=""; BPOS=(300,112); TAIL="right"; IDX=0; N=1
def caption_box(n):
    w=860; d0=ImageDraw.Draw(Image.new('RGBA',(1,1)))
    words=CAP.split(); lines=[]; cur=''
    for wd in words:
        t=(cur+' '+wd).strip()
        if d0.textlength(t,font=F)>w-48: lines.append(cur); cur=wd
        else: cur=t
    lines.append(cur)
    lh=28; pad=14; h=len(lines)*lh+2*pad
    box=Image.new('RGBA',(w,h)); d=ImageDraw.Draw(box)
    d.rectangle((0,0,w-1,h-1),fill=(13,11,20,255))
    d.rectangle((3,3,w-4,h-4),fill=(212,160,42,255))
    d.rectangle((6,6,w-7,h-7),fill=(31,26,46,240))
    left=n; y=pad
    for ln in lines:
        part=ln[:max(0,left)]; left-=len(ln)+1
        tw=d.textlength(ln,font=F)
        d.text(((w-tw)//2,y+2),part,font=F,fill=(247,236,214))
        y+=lh
    return box
def bubble(scale):
    w,h=330,64; b=Image.new('RGBA',(w,h+18)); d=ImageDraw.Draw(b)
    d.rounded_rectangle((0,0,w-1,h-1),radius=14,fill=(13,11,20),outline=None)
    d.rounded_rectangle((3,3,w-4,h-4),radius=11,fill=(250,246,236))
    d.polygon([(w-90,h-6),(w-50,h-6),(w-40,h+16)],fill=(13,11,20)); d.polygon([(w-85,h-8),(w-55,h-8),(w-44,h+9)],fill=(250,246,236))
    d.text((16,8),SPK,font=FB,fill=(138,63,176)); d.text((16,30),SP,font=FS,fill=(31,26,46))
    if scale<1: b=b.resize((max(1,int(b.width*scale)),max(1,int(b.height*scale))),Image.NEAREST)
    return b
def skip():
    s=nine(button,104,38); d=ImageDraw.Draw(s); t='Skip  >>'; d.text(((104-d.textlength(t,font=FB))//2,9),t,font=FB,fill=(31,26,46)); return s
frames=[];durs=[]
def frame(base,alpha=1.0,cap=0,bub=None,tap=False,fade_black=0.0):
    f=Image.new('RGBA',(W,H),(0,0,0,255))
    if alpha>0:
        p=base.copy(); p.putalpha(int(255*alpha)); f.alpha_composite(p)
    if cap: c=caption_box(cap); f.alpha_composite(c,((W-c.width)//2,18))
    if bub is not None and SP: b=bubble(bub); f.alpha_composite(b,(BPOS[0]+(330-b.width)//2,BPOS[1]+(82-b.height)//2))
    if SHOWSKIP: f.alpha_composite(skip(),(W-104-16,H-38-14))
    d=ImageDraw.Draw(f)
    for i in range(N):
        x=W//2-(N-1)*12+i*24; col=(242,208,101) if i==IDX else (92,84,112); d.ellipse((x-5,H-30,x+5,H-20),fill=col,outline=(13,11,20),width=2)
    if tap: d.polygon([(W-150,H-36),(W-134,H-36),(W-142,H-26)],fill=(242,208,101),outline=(13,11,20))
    if fade_black: f.alpha_composite(Image.new('RGBA',(W,H),(0,0,0,int(255*fade_black))))
    return f.convert('RGB')
SHOWSKIP=SPEC.get('skip',True); N=len(SPEC['panels'])
still=None
for IDX,pn in enumerate(SPEC['panels']):
    base=Image.open(pn['file']).convert('RGBA').resize((W,H),Image.NEAREST)
    CAP=pn['caption']; SPK=pn.get('speaker',''); SP=pn.get('speech',''); BPOS=tuple(pn.get('bubble',[300,112]))
    for a in [0.15,0.35,0.6,0.85,1]: frames.append(frame(base,alpha=a)); durs.append(70)
    for n in range(0,len(CAP)+1,3): frames.append(frame(base,cap=max(n,1))); durs.append(45)
    frames.append(frame(base,cap=len(CAP))); durs.append(300)
    if SP:
        for sc in [0.4,0.8,1.08,1.0]: frames.append(frame(base,cap=len(CAP),bub=sc)); durs.append(60)
    for i in range(6): frames.append(frame(base,cap=len(CAP),bub=1.0,tap=(i%2==0))); durs.append(350)
    frame(base,cap=len(CAP),bub=1.0,tap=True).save(out.replace('.gif',f'_{IDX+1}.png'))
    for k in [0.3,0.6,1.0]: frames.append(frame(base,cap=len(CAP),bub=1.0,fade_black=k)); durs.append(80)
frames[0].save(out,save_all=True,append_images=frames[1:],duration=durs,loop=0)
print(len(frames))
