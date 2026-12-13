from PIL import Image, ImageDraw, ImageFont
import sys, os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from logo import stacked, word, GOLD, EXG, H, OUT
import os; P=os.path.join(os.path.dirname(os.path.abspath(__file__)),'..','..','..','assets')+'/'
W,Hh=512,250
bg=Image.open(P+'backgrounds/bg_apsu_boss.png').convert('RGBA').crop((150,40,150+W,40+Hh))
c=bg.copy()
# soft left vignette for the logo (stepped, 4 bands, pixel-friendly)
v=Image.new('RGBA',(W,Hh)); dv=ImageDraw.Draw(v)
for i,a in enumerate([120,90,60,30]): dv.rectangle((0,0,150+i*30,Hh),fill=(13,11,20,0))
for x in range(0,240):
    a=int(140*max(0,1-x/240)); dv.line((x,0,x,110),fill=(13,11,20,a))
c.alpha_composite(v)
# Tiamat on the right, facing left (her showcase faces right -> mirror)
t=Image.open(P+'bosses/boss_tiamat.png').convert('RGBA')
c.alpha_composite(t,(W-226,Hh-252))
# gods, back to front, facing right
for name,x,y in [('ishtar',214,112),('ra',144,108),('thor',74,114),('zeus',4,118)]:
    u=Image.open(P+f'units/unit_{name}.png').convert('RGBA'); c.alpha_composite(u,(x,y))
# logo x2 top-left with IDLE RPG ribbon
lg=stacked(); lg2=lg.resize((lg.width*2,lg.height*2),Image.NEAREST)
c.alpha_composite(lg2,(16,10))
f=ImageFont.truetype(P+'fonts/Silkscreen-Bold.ttf',8)
rib=Image.open(P+'ui/ui_ribbon.png').convert('RGBA')
# Fit the ribbon to the label so the padding is equal on all four sides.
# Original ribbon: face columns 22..155 inside a dark outline; red band rows 4..20 between two gold rules.
PAD=4
f=ImageFont.truetype(P+'fonts/Silkscreen-Bold.ttf',16)
tm=Image.new('L',(300,60),0); dm=ImageDraw.Draw(tm); dm.fontmode='1'; dm.text((10,10),'IDLE RPG',font=f,fill=255)
glyph=tm.crop(tm.getbbox()); gw,gh=glyph.size; bw,bh=gw+2,gh+2          # label block incl. 1 px outline
def resize_mid_rows(im,row,target_h):                                      # repeat or drop a plain middle row
    rows=[im.crop((0,y,im.width,y+1)) for y in range(im.height)]
    d=target_h-im.height
    rows=rows[:row]+[rows[row]]*(1+d)+rows[row+1:] if d>=0 else rows[:row]+rows[row-d:]
    o=Image.new('RGBA',(im.width,len(rows)))
    for y,r in enumerate(rows): o.alpha_composite(r,(0,y))
    return o
def resize_mid_cols(im,col,target_w):
    cols=[im.crop((x,0,x+1,im.height)) for x in range(im.width)]
    d=target_w-im.width
    cols=cols[:col]+[cols[col]]*(1+d)+cols[col+1:] if d>=0 else cols[:col]+cols[col-d:]
    o=Image.new('RGBA',(len(cols),im.height))
    for x,c in enumerate(cols): o.alpha_composite(c,(x,0))
    return o
band_h=bh+2*PAD; face_w=bw+2*PAD
rib=resize_mid_rows(rib,12,rib.height+(band_h-17))
rib=resize_mid_cols(rib,88,rib.width+(face_w-134))
rp=rib.load(); rw,rh=rib.size
fx0,fx1=22,22+face_w-1; fy0,fy1=4,4+band_h-1
cx=(fx0+fx1)/2; cy=(fy0+fy1)/2
tx=round(cx-(gw-1)/2); ty=round(cy-(gh-1)/2)
r=rib.copy(); rr=r.load(); gp=glyph.load()
for y in range(gh):
    for x in range(gw):
        if gp[x,y]:
            for dx,dy in ((1,0),(-1,0),(0,1),(0,-1)):
                X,Y=tx+x+dx,ty+y+dy
                if not (0<=X-tx<gw and 0<=Y-ty<gh and gp[X-tx,Y-ty]): rr[X,Y]=OUT
for y in range(gh):
    for x in range(gw):
        if gp[x,y]: rr[tx+x,ty+y]=(255,255,255,255)
print('band',fx0,fx1,fy0,fy1,'label+outline margins L/R',(tx-1)-fx0,fx1-(tx+gw),'T/B',(ty-1)-fy0,fy1-(ty+gh))
rx=16+round(lg2.width/2-cx)
c.alpha_composite(r,(rx,10+lg2.height+1))
out=c.convert('RGB').resize((1024,500),Image.NEAREST)
out.save(P+'brand/feature_graphic_1024x500.png'); c.convert('RGB').save(P+'brand/feature_graphic_1x.png')
# preview with the Play button overlay
pv=out.convert('RGBA'); d=ImageDraw.Draw(pv); cx,cy=512,250
d.ellipse((cx-36,cy-36,cx+36,cy+36),fill=(0,0,0,140)); d.polygon([(cx-12,cy-18),(cx-12,cy+18),(cx+20,cy)],fill=(255,255,255,230))
pv.save(P+'../art/wip/brand/feature_preview.png'); print('ok')
