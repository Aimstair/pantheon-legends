# Copies the style-v2 sprites into the mockups and cuts head-and-shoulders portraits.
#   img/u/<id>.png  unit sprite 128 px (faces right)   img/p/<id>.png  unit portrait 64 px
#   img/e/<id>.png  enemy or boss sprite (faces left)  img/pe/<id>.png enemy portrait 64 px
import glob, os
from PIL import Image
A = '../../assets/'
for d in ('img/u', 'img/p', 'img/e', 'img/pe'): os.makedirs(d, exist_ok=True)
HEAD = {  # creatures whose head is not at the top: window as fractions of the sprite's bounding box (x0, y0, size)
    'bull_heaven': (0.02, 0.12, 0.55), 'fenrir': (0.0, 0.12, 0.6), 'frost_wolf': (0.0, 0.3, 0.55),
    'frost_giant_hurler': (0.22, 0.32, 0.5), 'minotaur': (0.10, 0.02, 0.58)}   # minotaur mirrored to face left 2026-12-13
def portrait(spr, size=64, key=None):
    bb = spr.getbbox(); hx = (bb[0] + bb[2]) // 2
    if key in HEAD:
        fx, fy, fs = HEAD[key]; W, H = bb[2] - bb[0], bb[3] - bb[1]; win = int(fs * H)
        x0 = bb[0] + int(fx * W); y0 = bb[1] + int(fy * H)
        return spr.crop((x0, y0, x0 + win, y0 + win)).resize((size, size), Image.NEAREST)
    # find the head: the widest opaque run in the top quarter is usually hair or helmet; centre on the top 40% mass
    top = spr.crop((bb[0], bb[1], bb[2], bb[1] + max(8, (bb[3] - bb[1]) * 2 // 5)))
    a = top.split()[3]; cols = [sum(1 for y in range(top.height) if a.getpixel((x, y)) > 0) for x in range(top.width)]
    tot = sum(cols) or 1; cx = bb[0] + int(sum(i * c for i, c in enumerate(cols)) / tot)
    win = int((bb[3] - bb[1]) * 0.52)
    x0 = max(0, min(spr.width - win, cx - win // 2)); y0 = max(0, bb[1] - 2)
    return spr.crop((x0, y0, x0 + win, y0 + win)).resize((size, size), Image.NEAREST)
FACE = {  # eye-line midpoint (x, y) in each 128 px unit sprite, measured on a labelled grid 2026-12-13 so every portrait puts the eyes at the same spot
    'anubis': (66, 47), 'apep': (65, 52), 'athena': (67, 49), 'enkidu': (80, 46), 'gilgamesh': (77, 46), 'gilgamesh_king': (77, 51),
    'heracles': (74, 50), 'heracles_ascended': (73, 55), 'hoplite': (73, 49), 'hoplite_champion': (72, 46), 'hoplite_colossus': (71, 46), 'ishtar': (74, 55),
    'kronos': (71, 48), 'loki': (71, 50), 'marduk': (67, 50), 'medjay': (70, 50), 'medjay_captain': (63, 53), 'medjay_sunblessed': (68, 57),
    'odysseus': (68, 45), 'perseus': (70, 51), 'perseus_slayer': (68, 52), 'priestess': (70, 52), 'priestess_high': (71, 52), 'priestess_oracle': (73, 51),
    'ra': (70, 50), 'setne': (70, 41), 'shieldmaiden': (70, 52), 'shieldmaiden_jarl': (72, 50), 'shieldmaiden_warlord': (70, 56), 'sigurd': (79, 49),
    'sphinx': (75, 50), 'sphinx_great': (69, 50), 'thor': (73, 46), 'tiamat': (69, 49), 'valkyrie': (71, 52), 'valkyrie_queen': (72, 52), 'volva': (71, 43),
    'ymir': (80, 47), 'zeus': (72, 48),}
def face_crop(spr, uid, win=56):
    fx, fy = FACE[uid.replace("_shiny", "")]   # shiny sprites share the base pose
    x0 = max(0, min(128 - win, fx - win // 2)); y0 = max(0, min(128 - win, fy - int(win * 0.42)))
    return spr.crop((x0, y0, x0 + win, y0 + win))
import json
json.dump(FACE, open('img/faces.json', 'w'))
for f in glob.glob(A + 'units/unit_*.png'):
    n = os.path.basename(f)[5:-4]
    if '_256' in n: continue          # 256 px showcase copies (and their shinies)
    s = Image.open(f).convert('RGBA'); s.save(f'img/u/{n}.png'); face_crop(s, n).resize((64, 64), Image.NEAREST).save(f'img/p/{n}.png')
for f in glob.glob(A + 'enemies/enemy_*.png') + glob.glob(A + 'bosses/boss_*.png'):
    n = os.path.basename(f).split('_', 1)[1][:-4]
    s = Image.open(f).convert('RGBA')
    if s.width > 128: s = s.resize((128, 128), Image.NEAREST) if s.width == 256 else s
    s.save(f'img/e/{n}.png'); portrait(s, key=n).save(f'img/pe/{n}.png')
# legacy names used across the builders
Image.open(A + 'units/unit_zeus.png').save('img/zeus.png'); Image.open(A + 'units/unit_hoplite.png').save('img/hoplite.png')
Image.open(A + 'enemies/enemy_minotaur.png').save('img/minotaur.png')
Image.open('img/p/zeus.png').save('img/p_zeus.png'); Image.open('img/p/hoplite.png').save('img/p_hoplite.png')
# page backdrop strip: new Othrys plaza
bg = Image.open(A + 'backgrounds/bg_othrys_b.png').convert('RGBA').crop((80, 0, 720, 360))
bg.resize((960, 540), Image.NEAREST).save('img/bg_othrys_960.png')
print(len(os.listdir('img/u')), 'units', len(os.listdir('img/e')), 'enemies/bosses')

# event milestone icon: Perseus head (32 px) for reward tiles
Image.open('img/p/perseus.png').resize((32, 32), Image.NEAREST).save('img/ic/perseus32.png')
