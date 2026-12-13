# Draws the mockup UI pieces as real pixel art (no CSS gradients): drachma coin buttons,
# ultimate medallions, plaques, panels, the pediment banner and the summon altar.
# Output: screens/src/img/ui/*.png at 1 px = 1 UI px (960 x 540 grid). Placeholder quality;
# the final UI kit is generated in PixelLab and hand-finished.
import math, os
from PIL import Image

OUT = 'img/ui'; os.makedirs(OUT, exist_ok=True)
def hx(h): return tuple(int(h[i:i+2], 16) for i in (0, 2, 4)) + (255,)
INK = hx('0d0b14')
GOLD = [hx(c) for c in ('5e3d0f', '9a6a1c', 'd4a02a', 'f2d065', 'fff2b3')]
SILVER = [hx(c) for c in ('3a3350', '847c96', 'b3abc0', 'dcd6e4', 'ffffff')]
BRONZE = [hx(c) for c in ('3d2219', '8f5527', 'c4823e', 'e8b58c', 'f7dcc0')]
STONE = [hx(c) for c in ('1f1a2e', '3a3350', '5c5470', '847c96', 'b3abc0')]
PRISM = [hx(c) for c in ('2a1240', '52206e', '8a3fb0', 'c98ce8', 'ffffff')]
ENAMEL = {
    'red': ['5c1414', 'a3261e', 'e0502a', 'ff9a3c'], 'purple': ['2a1240', '52206e', '8a3fb0', 'c98ce8'],
    'orange': ['5a2e14', '8f5527', 'c4823e', 'e0c08f'], 'green': ['1d3b22', '2f6b34', '5aa848', 'a8dc6a'],
    'blue': ['142a6b', '2a4fb8', '5c86e8', 'bfe8ff'], 'navy': ['0d0b14', '1f1a2e', '3a3350', '5c5470'],
    'pink': ['52206e', '8a3fb0', 'c98ce8', 'ffffff'], 'gold': ['5e3d0f', '9a6a1c', 'd4a02a', 'f2d065'],
    'teal': ['0f6b6b', '22a8a0', '7ee8d6', 'ffffff'],
}
ENAMEL = {k: [hx(c) for c in v] for k, v in ENAMEL.items()}
LIGHT = (-0.62, -0.78)

def epx(im):
    """Scale2x/EPX: 16 -> 32 with cleaner diagonals than nearest-neighbour."""
    w, h = im.size; src = im.load(); out = Image.new('RGBA', (w * 2, h * 2)); o = out.load()
    g = lambda x, y: src[min(max(x, 0), w - 1), min(max(y, 0), h - 1)]
    for y in range(h):
        for x in range(w):
            P, A, B, C, D = g(x, y), g(x, y - 1), g(x + 1, y), g(x - 1, y), g(x, y + 1)
            e = [P] * 4
            if C == A and C != D and A != B: e[0] = A
            if A == B and A != C and B != D: e[1] = B
            if D == C and D != B and C != A: e[2] = C
            if B == D and B != A and D != C: e[3] = D
            o[2*x, 2*y], o[2*x+1, 2*y], o[2*x, 2*y+1], o[2*x+1, 2*y+1] = e
    return out

def ring_shade(ramp, dx, dy, r):
    l = (dx * LIGHT[0] + dy * LIGHT[1]) / max(r, 1e-6)
    return ramp[4] if l > .72 else ramp[3] if l > .25 else ramp[2] if l > -.35 else ramp[1]

