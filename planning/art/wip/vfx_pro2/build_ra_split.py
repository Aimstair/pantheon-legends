import sys; sys.path.insert(0,'art/tools/vfx_pro')
from PIL import Image
from disperse import disperse, padded, over, auto_tail
D='art/wip/vfx_pro2/'; PAD=90
def split3(path):
    im=Image.open(path).convert('RGBA'); a=im.getchannel('A'); W,H=im.size; cuts=[0]
    for k in (1,2):
        c=round(k*W/3); cuts.append(min(range(c-30,c+31),key=lambda x:sum(1 for y in range(H) if a.getpixel((x,y))>20)))
    cuts.append(W); return [im.crop((cuts[i],0,cuts[i+1],H)) for i in range(3)]
F=split3(D+'ra_hit_a.png')+split3(D+'ra_hit_b_clean.png')
CW,CH=200,224
def bb(f): return f.getchannel('A').point(lambda v:255 if v>20 else 0).getbbox()
def cell(f,flat=False):
    b=bb(f); c=Image.new('RGBA',(CW,CH)); w,h=b[2]-b[0],b[3]-b[1]
    c.alpha_composite(f.crop(b),(CW//2-w if flat else round(CW/2-w/2),round(CH/2-h/2))); return c
def mirror_full(f):
    # frame 1 came as a half sun with a straight cut side: mirror its left half into a full disc
    b=bb(f); half=f.crop((b[0],b[1],b[2]-3,b[3])); w,h=half.size
    full=Image.new('RGBA',(w*2,h)); full.alpha_composite(half,(0,0)); full.alpha_composite(half.transpose(Image.FLIP_LEFT_RIGHT),(w,0))
    px=full.load()
    for y in range(h):
        for x in range(w-6,w+6):
            if px[x,y][3]<200 and px[w-8,y][3]>200 and px[w+7,y][3]>200:
                px[x,y]=px[w-8,y] if x<w else px[w+7,y]
    import numpy as np
    from scipy import ndimage
    arr=np.array(full); m=arr[...,3]>20
    solid=ndimage.binary_fill_holes(ndimage.binary_closing(m,iterations=2))
    _,(iy,ix)=ndimage.distance_transform_edt(~m,return_indices=True)
    fill=solid&~m; arr[fill]=arr[iy[fill],ix[fill]]; arr[solid,3]=255
    return Image.fromarray(arr)
F[0]=mirror_full(F[0])
C=[cell(f) for f in F]
br=disperse(C[4],(CW/2,CH/2),[8,22,40,60,82],[1,0.92,0.78,0.58,0.36],lift=1.5,seed=3,pad=PAD)
wi=disperse(C[5],(CW/2,CH/2),[0,12,26,44,64],[1,0.92,0.8,0.6,0.38],lift=3,seed=4,pad=PAD)
RA=[padded(c,PAD) for c in C[:5]]+[over(a,b) if i>0 else a for i,(a,b) in enumerate(zip(br,wi))]
RA_D=[60,90,130,110,100,80,80,90,100,120]; RA_S=[0,4,5,2,1,0,0,0,0,0]
NOSCATTER='--no-scatter' in sys.argv
if NOSCATTER:
    RA=[padded(c,PAD) for c in C]; RA_D=[60,90,130,120,120,160]; RA_S=[0,4,5,2,1,0]
else:
    RA,RA_D,added=auto_tail(C,[60,90,130,120,120,160],(CW/2,CH/2),pad=PAD,lift=2,seed=3)
    RA_S=[0,4,5,2,1,0]+[0]*added; print('ra tail frames added',added)
BG=Image.open('assets/backgrounds/bg_othrys_a.png').convert('RGBA')
MINO=Image.open('assets/enemies/enemy_minotaur.png').convert('RGBA')
ra=Image.open('assets/units/unit_ra.png').convert('RGBA')
P=[Image.open(D+f'ra_proj_{i}.png').convert('RGBA') for i in (3,8)]
FE=(502,266); FA=(255,258); CROP=(150,14,690,310)
def pf(c,sp,f): c.alpha_composite(sp,(f[0]-sp.width//2,f[1]-sp.height))
def white(m):
    w=Image.new('RGBA',m.size,(255,255,255,255)); w.putalpha(m.getchannel('A')); return w
def scene(flash=False):
    c=BG.copy(); pf(c,ra,FA); pf(c,white(MINO) if flash else MINO,FE); return c
def shot(c,sh,i):
    dx=sh if i%2 else -sh; return c.crop((CROP[0]+dx,CROP[1]+sh//2,CROP[2]+dx,CROP[3]+sh//2))
hand=(FA[0]+30,FA[1]-70); hit=(FE[0],FE[1]-62); fr=[shot(scene(),0,0)]; du=[250]
for j in range(7):
    t=(j+1)/7; c=scene(); c.alpha_composite(P[j%2],(int(hand[0]+(hit[0]-hand[0])*t-70),int(hand[1]+(hit[1]-hand[1])*t-24))); fr.append(shot(c,0,0)); du.append(40)
for i,(f,d,s) in enumerate(zip(RA,RA_D,RA_S)):
    c=scene(i==1); c.alpha_composite(f,(hit[0]-CW//2-PAD,hit[1]-CH//2-PAD)); fr.append(shot(c,s,i)); du.append(d)
fr.append(shot(scene(),0,0)); du.append(500)
q=[f.resize((f.width*2,f.height*2),Image.NEAREST).convert('RGB').quantize(255,method=Image.MEDIANCUT) for f in fr]
q[0].save(D+('ra_pro_ingame_noscatter.gif' if NOSCATTER else 'ra_pro_ingame.gif'),save_all=True,append_images=q[1:],duration=du,loop=0)
n=len(RA); S=Image.new('RGB',(min(n,5)*544,((n+4)//5)*300))
for i,k in enumerate(range(8,8+n)): S.paste(fr[k].convert('RGB'),((i%5)*544,(i//5)*300))
S.save(D+('ra_noscatter_keys.png' if NOSCATTER else 'ra_split_keys.png')); print('frames',len(RA),sum(RA_D),'ms')
