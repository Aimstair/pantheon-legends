from PIL import Image
D='art/wip/vfx_pro2/'
th=Image.open(D+'thor_sheet.png').convert('RGBA'); px=th.load()
for x in range(th.width):
    r,g,b,a=px[x,195]
    if a and r<30 and g<30 and b<60: px[x,195]=(0,0,0,0)   # drop the AI's ground line
TF=[th.crop((i*88,0,i*88+88,224)) for i in range(6)]
BG=Image.open('assets/backgrounds/bg_othrys_a.png').convert('RGBA')
MINO=Image.open('assets/enemies/enemy_minotaur.png').convert('RGBA')
thor=Image.open('assets/units/unit_thor.png').convert('RGBA')
FE=(502,266); FA=(255,258); CROP=(150,14,690,310)
def pf(c,sp,f): c.alpha_composite(sp,(f[0]-sp.width//2,f[1]-sp.height))
def white(m):
    w=Image.new('RGBA',m.size,(255,255,255,255)); w.putalpha(m.getchannel('A')); return w
def scene(flash=False):
    c=BG.copy(); pf(c,thor,FA); pf(c,white(MINO) if flash else MINO,FE); return c
def shot(c,sh,i):
    dx=sh if i%2 else -sh; return c.crop((CROP[0]+dx,CROP[1]+sh//2,CROP[2]+dx,CROP[3]+sh//2))
fr=[shot(scene(),0,0)]; du=[300]
for i,(f,d,s) in enumerate(zip(TF,[80,70,120,110,120,160],[0,2,5,3,1,0])):
    c=scene(i==2); c.alpha_composite(f,(FE[0]-44,FE[1]-195)); fr.append(shot(c,s,i)); du.append(d)
fr.append(shot(scene(),0,0)); du.append(500)
q=[f.resize((f.width*2,f.height*2),Image.NEAREST).convert('RGB').quantize(255,method=Image.MEDIANCUT) for f in fr]
q[0].save(D+'thor_pro_ingame_noscatter.gif',save_all=True,append_images=q[1:],duration=du,loop=0)
S=Image.new('RGB',(3*544,2*300))
for i in range(6): S.paste(fr[i+1].convert('RGB'),((i%3)*544,(i//3)*300))
S.save(D+'thor_noscatter_keys.png'); print('frames 6',sum(du[1:-1]),'ms')
