# Extra pixel-art UI pieces for the full screens (02-08), same rules as make_ui.py:
# 1 px = 1 UI px on the 960 x 540 grid, palette PL-49, light from the top left.
# Stand-ins for the PixelLab UI kit (art/prompts.md section 9b).
import math, os
from PIL import Image
import make_ui as M
from make_ui import hx, INK, GOLD, SILVER, BRONZE, STONE, PRISM, ENAMEL, OUT, frame, disc, paste_center

TIER = {1: STONE, 2: BRONZE, 3: SILVER, 4: GOLD, 5: PRISM}

# ---------- small 16 x 16 glyphs ----------
C = {'k': '0d0b14', 'w': 'ffffff', 'l': 'dcd6e4', 'g': 'b3abc0', 'y': 'f2d065', 'o': 'd4a02a', 'b': '9a6a1c', 'r': 'e0502a',
     'R': 'a3261e', 'p': '8a3fb0', 'P': 'c98ce8', 'u': '5c86e8', 'U': '2a4fb8', 'i': 'bfe8ff', 'I': '6fb2e0', 'e': '5aa848',
     'Y': 'fff2b3', 'f': 'ff9a3c', 'n': '5c5470', 'm': '847c96'}
GLYPH = {
'back': """................
......kk........
.....kwk........
....kwwk........
...kwwwkkkkkkk..
..kwwwwwwwwwwwk.
.kwwwwwwwwwwwwk.
..kwwwwwwwwwwwk.
...kwwwkkkkkkk..
....kwwk........
.....kwk........
......kk........
................
................
................
................""",
'info': """.....kkkkkk.....
...kkiiiiiikk...
..kiiiikkiiiik..
.kiiiikwwkiiiik.
.kiiiikwwkiiiik.
kiiiiiikkiiiiiik
kiiiikkkkiiiiiik
kiiiiikwwkiiiiik
kiiiiikwwkiiiiik
kiiiiikwwkiiiiik
.kiiiikwwkiiiik.
.kiiikkwwkkiiik.
..kiikwwwwkiik..
...kkkkkkkkkk...
................
................""",
'lock': """................
.....kkkkkk.....
....kggggggk....
...kgkkkkkkgk...
...kgk....kgk...
...kgk....kgk...
..kkkkkkkkkkkk..
..kyyyyyyyyyyk..
..kyoookkoooyk..
..kyoookkoooyk..
..kyooookooooyk.
..kybbbbbbbbbk..
..kkkkkkkkkkkk..
................
................
................""",
'flame': """.......k........
......krk.......
.....krrk.......
....krfrk..k....
....krffrkkrk...
...krfffrrrrk...
...krffyfffrk...
..krffyyyffrrk..
..krfyyYyyfrrk..
..krfyYYYyffrk..
..krfyYYYyfrk...
...krfyyyfrk....
....kkrrrrkk....
......kkkk......
................
................""",
'tide': """................
......kkkk......
....kkiiiIkk....
...kiiIIIIUUk...
..kiIIkkkkIUUk..
..kIIk....kUUk..
.kiIk..kk..kUk..
.kIIk.kIIk.kUk..
.kIUkkIiUk.kUk..
.kIUUUiIUkkUUk..
..kUUUUUUUUUk...
...kkUUUUUkk....
.....kkkkk......
................
................
................""",
'storm': """................
........kkkkk...
.......kyyyyk...
......kyYyyk....
.....kyYyyk.....
....kyYyykkkk...
...kyYyyyyyyk...
..kkkkkyYyyk....
......kyYyk.....
.....kyYyk......
....kyyyk.......
....kyyk........
...kyyk.........
...kkk..........
................
................""",
'divine': """.......kk.......
.......kYk......
......kYYk......
......kYyk......
.kkk.kYYyyk.kkk.
.kYYkYYYyyykyyk.
..kYYYYwYyyyyk..
kkYYYYwwwYyyyykk
..kyyyyYwYyyyk..
.kyykyyyYyyykok.
.kkk.kyyyok.kkk.
......kyok......
......kyok......
.......kok......
.......kk.......
................""",
'abyss': """.......kk.......
......kPPk......
.....kPppPk.....
....kPpppppk....
...kPppkkpppk...
..kPppkwwkpppk..
.kPppkwPPwkpppk.
kPpppkwPPwkppppk
.kpppkwwwwkpppk.
..kpppkkkkpppk..
...kpppppppppk..
....kpppppppk...
.....kpppppk....
......kpppk.....
.......kkk......
................""",
'finger': """....kk..........
...kwwk.........
...kwwk.........
...kwwk.........
...kwwkkk.......
...kwwkwwkkk....
.kkkwwkwwkwwkk..
kwwkwwwwwwwwwwk.
kwwkwwwwwwwwwwk.
.kwwwwwwwwwwwwk.
..kwwwwwwwwwwk..
..kwwwwwwwwwwk..
...kwwwwwwwwk...
...kgggggggggk..
...kkkkkkkkkk...
................""",
'plus': """................
................
......kkkk......
......kwwk......
......kwwk......
..kkkkkwwkkkkk..
..kwwwwwwwwwwk..
..kwwwwwwwwwwk..
..kkkkkwwkkkkk..
......kwwk......
......kwwk......
......kkkk......
................
................
................
................""",
}