def disc(d, rim, enamel, beads=True, inner=None):
    """Coin: ink outline, shaded metal rim with beading, ink line, shaded enamel face."""
    im = Image.new('RGBA', (d, d)); p = im.load(); c = d / 2; R = d / 2 - .5
    rimw = 3 if d < 48 else 4
    for y in range(d):
        for x in range(d):
            dx, dy = x + .5 - c, y + .5 - c; r = math.hypot(dx, dy)
            if r > R + .3: continue
            if r > R - 1: p[x, y] = INK; continue
            if r > R - 1 - rimw:
                col = ring_shade(rim, dx, dy, r)
                if beads and abs(r - (R - 1 - rimw / 2)) < .9:
                    a = math.degrees(math.atan2(dy, dx)) % 360
                    if (a % 15) < 6: col = rim[4] if (dx * LIGHT[0] + dy * LIGHT[1]) > 0 else rim[2]
                p[x, y] = col; continue
            if r > R - 2 - rimw: p[x, y] = INK; continue
            if enamel is None: continue
            rr = R - 2 - rimw
            l = (dx * LIGHT[0] + dy * LIGHT[1]) / rr
            v = l * .55 + (1 - r / rr) * .45
            col = enamel[3] if v > .62 else enamel[2] if v > .18 else enamel[1] if v > -.2 else enamel[0]
            hx_, hy_ = dx + rr * .38, dy + rr * .42
            if math.hypot(hx_, hy_) < rr * .14: col = hx('ffffff')
            if r > rr - 1.2 and (dx * LIGHT[0] + dy * LIGHT[1]) < 0: col = enamel[0]
            p[x, y] = col
    return im, R - 2 - rimw

def paste_center(base, icon, dy=0):
    x = (base.width - icon.width) // 2; y = (base.height - icon.height) // 2 + dy
    sh = Image.new('RGBA', icon.size, (0, 0, 0, 0)); sp = sh.load(); ip = icon.load()
    for yy in range(icon.height):
        for xx in range(icon.width):
            if ip[xx, yy][3]: sp[xx, yy] = (13, 11, 20, 150)
    base.alpha_composite(sh, (x, y + 2)); base.alpha_composite(icon, (x, y))

def icon32(name): return epx(Image.open(f'img/ic/{name}.png').convert('RGBA'))

def coin(name, d, enamel, icon=None, icon_scale=32):
    im, _ = disc(d, GOLD, ENAMEL[enamel])
    if icon:
        ic = icon32(icon) if icon_scale == 32 else Image.open(f'img/ic/{icon}.png').convert('RGBA')
        paste_center(im, ic)
    im.save(f'{OUT}/{name}.png')

def medallion(name, d, rim, energy, portrait=None, ready=False, band=4):
    """Ultimate medallion: tier rim, Energy ring (clockwise from 12 o'clock), round portrait."""
    im = Image.new('RGBA', (d, d)); p = im.load(); c = d / 2; R = d / 2 - .5
    ring_lo, ring_hi = R - 4 - band, R - 4      # band: Energy ring width in px (Home medallions use 7)
    for y in range(d):
        for x in range(d):
            dx, dy = x + .5 - c, y + .5 - c; r = math.hypot(dx, dy)
            if r > R + .3: continue
            if r > R - 1: p[x, y] = INK
            elif r > R - 4: p[x, y] = ring_shade(GOLD if ready else rim, dx, dy, r)
            elif r > ring_lo:
                a = (math.degrees(math.atan2(dx, -dy)) + 360) % 360 / 360
                if r > ring_hi - .2 or r < ring_lo + 1.2: p[x, y] = INK
                elif ready: p[x, y] = GOLD[4] if (a * 24) % 1 < .5 else GOLD[3]
                elif a <= energy: p[x, y] = hx('bfe8ff') if r > ring_hi - 1.4 else hx('6fb2e0')
                else: p[x, y] = hx('1f1a2e')
            elif r > ring_lo - 1: p[x, y] = INK
    inner = int(2 * (ring_lo - 1)); off = int(c - inner / 2)
    face = Image.new('RGBA', (inner, inner), hx('3a3350'))
    if portrait:
        pi = Image.open(portrait).convert('RGBA').resize((inner, inner), Image.NEAREST); face.alpha_composite(pi)
    else:
        fp = face.load()
        for y in range(inner):
            for x in range(inner):
                hx_, hy_ = x - inner / 2, y - inner * .38
                if math.hypot(hx_, hy_) < inner * .16 or (y > inner * .55 and abs(x - inner / 2) < inner * .28 + (y - inner * .55) * .5):
                    fp[x, y] = hx('5c5470')
    mask = Image.new('L', (inner, inner)); mp = mask.load()
    for y in range(inner):
        for x in range(inner):
            if math.hypot(x + .5 - inner / 2, y + .5 - inner / 2) <= inner / 2 - .3: mp[x, y] = 255
    im.paste(face, (off, off), mask)
    im.save(f'{OUT}/{name}.png')

