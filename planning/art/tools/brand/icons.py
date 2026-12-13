from PIL import Image, ImageDraw
import math, sys, os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from logo import H, bolt, OUT
import os; P=os.path.join(os.path.dirname(os.path.abspath(__file__)),'..','..','..')+'/'
def radial(size, ramp, rays_col=None, nrays=12):
    im=Image.new('RGBA',(size,size)); px=im.load(); c=size/2
    for y in range(size):
        for x in range(size):
            r=math.hypot(x+0.5-c,y+0.5-c)/(c*1.42)
            idx=min(len(ramp)-1,int(r*len(ramp)))
            col=ramp[idx]
            if rays_col:
                a=(math.atan2(y-c,x-c)/(2*math.pi)*nrays)%1
                if a<0.32 and r>0.18: col=rays_col if idx<len(ramp)-1 else col
            px[x,y]=col
    return im
def bust(name, box):
    im=Image.open(P+f'assets/units/{name}_256.png').convert('RGBA'); return im.crop(box)
def make(name, box, ramp, rays, tag):
    b=Image.open(P+f'art/wip/icon/{name}').convert('RGBA') if name.endswith('.png') else bust(name,box)
    bg=radial(128,ramp,rays)
    ic=bg.copy(); ic.alpha_composite(b)
    play=ic.resize((512,512),Image.NEAREST); play.convert('RGB').save(P+f'assets/brand/app_icon_{tag}_512.png')
    # adaptive layers 432x432 (108 dp at xxxhdpi); content inside the central 264 px (66 dp)
    fg=Image.new('RGBA',(432,432)); fg.alpha_composite(b.resize((256,256),Image.NEAREST),(88,104))
    bgl=radial(108,ramp,rays).resize((432,432),Image.NEAREST)
    fg.save(P+f'assets/brand/app_icon_{tag}_fg_432.png'); bgl.convert('RGB').save(P+f'assets/brand/app_icon_{tag}_bg_432.png')
    return play, fg, bgl
def mono():
    m=Image.new('RGBA',(432,432)); b=bolt(); a=b.split()[3]
    w=Image.new('RGBA',b.size,(255,255,255,255)); w.putalpha(a)
    m.alpha_composite(w.resize((b.width*14,b.height*14),Image.NEAREST),((432-b.width*14)//2,(432-b.height*14)//2)); m.save(P+'assets/brand/app_icon_monochrome_432.png'); return m
BLUE=[H(c) for c in ['#bfe8ff','#6fb2e0','#5c86e8','#2a4fb8','#142a6b']]
VIOL=[H(c) for c in ['#fff2b3','#f2d065','#c98ce8','#8a3fb0','#52206e']]
z=make('zeus_bust_2.png',None,BLUE,H('#6fb2e0'),'zeus')
k=make('kronos_bust_4.png',None,VIOL,H('#c98ce8'),'kronos')
mono()
# review sheet: sizes 512, 192, 96, 48 on light and dark, circle and squircle masks
S=Image.new('RGBA',(1180,640),(236,236,240,255)); d=ImageDraw.Draw(S)
d.rectangle((0,320,1180,640),fill=(24,24,30,255))
def mask(im,shape,sz):
    im=im.resize((sz,sz),Image.NEAREST); m=Image.new('L',(sz,sz),0); dm=ImageDraw.Draw(m)
    if shape=='circle': dm.ellipse((0,0,sz-1,sz-1),fill=255)
    else: dm.rounded_rectangle((0,0,sz-1,sz-1),radius=int(sz*0.3),fill=255)
    o=im.copy(); o.putalpha(m); return o
for row,(play,fg,bgl) in enumerate([z,k]):
    for half,y0 in [(0,10),(1,330)]:
        x=10
        for sz,shape in [(256,'rr'),(128,'rr'),(96,'circle'),(64,'rr'),(48,'circle'),(48,'rr')]:
            S.alpha_composite(mask(play,shape,sz),(x+row*590//1 if False else x+row*590,y0+ (0 if sz==256 else 60)))
            x+=sz+12
S.save(P+'art/wip/brand/icons_review.png')

# adaptive preview: background + foreground in circle and squircle at launcher size
A=Image.new('RGBA',(800,250),(236,236,240,255))
for i,tag in enumerate(['zeus','kronos']):
    bgl=Image.open(P+f'assets/brand/app_icon_{tag}_bg_432.png').convert('RGBA'); fg=Image.open(P+f'assets/brand/app_icon_{tag}_fg_432.png')
    full=bgl.copy(); full.alpha_composite(fg); vis=full.crop((72,72,360,360))
    for j,shape in enumerate(['circle','rr']):
        A.alpha_composite(mask(vis,shape,144),(10+i*340+j*160,10))
        A.alpha_composite(mask(vis,shape,48),(10+i*340+j*160,170))
m=Image.open(P+'assets/brand/app_icon_monochrome_432.png').crop((72,72,360,360)).resize((96,96),Image.NEAREST)
mm=Image.new('RGBA',(96,96),(60,70,90,255)); mm.alpha_composite(m); A.alpha_composite(mm,(690,10))
A.save(P+'art/wip/brand/icons_adaptive_review.png')