def glyph(name, scale=1):
    rows = GLYPH[name].split('\n'); im = Image.new('RGBA', (16, 16)); p = im.load()
    for y, row in enumerate(rows):
        for x, ch in enumerate(row):
            if ch != '.': p[x, y] = hx(C[ch])
    if scale == 2: im = M.epx(im)
    im.save(f'img/ic/{name}.png'); return im

# ---------- buttons ----------
KIND = {'gold': (GOLD, [GOLD[1], GOLD[2], GOLD[3], GOLD[4]], GOLD),
        'navy': (GOLD, [hx('151a3c'), hx('1b2350'), hx('2a3470'), hx('3d4a90')], GOLD),
        'red': (GOLD, [ENAMEL['red'][0], ENAMEL['red'][1], ENAMEL['red'][2], ENAMEL['red'][3]], GOLD),
        'green': (GOLD, ENAMEL['green'], GOLD), 'violet': (GOLD, ENAMEL['purple'], GOLD),
        'stone': (STONE, [STONE[1], STONE[2], STONE[3], STONE[4]], STONE)}

def button(name, w, h, kind='gold'):
    """Plank button: ink outline with cut corners, 2-px bevelled rim, banded face, dark lip."""
    rim, face, _ = KIND[kind]
    im = Image.new('RGBA', (w, h)); p = im.load()
    for y in range(h):
        for x in range(w):
            e = min(x, y, w - 1 - x, h - 1 - y)
            if (x in (0, w - 1)) and (y in (0, h - 1)): continue           # cut corners
            if e == 0: col = INK
            elif e <= 2 and kind != 'gold':
                col = rim[4] if y <= 2 and e == 1 else rim[3] if y <= 2 or x <= 2 else rim[1] if y >= h - 3 or x >= w - 3 else rim[2]
            elif e == 3 and kind != 'gold': col = INK
            else:
                yy = y / (h - 1)
                if kind == 'gold' and e <= 1: col = GOLD[4] if y <= 1 else GOLD[0] if y >= h - 2 else GOLD[3] if x <= 1 else GOLD[1]
                elif y >= h - 4: col = face[0]
                elif yy < .18: col = face[3]
                elif yy < .55: col = face[2]
                else: col = face[1]
            p[x, y] = col
    im.save(f'{OUT}/{name}.png')

def tab(name, w, h, active):
    im = Image.new('RGBA', (w, h)); p = im.load()
    for y in range(h):
        for x in range(w):
            if (x < 2 or x > w - 3) and y < 2: continue
            e = min(x, y, w - 1 - x)
            if e == 0: col = INK
            elif active: col = GOLD[4] if y == 1 else GOLD[3] if y < h * .45 else GOLD[2] if y < h - 2 else GOLD[1]
            else: col = hx('3d4a90') if y == 1 else hx('2a3470') if y < h * .45 else hx('1b2350')
            if not active and e <= 1 and y > 0: col = GOLD[1]
            p[x, y] = col
    im.save(f'{OUT}/{name}.png')

def tile(name, size, tier, portrait=None, selected=False, sprite=None, crop=None):
    """Unit tile: tier-coloured bevelled rim, dark inner panel, portrait or silhouette."""
    rim = TIER[tier]; im = Image.new('RGBA', (size, size)); p = im.load()
    for y in range(size):
        for x in range(size):
            e = min(x, y, size - 1 - x, size - 1 - y)
            if (x in (0, size - 1)) and (y in (0, size - 1)): continue
            if e == 0: col = INK
            elif e <= 3: col = rim[4] if (y <= 3 and e == 1) else rim[3] if y <= 3 or x <= 3 else rim[1] if y >= size - 4 or x >= size - 4 else rim[2]
            elif e == 4: col = INK
            else: col = hx('2a3470') if y < size * .5 else hx('1b2350')
            p[x, y] = col
    inner = size - 10
    if sprite:
        sp = Image.open(sprite).convert('RGBA')
        if crop: sp = sp.crop(crop)
        sp = sp.resize((inner, inner), Image.NEAREST); im.alpha_composite(sp, (5, 5))
    elif portrait:
        pi = Image.open(portrait).convert('RGBA').resize((inner, inner), Image.NEAREST); im.alpha_composite(pi, (5, 5))
    else:
        q = im.load()
        for y in range(inner):
            for x in range(inner):
                hx_, hy_ = x - inner / 2, y - inner * .36
                if math.hypot(hx_, hy_) < inner * .17 or (y > inner * .56 and abs(x - inner / 2) < inner * .26 + (y - inner * .56) * .6):
                    q[x + 5, y + 5] = hx('5c5470')
    if selected:
        for y in range(size):
            for x in range(size):
                if min(x, y, size - 1 - x, size - 1 - y) in (1,) and p[x, y][3]: p[x, y] = GOLD[4]
    im.save(f'{OUT}/{name}.png')