def frame(name, w, h, fill=('1f2550', '171b3d'), rim=GOLD, key=False, studs=True):
    """Rectangular plaque/panel: ink outline, 2-px bevelled metal rim, ink line, two-tone fill."""
    im = Image.new('RGBA', (w, h)); p = im.load(); f0, f1 = hx(fill[0]), hx(fill[1])
    for y in range(h):
        for x in range(w):
            e = min(x, y, w - 1 - x, h - 1 - y)
            if e == 0: col = INK
            elif e <= 2:
                top = y <= 2 and x > 0 and x < w - 1; left = x <= 2
                bot = y >= h - 3; right = x >= w - 3
                col = rim[4] if (top and e == 1) else rim[3] if top or left else rim[1] if bot or right else rim[2]
            elif e == 3: col = INK
            else: col = f0 if y < h / 2 else f1
            p[x, y] = col
    if key and w > 40:
        tile = Image.open('img/meander.png').convert('RGBA')
        for x in range(6, w - 6 - tile.width, tile.width): im.alpha_composite(tile, (x, 6))
    if studs and w > 24 and h > 14:
        for sx, sy in ((5, 5), (w - 8, 5), (5, h - 8), (w - 8, h - 8)):
            for yy in range(3):
                for xx in range(3): p[sx + xx, sy + yy] = rim[4] if xx + yy == 0 else rim[3] if xx + yy < 3 else rim[1]
    im.save(f'{OUT}/{name}.png')

def pediment(name, w=300, h=86):
    """Temple-gable wave banner: gold cornice, lapis tympanum with a palmette, box below."""
    im = Image.new('RGBA', (w, h)); p = im.load(); gh = 30
    k = gh / math.hypot(gh, w / 2)                      # horizontal -> perpendicular distance
    for y in range(gh):
        half = (y + 1) / gh * (w / 2)
        for x in range(w):
            dx = abs(x + .5 - w / 2)
            if dx > half + .5: continue
            e = (half - dx) * k + (0 if y > 0 else 0)
            p[x, y] = INK if e < 1 else GOLD[4] if e < 2 and x < w / 2 else GOLD[3] if e < 3 else GOLD[1] if e < 4 else INK if e < 5 else (hx('2a4fb8') if y < gh * .55 else hx('142a6b'))
    for x in range(w):
        p[x, gh - 1] = INK
    frame('_ped_box', w, h - gh + 1, key=True)
    box = Image.open(f'{OUT}/_ped_box.png'); im.alpha_composite(box, (0, gh - 1)); os.remove(f'{OUT}/_ped_box.png')
    # palmette (anthemion) relief in the tympanum
    cx = w // 2
    for i, (dx, dy, col) in enumerate([(0, 14, 4), (-1, 15, 3), (1, 15, 3), (0, 16, 3), (-3, 17, 2), (3, 17, 2), (-1, 18, 3), (1, 18, 3), (0, 19, 4), (-2, 20, 2), (2, 20, 2), (0, 21, 2), (-5, 21, 1), (5, 21, 1), (-4, 22, 2), (4, 22, 2), (0, 22, 1), (-1, 23, 1), (1, 23, 1)]):
        p[cx + dx, dy] = GOLD[col]
    im.save(f'{OUT}/{name}.png')

