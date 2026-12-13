from PIL import Image, ImageDraw, ImageFont
import os; P=os.path.join(os.path.dirname(os.path.abspath(__file__)),'..','..','..')+'/'
def H(h): return tuple(int(h[i:i+2],16) for i in (1,3,5))+(255,)
OUT=H('#0d0b14'); GOLD=[H(c) for c in ['#fff2b3','#f2d065','#f2d065','#d4a02a','#d4a02a','#9a6a1c']]
MARB=[H(c) for c in ['#ffffff','#dcd6e4','#dcd6e4','#b3abc0','#847c96']]
EXG=[H('#5e3d0f'),H('#3d2219')]; EXM=[H('#5c5470'),H('#3a3350')]
def mask(text,size,track):
    f=ImageFont.truetype(P+'assets/fonts/Silkscreen-Bold.ttf',size)
    ws=[]; 
    for ch in text:
        im=Image.new('L',(size*2,size*2),0); d=ImageDraw.Draw(im); d.fontmode='1'; d.text((0,0),ch,font=f,fill=255)
        bb=im.getbbox()
        ws.append((im,bb))
    top=min(b[1] for im,b in ws if b); bot=max(b[3] for im,b in ws if b)
    W=sum((b[2]-b[0] if b else size//2) for im,b in ws)+track*(len(text)-1)
    m=Image.new('L',(W,bot-top),0); x=0
    for im,b in ws:
        if not b: x+=size//2+track; continue
        m.paste(im.crop((b[0],top,b[2],bot)),(x,0)); x+=b[2]-b[0]+track
    return m
def word(text,size,track,ramp,ext,depth=2):
    m=mask(text,size,track); w,h=m.size
    o=Image.new('RGBA',(w+4,h+4+depth),(0,0,0,0)); px=o.load(); mp=m.load()
    # extrusion
    for dd in range(depth,0,-1):
        for y in range(h):
            for x in range(w):
                if mp[x,y]: px[x+2,y+2+dd]=ext[min(dd-1,len(ext)-1)]
    # face gradient
    for y in range(h):
        c=ramp[min(len(ramp)-1,int(y*len(ramp)/h))]
        for x in range(w):
            if mp[x,y]: px[x+2,y+2]=c
    # top-edge highlight on face
    for y in range(h):
        for x in range(w):
            if mp[x,y] and (y==0 or not mp[x,y-1]): px[x+2,y+2]=ramp[0]
    # 1px outline around everything
    a=o.split()[3].load(); W2,H2=o.size; add=[]
    for y in range(H2):
        for x in range(W2):
            if a[x,y]==0 and any(0<=x+dx<W2 and 0<=y+dy<H2 and a[x+dx,y+dy] for dx,dy in((1,0),(-1,0),(0,1),(0,-1),(1,1),(-1,-1),(1,-1),(-1,1))): add.append((x,y))
    for x,y in add: px[x,y]=OUT
    return o
def laurel(flip=False):
    rows=["........d...",
          ".......dGd..",
          "bbbbbbdGGGd.",
          ".......dGd..",
          "........d..."]
    col={'d':H('#9a6a1c'),'G':H('#f2d065'),'b':H('#d4a02a')}
    im=Image.new('RGBA',(12,5))
    for y,r in enumerate(rows):
        for x,c in enumerate(r):
            if c in col: im.putpixel((x,y),col[c])
    if not flip: im=im.transpose(Image.FLIP_LEFT_RIGHT)
    return im
def outline(im):
    o=Image.new('RGBA',(im.width+2,im.height+2)); o.alpha_composite(im,(1,1)); a=o.split()[3].load(); px=o.load(); add=[]
    for y in range(o.height):
        for x in range(o.width):
            if a[x,y]==0 and any(0<=x+dx<o.width and 0<=y+dy<o.height and a[x+dx,y+dy] for dx,dy in((1,0),(-1,0),(0,1),(0,-1))): add.append((x,y))
    for x,y in add: px[x,y]=OUT
    return o
def stacked():
    a=word('PANTHEON',24,1,GOLD,EXG,3); b=word('LEGENDS',16,2,MARB,EXM,2)
    l=outline(laurel(True)); r=outline(laurel())
    W=max(a.width,b.width+2*(l.width+3)); Hh=a.height+b.height+1
    o=Image.new('RGBA',(W,Hh)); o.alpha_composite(a,((W-a.width)//2,0))
    bx=(W-b.width)//2; by=a.height+1; o.alpha_composite(b,(bx,by))
    ly=by+(b.height-l.height)//2; o.alpha_composite(l,(bx-l.width-3,ly)); o.alpha_composite(r,(bx+b.width+3,ly))
    return o
def horizontal():
    a=word('PANTHEON',16,1,GOLD,EXG,2); b=word('LEGENDS',16,1,MARB,EXM,2)
    o=Image.new('RGBA',(a.width+b.width+6,max(a.height,b.height))); o.alpha_composite(a,(0,0)); o.alpha_composite(b,(a.width+6,0)); return o
def bolt():
    rows=[".......oooooo",
          "......oGGGGo.",
          ".....oGGGGo..",
          "....oGGGGo...",
          "...oGGGGo....",
          "..oGGGGGoooo.",
          ".oGGGGGGGGGo.",
          ".oooooGGGGo..",
          ".....oGGGo...",
          "....oGGGo....",
          "...oGGo......",
          "..oGGo.......",
          ".oGo.........",
          ".oo.........."]
    col={'o':OUT,'G':H('#fff2b3')}
    im=Image.new('RGBA',(13,14))
    for y,r in enumerate(rows):
        for x,c in enumerate(r):
            if c in col: im.putpixel((x,y),col[c])
    return im
def monogram():
    S=26; o=Image.new('RGBA',(S,S)); d=ImageDraw.Draw(o)
    d.ellipse((0,0,S-1,S-1),fill=OUT); d.ellipse((1,1,S-2,S-2),fill=H('#9a6a1c')); d.ellipse((2,2,S-3,S-3),fill=H('#f2d065')); d.ellipse((3,3,S-4,S-4),fill=H('#d4a02a')); d.ellipse((5,5,S-6,S-6),fill=OUT); d.ellipse((6,6,S-7,S-7),fill=H('#2a4fb8'))
    b=bolt(); o.alpha_composite(b,((S-b.width)//2,(S-b.height)//2)); return o
if __name__=='__main__':
    import os
    D=P+'assets/brand/'; os.makedirs(D,exist_ok=True)
    st=stacked(); hz=horizontal(); mg=monogram()
    st.save(D+'logo_stacked_1x.png'); hz.save(D+'logo_horizontal_1x.png'); mg.save(D+'logo_monogram_1x.png')
    for n,im,k in [('logo_stacked',st,6),('logo_horizontal',hz,4),('logo_monogram',mg,8)]:
        im.resize((im.width*k,im.height*k),Image.NEAREST).save(D+f'{n}_x{k}.png')
    bg=Image.new('RGBA',(st.width*6+40,st.height*6+hz.height*4+mg.height*8+80),(42,79,184,255))
    bg.alpha_composite(st.resize((st.width*6,st.height*6),Image.NEAREST),(20,20))
    bg.alpha_composite(hz.resize((hz.width*4,hz.height*4),Image.NEAREST),(20,40+st.height*6))
    bg.alpha_composite(mg.resize((mg.width*8,mg.height*8),Image.NEAREST),(20,60+st.height*6+hz.height*4))
    bg.save(P+'art/wip/brand/logo_preview.png'); print(st.size,hz.size,mg.size)