def node(name, d, enamel, done=True):
    im, _ = disc(d, GOLD if done else STONE, ENAMEL[enamel] if done else ENAMEL['navy']); im.save(f'{OUT}/{name}.png')

def page_bg(name, w=960, h=540):
    """Full-screen backdrop: dark lapis stone blocks with a faint Greek-key band every 120 px."""
    im = Image.new('RGBA', (w, h)); p = im.load()
    A, B, Cc, D = hx('121633'), hx('151a3c'), hx('1b2350'), hx('0f1229')
    for y in range(h):
        row = y // 30
        for x in range(w):
            bx = (x + (row % 2) * 40) // 80
            edge = (y % 30 == 0) or ((x + (row % 2) * 40) % 80 == 0)
            col = D if edge else (A if (bx + row) % 3 == 0 else B)
            if (y % 30) == 1 and not edge: col = Cc
            p[x, y] = col
    im.save(f'img/{name}.png')

def pedestal(name, w=170, h=34):
    im = Image.new('RGBA', (w, h)); p = im.load()
    for y in range(h):
        inset = 0 if y > 8 else (8 - y)
        for x in range(inset, w - inset):
            e = min(x - inset, w - 1 - inset - x, y, h - 1 - y)
            if e < 1: p[x, y] = INK; continue
            if y < 9: p[x, y] = SILVER[4] if y == 1 else SILVER[3]
            elif y in (9, 10): p[x, y] = GOLD[3] if y == 9 else GOLD[1]
            else:
                f = (x - inset) % 9
                p[x, y] = SILVER[4] if f == 1 else SILVER[3] if f in (2, 3, 4) else SILVER[2] if f in (5, 6, 7) else SILVER[1]
    im.save(f'{OUT}/{name}.png')

def star(name, on=True):
    rows = ["....k....", "...kyk...", "kkkkYkkkk", "kYYyyyyok", ".kyyyyyok", "..kyyyok.", ".kyokkyok", ".kok..kok", ".kk....kk"]
    im = Image.new('RGBA', (9, 9)); p = im.load()
    for y, r in enumerate(rows):
        for x, ch in enumerate(r):
            if ch != '.': p[x, y] = hx(C[ch]) if on else (INK if ch == 'k' else hx('3a3350'))
    im.save(f'{OUT}/{name}.png')