def altar(name):
    """Summon altar: violet flame in a gold brazier on a fluted marble plinth (112 x 108)."""
    W, H = 112, 108; im = Image.new('RGBA', (W, H)); p = im.load()
    V = [hx(c) for c in ('2a1240', '52206e', '8a3fb0', 'c98ce8', 'ffffff')]
    cx = W / 2; oc, orr = (cx, 34), 22                    # summoning orb
    for y in range(H):
        for x in range(W):
            dx, dy = x + .5 - oc[0], y + .5 - oc[1]; r = math.hypot(dx, dy)
            if r <= orr:
                if r > orr - 1: p[x, y] = INK; continue
                l = (dx * LIGHT[0] + dy * LIGHT[1]) / orr; v = l * .6 + (1 - r / orr) * .5
                col = V[4] if math.hypot(dx + 7, dy + 8) < 3.2 else V[3] if v > .55 else V[2] if v > .15 else V[1] if v > -.25 else V[0]
                if math.hypot(dx - 4, dy - 4) < 6 and v < .4: col = V[1]          # swirl hint
                p[x, y] = col
            elif r < orr + 7 and (int(math.degrees(math.atan2(dy, dx))) // 20 + int(r)) % 3 == 0 and y < 56:
                p[x, y] = V[3] if r < orr + 3 else V[2]                           # glow sparks
    # brazier bowl
    for y in range(56, 70):
        half = 40 - (y - 56) * 1.6
        for x in range(W):
            dx = abs(x + .5 - cx)
            if dx > half + .5: continue
            e = half - dx
            p[x, y] = INK if e < 1 or y in (56, 69) else GOLD[4] if y == 57 else GOLD[3] if y < 60 else GOLD[2] if (x + y) % 7 else GOLD[1]
    for y in range(57, 60):
        for x in range(int(cx - 37), int(cx + 37)):
            if (x // 4 + y) % 2 == 0 and p[x, y] != INK: p[x, y] = GOLD[1]
    # plinth with fluting
    for y in range(70, H):
        for x in range(int(cx - 30), int(cx + 30)):
            e = min(x - (cx - 30), (cx + 30) - 1 - x, y - 70, H - 1 - y)
            if e < 1: p[x, y] = INK; continue
            if y in (73, 74, H - 6, H - 5): p[x, y] = GOLD[3] if y in (73, H - 6) else GOLD[1]; continue
            flute = int(x - (cx - 30)) % 7
            p[x, y] = SILVER[4] if flute == 1 else SILVER[3] if flute in (2, 3) else SILVER[2] if flute in (4, 5) else SILVER[1]
    im.save(f'{OUT}/{name}.png')

if __name__ == '__main__':
    for n, e, ic in [('nav_modes', 'red', 'swords'), ('nav_squad', 'purple', 'helmet'), ('nav_units', 'orange', 'laurel'), ('nav_social', 'green', 'social')]:
        coin(n, 60, e, ic)
    for n, e, ic in [('top_events', 'red', 'star'), ('top_mail', 'navy', 'mail'), ('top_pass', 'gold', 'crown'), ('top_quests', 'purple', 'scroll'), ('top_shop', 'pink', 'gem')]:
        coin(n, 40, e, ic, 16)
    for n, e in [('ctl_pause', 'purple'), ('ctl_speed', 'blue'), ('ctl_auto', 'green'), ('ctl_clip', 'navy')]:
        coin(n, 42, e)
    coin('btm_chat', 48, 'blue', 'chat'); coin('btm_pet', 46, 'navy', 'egg', 16); coin('btm_chest', 52, 'orange', 'chest')
    medallion('med_zeus', 78, GOLD, 1.0, 'img/p_zeus.png', ready=True)
    medallion('med_hoplite', 78, STONE, .4, 'img/p_hoplite.png')
    medallion('med_heracles', 78, SILVER, .7)
    medallion('med_odysseus', 78, BRONZE, .25)
    medallion('med_helper', 64, STONE, .6)
    medallion('med_player', 64, GOLD, .62, 'img/p_zeus.png')
    frame('plq_92x30', 92, 30); frame('plq_66x20', 66, 20); frame('plq_56x18', 56, 18); frame('plq_74x18', 74, 18)
    frame('tablet_282x32', 282, 32); frame('plq_lv_56x20', 56, 20)
    frame('plq_summon_112x26', 112, 26, fill=('f2d065', 'd4a02a'), rim=GOLD)
    pediment('pediment'); altar('altar')
    print(sorted(os.listdir(OUT)))
