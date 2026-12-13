# Placeholder 16x16 pixel icons for the mockups (final 32x32 icons come from the B3 art batch).
from PIL import Image
C = {'k':'0d0b14','w':'ffffff','l':'dcd6e4','g':'b3abc0','y':'f2d065','o':'d4a02a','b':'9a6a1c','r':'e0502a','R':'a3261e',
     'p':'8a3fb0','P':'c98ce8','A':'52206e','u':'5c86e8','U':'2a4fb8','i':'bfe8ff','n':'c4823e','N':'8f5527','s':'f7dcc0',
     'e':'5aa848','E':'2f6b34','t':'22a8a0','c':'7ee8d6','Y':'fff2b3'}
ICONS = {
'swords': """kk............kk
klk..........klk
kwlk........klwk
.kwlk......klwk.
..kwlk....klwk..
...kwlk..klwk...
....kwlkklwk....
.....kwllwk.....
.....klwwlk.....
....klwkkwlk....
.kk.kwk..kwk.kk.
.kokkk....kkkok.
..kook....kook..
.kbkkok..kokkbk.
kbk..kk..kk..kbk
kk............kk""",
'helmet': """....kkkkkkkk....
..kkrrrrrrrrkk..
.krrrRRRRRRrrrk.
.kkkkkkkkkkkkkk.
..kbooyyyyoobk..
.kbooyyYYyyoobk.
.kbooyyyyyyoobk.
.kbokkkkokkkkobk
.kbok..kok..obk.
.kbokk.kok.kkobk
.kboook.k.kooobk
..kboook.kooobk.
..kbbook.koobbk.
...kkbok.kobkk..
.....kkk.kkk....
................""",
'laurel': """......k..k......
....kek..kek....
...keEk..kEek...
..kek......kek..
.keEk......kEek.
.kek........kek.
keEk........kEek
kek..........kek
keEk........kEek
.kek........kek.
.keEk......kEek.
..kek......kek..
...keEk..kEek...
....kekkkkek....
......kyyk......
.....kykkyk.....""",
'social': """................
....kkk.........
...kuuuk..kkk...
...kuiuk.kPPPk..
...kuuuk.kPwPk..
....kkk..kPPPk..
..kkuuukk.kkk...
.kuuuuuuukPPPk..
.kuuuuuuukPPPPk.
.kuuuuuuuPPPPPk.
.kuuuuuuuPPPPPk.
.kkkkkkkkkkkkkk.
................
................
................
................""",
'chat': """................
..kkkkkkkkkkkk..
.kiiiiiiiiiiiik.
kiwwwwwwwwwwwwik
kiwwwwwwwwwwwwik
kiwwkkwwkkwwkkik
kiwwkkwwkkwwkkik
kiwwwwwwwwwwwwik
.kiiiiiiiiiiiik.
..kkkiikkkkkkk..
....kiik........
....kik.........
....kk..........
................
................
................""",
'gem': """................
...kkkkkkkkkk...
..kPwPPpPPwPPk..
.kPwwPpppPPwwPk.
kkkkkkkkkkkkkkkk
kPPwPPpPPpPPwPPk
.kPPwPppppPwPPk.
..kPPwpppPwPPk..
...kPPwppwPPk...
....kPPwwPPk....
.....kPPPPk.....
......kPPk......
.......kk.......
................
................
................""",
'chest': """................
...kkkkkkkkkk...
..knnnnnnnnnnk..
.knNNNNNNNNNNnk.
.kNnnnnnnnnnnNk.
.kkkkkkkkkkkkkk.
.kbyNNNkkNNNybk.
.kbyNNkyykNNybk.
.kbyNNkyykNNybk.
.kbyNNNkkNNNybk.
.kbyNNNNNNNNybk.
.kbyyyyyyyyyybk.
.kkkkkkkkkkkkkk.
................
................
................""",
'star': """.......kk.......
......kyyk......
......kyyk......
.....kyYyyk.....
kkkkkkyYyykkkkkk
kyyyyyyyyyyyyyyk
.kyyyyyyyyyyyyk.
..kyyyyyyyyyyk..
...kyyyyyyyyk...
...kyyyyyyyyk...
..kyyyykkyyyyk..
..kyyyk..kyyyk..
.kyyyk....kyyyk.
.kyyk......kyyk.
.kkk........kkk.
................""",
'crown': """................
..k....kk....k..
.kyk..kyyk..kyk.
.kyyk.kyyk.kyyk.
.kyyykyyyykyyyk.
.kyyyyyyyyyyyyk.
.kyyryyyuyyyryk.
.kyyyyyyyyyyyyk.
.kooooooooooook.
.kkkkkkkkkkkkkk.
................
................
................
................
................
................""",
'scroll': """................
.kkkkkkkkkkkkk..
.kssssssssssssk.
.kskkkkkkkkksk..
.kssssssssssssk.
.kskkkkkkksssk..
.kssssssssssssk.
.kskkkkkkkkksk..
.kssssssssssssk.
.kskkkkkssskek..
.ksssssssskeek..
.kssssssskeeks..
.kkkkkkkkkkkkk..
................
................
................""",
'mail': """................
................
.kkkkkkkkkkkkkk.
.kwkllllllllkwk.
.klwkllllllkwlk.
.kllwkllllkwllk.
.klllwkkkkwlllk.
.kllllwwwwllllk.
.kllllllllllllk.
.kkkkkkkkkkkkkk.
................
................
................
................
................
................""",
'egg': """......kkkk......
....kkwwllkk....
...kwwllllllk...
..kwlllllllllk..
..kwlleelllllk..
.kwllleeelllllk.
.klllllllleelk.
.kllllllllleelk.
.kllgllllllllk..
.klggglllllgglk.
.kllgllllllgglk.
..klllllllllk...
..kgllllllllgk..
...kggllllggk...
....kkggggkk....
......kkkk......""",
}
def orb():
    im=Image.new('RGBA',(16,16),(0,0,0,0)); px=im.load()
    for y in range(16):
        for x in range(16):
            d=((x-7.5)**2+(y-7.5)**2)**.5
            if d<=7.6:
                if d>6.6: c='k'
                else:
                    h=((x-5)**2+(y-5)**2)**.5
                    c='w' if h<1.6 else 'P' if h<4 else 'p' if d<5.2 else 'A'
                px[x,y]=tuple(int(C[c][i:i+2],16) for i in (0,2,4))+(255,)
    return im
for name,art in ICONS.items():
    rows=[(r+'.'*16)[:16] for r in art.split('\n')][:16]
    rows+=['.'*16]*(16-len(rows))
    im=Image.new('RGBA',(16,16),(0,0,0,0)); px=im.load()
    for y,r in enumerate(rows):
        for x,ch in enumerate(r):
            if ch!='.': px[x,y]=tuple(int(C[ch][i:i+2],16) for i in (0,2,4))+(255,)
    im.save(f'img/ic/{name}.png')
orb().save('img/ic/orb.png')
# contact sheet for checking
names=list(ICONS)+['orb']
sheet=Image.new('RGBA',(len(names)*40,40),(31,26,46,255))
for i,n in enumerate(names):
    sheet.paste(Image.open(f'img/ic/{n}.png').resize((32,32),Image.NEAREST),(i*40+4,4),Image.open(f'img/ic/{n}.png').resize((32,32),Image.NEAREST))
sheet.resize((sheet.width*2,80),Image.NEAREST).save('/private/tmp/claude-501/s/517729458930/scratchpad/icons_sheet.png')
print(names)