if __name__ == '__main__':
    for g in GLYPH: glyph(g)
    # coins
    for n, d, e, ic in [('coin_back', 44, 'navy', 'back'), ('coin_info', 32, 'blue', None), ('coin_plus', 26, 'green', 'plus')]:
        im, _ = disc(d, GOLD, ENAMEL[e])
        if ic: paste_center(im, M.epx(Image.open(f'img/ic/{ic}.png').convert('RGBA')) if d >= 44 else Image.open(f'img/ic/{ic}.png').convert('RGBA'))
        im.save(f'{OUT}/{n}.png')
    im, _ = disc(32, GOLD, ENAMEL['blue']); paste_center(im, Image.open('img/ic/info.png').convert('RGBA')); im.save(f'{OUT}/coin_info.png')
    # buttons
    for n, w, h, k in [('btn_gold_180x52', 180, 52, 'gold'), ('btn_gold_150x48', 150, 48, 'gold'), ('btn_gold_200x56', 200, 56, 'gold'),
                       ('btn_navy_150x48', 150, 48, 'navy'), ('btn_navy_120x40', 120, 40, 'navy'), ('btn_navy_96x36', 96, 36, 'navy'),
                       ('btn_violet_150x48', 150, 48, 'violet'), ('btn_green_150x48', 150, 48, 'green'), ('btn_red_120x40', 120, 40, 'red'),
                       ('btn_gold_120x40', 120, 40, 'gold'), ('btn_navy_180x52', 180, 52, 'navy'), ('btn_gold_220x60', 220, 60, 'gold'),
                       ('btn_navy_240x56', 240, 56, 'navy'), ('btn_gold_240x56', 240, 56, 'gold'), ('btn_stone_240x56', 240, 56, 'stone')]:
        button(n, w, h, k)
    for n, w, h, a in [('tab_on_110x30', 110, 30, True), ('tab_off_110x30', 110, 30, False), ('tab_on_96x28', 96, 28, True), ('tab_off_96x28', 96, 28, False)]:
        tab(n, w, h, a)
    # frames and panels
    frame('hdr_960x64', 960, 64, key=True); frame('pnl_270x456', 270, 456, key=True); frame('pnl_660x456', 660, 456, key=True)
    frame('pnl_250x300', 250, 300, key=True); frame('pnl_560x340', 560, 340, key=True); frame('pnl_380x456', 380, 456, key=True)
    frame('pnl_540x456', 540, 456, key=True); frame('pnl_900x130', 900, 130, key=True); frame('pnl_520x380', 520, 380, key=True)
    frame('row_246x66', 246, 66); frame('row_246x66_on', 246, 66, fill=('3d4a90', '2a3470')); frame('row_500x34', 500, 34, studs=False)
    frame('plq_200x30', 200, 30); frame('plq_140x26', 140, 26); frame('pity_bar_360x22', 360, 22, studs=False)
    frame('card_210x250', 210, 250, key=True); frame('card_210x250_on', 210, 250, fill=('52206e', '2a1240'), key=True)
    frame('bubble_330x70', 330, 70, fill=('fff2b3', 'f2d065'))
    # tiles
    tile('tile_zeus_72', 72, 4, portrait='img/p/zeus.png'); tile('tile_hoplite_72', 72, 1, portrait='img/p/hoplite.png')
    tile('tile_zeus_72_sel', 72, 4, portrait='img/p/zeus.png', selected=True)
    for t in (1, 2, 3, 4, 5): tile(f'tile_sil_t{t}_72', 72, t); tile(f'tile_sil_t{t}_56', 56, t)
    tile('tile_hoplite_56', 56, 1, portrait='img/p/hoplite.png'); tile('tile_zeus_56', 56, 4, portrait='img/p/zeus.png')
    tile('tile_heracles_new_96', 96, 3, portrait='img/p/heracles.png'); tile('slot_empty_96', 96, 1)
    TIERS = {'hoplite': 1, 'shieldmaiden': 1, 'medjay': 1, 'priestess': 1, 'odysseus': 2, 'sigurd': 2, 'setne': 2, 'enkidu': 2,
             'hoplite_champion': 2, 'shieldmaiden_jarl': 2, 'medjay_captain': 2, 'priestess_high': 2,
             'heracles': 3, 'valkyrie': 3, 'sphinx': 3, 'gilgamesh': 3, 'perseus': 3, 'hoplite_colossus': 3, 'shieldmaiden_warlord': 3,
             'medjay_sunblessed': 3, 'priestess_oracle': 3, 'zeus': 4, 'athena': 4, 'thor': 4, 'loki': 4, 'anubis': 4, 'ra': 4, 'ishtar': 4,
             'marduk': 4, 'heracles_ascended': 4, 'valkyrie_queen': 4, 'sphinx_great': 4, 'gilgamesh_king': 4, 'perseus_slayer': 4,
             'kronos': 5, 'ymir': 5, 'apep': 5, 'tiamat': 5}
    for uid, t in TIERS.items():
        tile(f'tile_{uid}_72', 72, t, portrait=f'img/p/{uid}.png'); tile(f'tile_{uid}_56', 56, t, portrait=f'img/p/{uid}.png')
    for pid, t in (('pegasus', 3), ('cerberus', 3), ('sleipnir', 3), ('ravens', 2), ('bennu', 4), ('scarab', 2)):
        tile(f'tile_pet_{pid}_72', 72, t, portrait=f'../../assets/pets/pet_{pid}.png'); tile(f'tile_pet_{pid}_96', 96, t, portrait=f'../../assets/pets/pet_{pid}.png')

    # map nodes
    for i in ('done', 'now'): node(f'node_{i}', 40, 'gold' if i == 'done' else 'blue')
    node('node_lock', 40, 'navy', done=False); node('node_boss', 56, 'red')
    pedestal('pedestal'); star('star_on'); star('star_off', False)
    for el in ('flame', 'tide', 'storm', 'divine', 'abyss'):
        im, _ = disc(22, GOLD, ENAMEL['navy']); g = Image.open(f'img/ic/{el}.png').convert('RGBA'); im.alpha_composite(g, (3, 3)); im.save(f'{OUT}/el_{el}.png')
    page_bg('bg_page')
    print('ok')
