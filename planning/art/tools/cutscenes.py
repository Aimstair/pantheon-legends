"""Rare-pull summon cutscenes, v2: camera moves, the unit's own ultimate effects, eye cut-in, impact reveal.

Run:  python3 art/tools/cutscenes.py
Writes art/wip/cutscenes/god_zeus.gif, god_zeus_shiny.gif, primordial_kronos.gif and cutscenes_sheet.png.
Built only from existing assets (unit showcases, backgrounds, effect packs) plus scripted light, so every
God and Primordial (and skin) can get one without new generated art. Runs at 20 fps.
"""
import os, sys, math, random, json
from PIL import Image, ImageDraw, ImageFont, ImageFilter, ImageChops
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), 'brand'))
import loading as L
from launch_transitions import jag, bolt_line

ROOT = L.ROOT; A = ROOT + 'assets/'
OUT = ROOT + 'art/wip/cutscenes/'
UW, UH = 960, 540; CX, CY = UW // 2, UH // 2
FPS = 20
H = L.H; INK = L.INK; NAVY = L.NAVY; GOLD = L.GOLD; ICE = L.ICE
VIOLET = [H(c) for c in ['#ffffff', '#c98ce8', '#8a3fb0', '#52206e', '#2a1240']]
WHITE = (255, 255, 255, 255)
F_NAME = ImageFont.truetype(A + 'fonts/Silkscreen-Bold.ttf', 32)
F_STAMP = ImageFont.truetype(A + 'fonts/Silkscreen-Bold.ttf', 56)
F_SUB = ImageFont.truetype(A + 'fonts/PixelifySans.ttf', 16)

# per-unit data: eye band on the 256 px showcase, realm backgrounds, signature effect
UNITS = {
    'zeus':   dict(title='King of Olympus', tier='GOD', stars=4, eyes=(108, 86, 208, 114), eye_spot=(150, 103), bg='bg_othrys_b', ult='ult_aegis_storm', ult_parts=('part-bolt_strike', 'part-lightning_arcs')),
    'kronos': dict(title='Titan of Ages', tier='PRIMORDIAL', stars=5, eyes=(95, 84, 205, 108), eye_rect=(128, 91, 170, 102), bg='bg_othrys_boss', ult='ult_scythe_ages'),
}


# ------------------------------------------------------------------ helpers
def canvas(col=INK):
    return Image.new('RGBA', (UW, UH), col)


def sprite(name, shiny=False, k=2):
    im = Image.open(A + f'units/unit_{name}_256{"_shiny" if shiny else ""}.png').convert('RGBA')
    return im.resize((im.width * k, im.height * k), Image.NEAREST)


SPR_X, SPR_Y = CX - 256, -16          # 512 px sprite, top-left on the UI grid


def place(c, spr, scale=1.0, dy=0):
    if scale != 1.0:
        w = int(spr.width * scale); h = int(spr.height * scale)
        s = spr.resize((w, h), Image.NEAREST)
        c.alpha_composite(s, (CX - w // 2, SPR_Y + 512 - h + dy))
    else:
        c.alpha_composite(spr, (SPR_X, SPR_Y + dy))


def tint(spr, col, a=255):
    s = Image.new('RGBA', spr.size, col[:3] + (a,)); s.putalpha(ImageChops.multiply(spr.split()[3], Image.new('L', spr.size, a)))
    return s


def glow_outline(spr, col, r=9, a=160):
    m = spr.split()[3].point(lambda v: 255 if v > 0 else 0).filter(ImageFilter.MaxFilter(r))
    m = ImageChops.subtract(m, spr.split()[3].point(lambda v: 255 if v > 0 else 0))
    g = Image.new('RGBA', spr.size, col[:3] + (0,)); g.putalpha(m.point(lambda v: v * a // 255))
    return g


def cam(img, zoom=1.0, cx=CX, cy=CY, shake=(0, 0)):
    if zoom != 1.0:
        w = UW / zoom; h = UH / zoom
        x0 = min(max(cx - w / 2, 0), UW - w); y0 = min(max(cy - h / 2, 0), UH - h)
        img = img.crop((int(x0), int(y0), int(x0 + w), int(y0 + h))).resize((UW, UH), Image.NEAREST)
    if shake != (0, 0):
        s = canvas(); s.alpha_composite(img, shake); img = s
    return img


def flash(c, col, a):
    c.alpha_composite(Image.new('RGBA', (UW, UH), col[:3] + (int(a),)))


def text(c, s, font, cx, cy, fill=WHITE, ol=2):
    d = ImageDraw.Draw(c); d.fontmode = '1'
    l, t, r, b = d.textbbox((0, 0), s, font=font)
    x = round(cx - (r - l) / 2 - l); y = round(cy - (b - t) / 2 - t)
    for dx in range(-ol, ol + 1):
        for dy in range(-ol, ol + 2):
            if dx or dy:
                d.text((x + dx, y + dy), s, font=font, fill=INK)
    d.text((x, y), s, font=font, fill=fill)


def text_layer(s, font, fill, ol=2):
    tmp = Image.new('RGBA', (900, 120)); text(tmp, s, font, 450, 60, fill, ol)
    return tmp.crop(tmp.getbbox())


def stamp(c, layer, cx, cy, scale):
    w = max(1, int(layer.width * scale)); h = max(1, int(layer.height * scale))
    c.alpha_composite(layer.resize((w, h), Image.NEAREST), (cx - w // 2, cy - h // 2))


def vfx(name, clip='whole'):
    d = A + f'vfx/{name}/pack/'; m = json.load(open(d + 'manifest.json'))
    c = [c for c in m['clips'] if c['name'] == clip][0]
    fw, fh = c['frame']['w'], c['frame']['h']; fr = []
    for sh in c['sheets']:
        im = Image.open(d + sh['file']).convert('RGBA')
        for k in range(sh['frames']):
            col, row = k % sh['columns'], k // sh['columns']
            fr.append(im.crop((col * fw, row * fh, col * fw + fw, row * fh + fh)))
    return fr, (c['offset']['x'], c['offset']['y'])


def vfx_parts(name, parts):
    """Compose chosen part clips into one frame list on the effect's whole canvas."""
    d = A + f'vfx/{name}/pack/'; m = json.load(open(d + 'manifest.json'))
    W, Hh = m['canvas']['w'], m['canvas']['h']; ax, ay = m['anchor']['x'], m['anchor']['y']
    out = [Image.new('RGBA', (W, Hh)) for _ in range(m['frames'])]
    for c in m['clips']:
        if c['name'] not in parts: continue
        fr, off = vfx(name, c['name']); s0 = c.get('start_frame', 0)
        for k, f in enumerate(fr):
            if s0 + k < len(out): out[s0 + k].alpha_composite(f, (ax + off[0], ay + off[1]))
    return out, (-ax, -ay)


def put_vfx(c, frame, off, ax, ay, k=2):
    f = frame.resize((frame.width * k, frame.height * k), Image.NEAREST)
    c.alpha_composite(f, (ax + off[0] * k, ay + off[1] * k))


def ease(t):
    t = min(1, max(0, t)); return 1 - (1 - t) ** 3


def star(size, fill, outline=INK):
    im = Image.new('RGBA', (size + 4, size + 4)); d = ImageDraw.Draw(im); c = (size + 4) / 2
    pts = []
    for k in range(10):
        r = size / 2 if k % 2 == 0 else size / 4.6
        a = -math.pi / 2 + k * math.pi / 5
        pts.append((c + r * math.cos(a), c + r * math.sin(a)))
    d.polygon(pts, fill=outline)
    pts2 = [(c + (x - c) * 0.78, c + (y - c) * 0.78) for x, y in pts]
    d.polygon(pts2, fill=fill)
    d.polygon([(c + (x - c) * 0.4, c + (y - c) * 0.4 - 1) for x, y in pts], fill=WHITE[:3] + (200,))
    return im


def focus_lines(c, rnd, col=WHITE, n=70, rin=(170, 320), a=170, cx=CX, cy=CY):
    o = Image.new('RGBA', (UW, UH)); d = ImageDraw.Draw(o)
    for _ in range(n):
        ang = rnd.uniform(0, 2 * math.pi); r0 = rnd.uniform(*rin); w = rnd.uniform(0.006, 0.02)
        d.polygon([(cx + r0 * math.cos(ang), cy + r0 * math.sin(ang)),
                   (cx + 900 * math.cos(ang - w), cy + 900 * math.sin(ang - w)),
                   (cx + 900 * math.cos(ang + w), cy + 900 * math.sin(ang + w))], fill=col[:3] + (a,))
    c.alpha_composite(o)


def rays(c, t, col, n=14, alpha=60, cx=CX, cy=230, spin=0.03):
    o = Image.new('RGBA', (UW, UH)); d = ImageDraw.Draw(o); a0 = t * spin
    for k in range(n):
        a = a0 + k * 2 * math.pi / n
        d.polygon([(cx, cy), (cx + 900 * math.cos(a - 0.08), cy + 900 * math.sin(a - 0.08)),
                   (cx + 900 * math.cos(a + 0.08), cy + 900 * math.sin(a + 0.08))], fill=col[:3] + (alpha,))
    c.alpha_composite(o)


def sparkles(c, t, seed, cols, n=26, area=(220, 30, 740, 470), speed=1.0):
    rnd = random.Random(seed); d = ImageDraw.Draw(c)
    for k in range(n):
        x = rnd.randint(area[0], area[2]); y0 = rnd.randint(area[1], area[3]); sp = rnd.uniform(1.5, 4) * speed
        y = area[3] - ((area[3] - y0 + t * sp * 3) % (area[3] - area[1]))
        s = rnd.choice((2, 2, 4)); col = rnd.choice(cols)
        if (t + k) % 8 < 6:
            d.rectangle((x, y, x + s - 1, y + s - 1), fill=col)
            if s == 4 and (t + k) % 8 == 0:
                d.rectangle((x - 5, y + 1, x + 8, y + 2), fill=col); d.rectangle((x + 1, y - 5, x + 2, y + 8), fill=col)


def ring(c, cx, cy, r, col, a, w=4, flat=0.32):
    o = Image.new('RGBA', (UW, UH)); d = ImageDraw.Draw(o)
    d.ellipse((cx - r, cy - r * flat, cx + r, cy + r * flat), outline=col[:3] + (int(a),), width=w)
    c.alpha_composite(o)


def summon_circle(t, col, progress=1.0, size=520):
    """Rotating rune circle seen in perspective (returned flattened)."""
    im = Image.new('RGBA', (size, size)); d = ImageDraw.Draw(im); c = size / 2
    end = -90 + 360 * progress
    for r, w in ((size / 2 - 6, 5), (size / 2 - 26, 3), (size / 2 - 96, 3)):
        d.arc((c - r, c - r, c + r, c + r), -90, end, fill=col[0], width=w)
    rot = t * 0.06
    for k in range(36):                                     # ticks
        a = rot + k * math.pi / 18
        if (math.degrees(a - rot) % 360) / 360 > progress: continue
        r1, r2 = size / 2 - 26, size / 2 - 40
        d.line((c + r1 * math.cos(a), c + r1 * math.sin(a), c + r2 * math.cos(a), c + r2 * math.sin(a)), fill=col[1], width=3)
    rnd = random.Random(4)
    for k in range(12):                                     # runes
        a = -rot * 1.5 + k * math.pi / 6; r = size / 2 - 62
        x, y = c + r * math.cos(a), c + r * math.sin(a)
        for _ in range(4):
            dx, dy = rnd.randint(-6, 4), rnd.randint(-6, 4)
            d.rectangle((x + dx, y + dy, x + dx + 3, y + dy + 1 + rnd.randint(0, 5)), fill=col[0])
    if progress > 0.5:                                      # hexagram
        for o in (0, math.pi):
            a0 = rot * -2 + o; r = size / 2 - 100
            pts = [(c + r * math.cos(a0 + k * 2 * math.pi / 3), c + r * math.sin(a0 + k * 2 * math.pi / 3)) for k in range(3)]
            d.polygon(pts, outline=col[1], width=3)
    return im.resize((size, int(size * 0.3)), Image.NEAREST)


def eye_band(name, box, mode='normal', k=6, keep_rect=None):
    im = Image.open(A + f'units/unit_{name}_256.png').convert('RGBA').crop(box)
    im = im.resize((im.width * k, im.height * k), Image.NEAREST)
    if mode == 'glow':                                      # darkness, only the eyes burn
        px = im.load(); keep = Image.new('L', im.size, 0); kp = keep.load()
        for y in range(im.height):
            for x in range(im.width):
                r, g, b, a = px[x, y]
                inside = keep_rect is None or (keep_rect[0] <= box[0] + x // k <= keep_rect[2] and keep_rect[1] <= box[1] + y // k <= keep_rect[3])
                if inside and r > 225 and g > 180 and b < 125 and a > 0:
                    kp[x, y] = 255
                else:
                    px[x, y] = (r // 14, g // 14, b // 11, a)
        glow = Image.new('RGBA', im.size, GOLD[1][:3] + (0,)); glow.putalpha(keep.filter(ImageFilter.GaussianBlur(10)))
        im.alpha_composite(glow); im.alpha_composite(glow)
    return im


def band_frame(c, eyes, slide, rnd, col, h=None):
    h = h or eyes.height + 24; y = CY - h // 2 - 20
    o = Image.new('RGBA', (UW, h), INK); d = ImageDraw.Draw(o)
    for _ in range(26):                                      # horizontal speed lines
        yy = rnd.randint(4, h - 6); x0 = rnd.randint(-200, UW); ln = rnd.randint(80, 360)
        d.rectangle((x0, yy, x0 + ln, yy + rnd.choice((1, 2))), fill=col[:3] + (rnd.randint(40, 110),))
    o.alpha_composite(eyes, ((UW - eyes.width) // 2, (h - eyes.height) // 2))
    d.rectangle((0, 0, UW, 3), fill=col); d.rectangle((0, h - 4, UW, h - 1), fill=col)
    c.alpha_composite(o, (int(slide), y))


def name_plate(c, info, name, tier_col, i, slide_frames=5):
    """Dark gold-framed plate; name letters stamp in one at a time; tier stars pop on the top edge."""
    w, h = 520, 112; x = CX - w // 2; y = 416 + int(150 * (1 - ease(i / slide_frames)))
    d = ImageDraw.Draw(c)
    d.rectangle((x - 2, y - 2, x + w + 1, y + h + 1), fill=INK)
    d.rectangle((x, y, x + w - 1, y + h - 1), fill=GOLD[2])
    d.rectangle((x + 3, y + 3, x + w - 4, y + h - 4), fill=INK)
    d.rectangle((x + 4, y + 4, x + w - 5, y + h - 5), fill=NAVY)
    d.line((x + 3, y + 3, x + w - 4, y + 3), fill=GOLD[1])
    if i < slide_frames: return
    j = i - slide_frames
    text(c, info['tier_label'], F_SUB, CX, y + 24, fill=tier_col, ol=1)
    full = name.upper(); n = min(len(full), j // 2 + 1)        # one letter every 2 frames
    lay = text_layer(full, F_NAME, WHITE)
    adv = [F_NAME.getlength(full[:k]) for k in range(len(full) + 1)]
    tot = adv[-1]; x0 = CX - lay.width // 2; sc = lay.width / max(1, tot)
    for k in range(n):
        a, b = int(adv[k] * sc), int(adv[k + 1] * sc) + (4 if k == len(full) - 1 else 0)
        piece = lay.crop((a, 0, b, lay.height))
        newest = (k == n - 1) and (j % 2 == 0) and j // 2 < len(full)
        if newest:
            stamp(c, piece, x0 + (a + b) // 2, y + 56, 1.8)
        else:
            c.alpha_composite(piece, (x0 + a, y + 56 - lay.height // 2))
    if j > 2 * len(full):
        text(c, info['title'], F_SUB, CX, y + 88, fill=(220, 214, 228, 255), ol=1)
    s0 = 2 * len(full) + 2                                     # stars after the name
    ns = info['stars']; sw = 36
    for k in range(ns):
        jj = j - s0 - 2 * k
        if jj < 0: continue
        sc2 = 1.6 if jj == 0 else (1.2 if jj == 1 else 1.0)
        st = star(int(32 * sc2), info['star_col'])
        c.alpha_composite(st, (CX - (ns * sw) // 2 + k * sw + sw // 2 - st.width // 2, y - st.height // 2))


def tap_hint(c, t):
    if (t // 8) % 2 == 0:
        text(c, 'Tap to continue', F_SUB, UW - 90, 20, fill=(220, 214, 228, 255), ol=1)


def storm_clouds(t, seed=7):
    o = Image.new('RGBA', (UW, UH)); d = ImageDraw.Draw(o); rnd = random.Random(seed)
    for _ in range(46):
        x = rnd.randint(-120, UW + 120); y = rnd.randint(-60, 200); r = rnd.randint(50, 110); v = rnd.uniform(0.5, 2)
        xx = (x + t * v) % (UW + 240) - 120
        d.ellipse((xx - r, y - r * 0.6, xx + r, y + r * 0.6), fill=rnd.choice((H('#3a3350'), H('#2a2440'), H('#1f1a2e'))))
    return o



# ------------------------------------------------------------------ shiny glimmer and sheen
def edge_points(spr, step=3):
    a = spr.split()[3].point(lambda v: 255 if v > 0 else 0)
    e = ImageChops.subtract(a, a.filter(ImageFilter.MinFilter(3)))
    px = e.load(); pts = []
    for y in range(0, spr.height, step):
        for x in range(0, spr.width, step):
            if px[x, y]: pts.append((x, y))
    return pts


def glint(d, x, y, size, col):
    """Four-point star glint: long cross, short diagonals, white core."""
    if size <= 0: return
    d.rectangle((x - size, y, x + size, y + 1), fill=col); d.rectangle((x, y - size, x + 1, y + size), fill=col)
    k = max(1, size // 3)
    for i in range(1, k + 1):
        for sx, sy in ((1, 1), (-1, 1), (1, -1), (-1, -1)):
            d.point((x + sx * i, y + sy * i), fill=col)
    d.rectangle((x - 1, y - 1, x + 2, y + 2), fill=WHITE)


GLIM_COLS = [WHITE, H('#bfe8ff'), H('#ffd6f5'), H('#fff2b3'), H('#c9f5e4')]
GLIM_SIZES = [3, 7, 12, 16, 11, 6, 2]


def glimmer(c, t, pts, seed, density=6, ox=None, oy=None, burst=False):
    """Glints popping around the unit's outline. burst=True starts many at once."""
    ox = SPR_X if ox is None else ox; oy = SPR_Y if oy is None else oy
    d = ImageDraw.Draw(c); rnd = random.Random(seed)
    n = 60 if burst else 140
    for k in range(n):
        x, y = rnd.choice(pts); x += rnd.randint(-14, 14); y += rnd.randint(-14, 14)
        period = rnd.randint(14, 30) if not burst else 999
        start = rnd.randint(0, 8) if burst else rnd.randint(0, period)
        age = (t - start) % period if not burst else t - start
        if k % max(1, 140 // (density * 4)) and not burst: continue
        if 0 <= age < len(GLIM_SIZES):
            glint(d, ox + x, oy + y, GLIM_SIZES[age], GLIM_COLS[k % len(GLIM_COLS)])


def sheen(c, spr, t, period=6, ox=None, oy=None):
    """A diagonal band of white light sweeping across the sprite, masked to its shape."""
    ox = SPR_X if ox is None else ox; oy = SPR_Y if oy is None else oy
    if not 0 <= t < period: return
    band = Image.new('L', spr.size, 0); d = ImageDraw.Draw(band)
    x = -200 + (spr.width + 400) * t / (period - 1)
    d.polygon([(x, 0), (x + 70, 0), (x - 130, spr.height), (x - 200, spr.height)], fill=170)
    d.polygon([(x + 90, 0), (x + 110, 0), (x - 90, spr.height), (x - 110, spr.height)], fill=120)
    m = ImageChops.multiply(band, spr.split()[3])
    w = Image.new('RGBA', spr.size, (255, 255, 255, 0)); w.putalpha(m)
    c.alpha_composite(w, (ox, oy))


def light_pillar(c, t, top, base=470, w=100, cx=CX, cols=None):
    """Living beam of light: wavy layered edges, white core, helix ribbons, rings racing up, sparks."""
    cols = cols or GOLD
    o = Image.new('RGBA', (UW, UH)); d = ImageDraw.Draw(o)
    top = int(top)
    for wk, col, a in ((1.9, cols[3], 70), (1.45, cols[2], 130), (1.0, cols[1], 230), (0.62, cols[0], 255), (0.28, WHITE, 255)):
        for y in range(max(top, -8), base, 4):
            wob = 0.86 + 0.1 * math.sin(y * 0.045 + t * 1.3) + 0.04 * math.sin(y * 0.17 - t * 2.1)
            head = min(1, (y - top) / 60) if top > -60 else 1           # the tip narrows to a point
            hw = w * wk * wob * (0.35 + 0.65 * head) / 2
            d.rectangle((cx - hw, y, cx + hw, y + 3), fill=col[:3] + (a,))
    c.alpha_composite(o)
    d = ImageDraw.Draw(c)
    for ph in (0, math.pi):                                            # two helix ribbons
        for y in range(max(top + 20, 0), base, 6):
            a = y * 0.035 - t * 0.9 + ph; x = cx + w * 0.75 * math.sin(a)
            front = math.cos(a) > 0
            d.rectangle((x - 2, y, x + 2, y + 4), fill=(WHITE if front else cols[2]))
    for k in range(4):                                                 # rings racing up the beam
        span = base - max(top, 0); 
        if span < 80: break
        y = base - ((t * 70 + k * span / 4) % span)
        rw = w * (1.1 + 0.25 * (1 - (base - y) / span))
        d.ellipse((cx - rw, y - rw * 0.18, cx + rw, y + rw * 0.18), outline=cols[0], width=3)
    rnd = random.Random(int(t * 7))
    for _ in range(30):                                                # sparks streaming upward
        x = cx + rnd.uniform(-1.4, 1.4) * w; y = rnd.randint(max(top, 0), base)
        d.rectangle((x, y, x + 2, y + rnd.choice((4, 8, 12))), fill=rnd.choice((WHITE, cols[0], cols[1])))
    if top > -40:                                                      # blazing tip
        glint(d, cx, max(top, 4), 28 + (t % 2) * 8, WHITE)


F_NUM = ImageFont.truetype(A + 'fonts/Silkscreen-Bold.ttf', 24)
NUMERALS = ['XII', 'I', 'II', 'III', 'IV', 'V', 'VI', 'VII', 'VIII', 'IX', 'X', 'XI']
CLK = 300                                           # clock layer is 600 x 600, centre (300, 300)


def hand(d, ang, length, width, col, tail=0.18):
    c = CLK; ca, sa = math.cos(ang), math.sin(ang); px, py = -sa, ca
    tip = (c + length * ca, c + length * sa); back = (c - length * tail * ca, c - length * tail * sa)
    mid = (c + length * 0.62 * ca, c + length * 0.62 * sa)
    d.polygon([back, (mid[0] + px * width, mid[1] + py * width), tip, (mid[0] - px * width, mid[1] - py * width)], fill=col)
    d.ellipse((back[0] - width, back[1] - width, back[0] + width, back[1] + width), fill=col)


def ornate_clock(h_ang, m_ang, gear, ghosts=(), grey=False):
    im = Image.new('RGBA', (600, 600)); d = ImageDraw.Draw(im); c = CLK
    for k in range(24):                                       # outer gear teeth, turning
        a = gear + k * math.pi / 12
        pts = [(c + 262 * math.cos(a + e), c + 262 * math.sin(a + e)) for e in (-0.07, 0.07)] + \
              [(c + 290 * math.cos(a + e), c + 290 * math.sin(a + e)) for e in (0.045, -0.045)]
        d.polygon(pts, fill=GOLD[3])
    d.ellipse((c - 266, c - 266, c + 266, c + 266), fill=GOLD[2])
    d.ellipse((c - 256, c - 256, c + 256, c + 256), fill=GOLD[3])
    for r, col in ((248, H('#1a1428')), (200, H('#221a36')), (120, H('#2a2142'))):   # face, darker rim
        d.ellipse((c - r, c - r, c + r, c + r), fill=col)
    d.ellipse((c - 248, c - 248, c + 248, c + 248), outline=GOLD[1], width=3)
    d.ellipse((c - 168, c - 168, c + 168, c + 168), outline=GOLD[3], width=2)
    for k in range(60):                                       # minute ticks
        a = k * math.pi / 30; r1 = 240; r2 = 226 if k % 5 else 214
        d.line((c + r1 * math.cos(a), c + r1 * math.sin(a), c + r2 * math.cos(a), c + r2 * math.sin(a)), fill=GOLD[1] if k % 5 == 0 else GOLD[2], width=4 if k % 5 == 0 else 2)
    d.fontmode = '1'
    for k, n in enumerate(NUMERALS):                          # roman numerals
        a = -math.pi / 2 + k * math.pi / 6; x, y = c + 188 * math.cos(a), c + 188 * math.sin(a)
        l, t, r, b = d.textbbox((0, 0), n, font=F_NUM)
        d.text((x - (r - l) / 2 - l + 2, y - (b - t) / 2 - t + 2), n, font=F_NUM, fill=INK)
        d.text((x - (r - l) / 2 - l, y - (b - t) / 2 - t), n, font=F_NUM, fill=GOLD[0])
    for k in range(8):                                        # inner gear, counter-turning
        a = -gear * 1.7 + k * math.pi / 4
        d.rectangle((c + 70 * math.cos(a) - 6, c + 70 * math.sin(a) - 6, c + 70 * math.cos(a) + 6, c + 70 * math.sin(a) + 6), fill=GOLD[3])
    d.ellipse((c - 66, c - 66, c + 66, c + 66), outline=GOLD[2], width=5)
    for k, (ha, ma) in enumerate(ghosts):                     # afterimages of the hands
        g = Image.new('RGBA', (600, 600)); gd = ImageDraw.Draw(g)
        hand(gd, ma, 220, 9, VIOLET[1][:3] + (110 - k * 25,)); hand(gd, ha, 150, 13, VIOLET[2][:3] + (110 - k * 25,))
        im.alpha_composite(g)
    hand(d, m_ang, 220, 9, GOLD[1]); hand(d, h_ang, 150, 13, GOLD[0])
    d.ellipse((c - 16, c - 16, c + 16, c + 16), fill=GOLD[2]); d.ellipse((c - 8, c - 8, c + 8, c + 8), fill=VIOLET[1])
    if grey:
        a = im.split()[3]; im = im.convert('L').convert('RGBA'); im.putalpha(a)
        v = Image.new('RGBA', im.size, VIOLET[4][:3] + (90,)); v.putalpha(a.point(lambda x: x * 90 // 255)); im.alpha_composite(v)
    return im


def spiderweb(seed=31, n=9, R=330):
    rnd = random.Random(seed); angs = [k * 2 * math.pi / n + rnd.uniform(-0.25, 0.25) for k in range(n)]
    radial = [jag(rnd, CLK, CLK, CLK + int(R * math.cos(a)), CLK + int(R * math.sin(a)), step=18, amp=12) for a in angs]
    rings = []
    for r in (64, 130, 205, 280):
        for k in range(n):
            if rnd.random() < 0.25: continue
            a1, a2 = angs[k], angs[(k + 1) % n] + (2 * math.pi if k == n - 1 else 0)
            pts = []
            for j in range(6):
                a = a1 + (a2 - a1) * j / 5; rr = r + rnd.uniform(-9, 9)
                pts.append((CLK + rr * math.cos(a), CLK + rr * math.sin(a)))
            rings.append((r / R, pts))
    branches = []
    for pts in radial:
        for _ in range(2):
            j = rnd.randint(3, len(pts) - 2); x, y = pts[j]; a = rnd.uniform(0, 2 * math.pi)
            branches.append((j / len(pts), jag(rnd, int(x), int(y), int(x + 50 * math.cos(a)), int(y + 50 * math.sin(a)), step=10, amp=6)))
    return angs, radial, rings, branches


WEB = spiderweb()


def crack_layer(p):
    """Glass cracks grown to progress p (0..1): violet light leaks through dark fissures."""
    angs, radial, rings, branches = WEB
    lines = [pts[:max(2, int(len(pts) * min(1, p * 1.25)))] for pts in radial]
    lines += [pts for r, pts in rings if p > r + 0.12]
    lines += [pts for r, pts in branches if p * 1.25 > r + 0.15]
    glow = Image.new('RGBA', (600, 600)); g = ImageDraw.Draw(glow)
    for ln in lines: g.line(ln, fill=VIOLET[1][:3] + (220,), width=12)
    glow = glow.filter(ImageFilter.GaussianBlur(6))
    core = Image.new('RGBA', (600, 600)); d = ImageDraw.Draw(core)
    for ln in lines:
        d.line([(x + 1, y + 1) for x, y in ln], fill=INK, width=4)
        d.line(ln, fill=VIOLET[0], width=2)
    glow.alpha_composite(core)
    return glow


def displace(layer, p, seed=5):
    """Shift the wedges between radial cracks slightly apart, so the glass reads as broken."""
    angs = WEB[0]; rnd = random.Random(seed); out = Image.new('RGBA', layer.size)
    for k in range(len(angs)):
        a1, a2 = angs[k], angs[(k + 1) % len(angs)] + (2 * math.pi if k == len(angs) - 1 else 0)
        m = Image.new('L', layer.size, 0)
        ImageDraw.Draw(m).polygon([(CLK, CLK)] + [(CLK + 420 * math.cos(a1 + (a2 - a1) * j / 6), CLK + 420 * math.sin(a1 + (a2 - a1) * j / 6)) for j in range(7)], fill=255)
        piece = Image.new('RGBA', layer.size); piece.paste(layer, (0, 0), m)
        mid = (a1 + a2) / 2; dist = p * rnd.uniform(3, 10)
        out.alpha_composite(piece, (int(dist * math.cos(mid)), int(dist * math.sin(mid))))
    return out


# ------------------------------------------------------------------ the Kronos slash
def circle3(p1, p2, p3):
    ax, ay = p1; bx, by = p2; cx, cy = p3
    d = 2 * (ax * (by - cy) + bx * (cy - ay) + cx * (ay - by))
    ux = ((ax * ax + ay * ay) * (by - cy) + (bx * bx + by * by) * (cy - ay) + (cx * cx + cy * cy) * (ay - by)) / d
    uy = ((ax * ax + ay * ay) * (cx - bx) + (bx * bx + by * by) * (ax - cx) + (cx * cx + cy * cy) * (bx - ax)) / d
    return ux, uy, math.hypot(ax - ux, ay - uy)


SLASH = circle3((-60, 120), (480, 292), (1020, 372))      # the cut runs along this circle


def slash_arc(c, head, trail=0.6, width=130, alpha=1.0):
    """Crescent blade of light: head angle fraction 0..1 along the on-screen arc, tapering trail."""
    ux, uy, R = SLASH
    a0 = math.atan2(120 - uy, -60 - ux); a1 = math.atan2(372 - uy, 1020 - ux)
    o = Image.new('RGBA', (UW, UH)); d = ImageDraw.Draw(o)
    N = 60
    for layer, (wk, col) in enumerate(((1.9, VIOLET[3][:3] + (110,)), (1.35, VIOLET[2][:3] + (200,)), (1.0, GOLD[1][:3] + (255,)), (0.55, GOLD[0][:3] + (255,)), (0.22, WHITE))):
        outer, inner = [], []
        for k in range(N + 1):
            f = head - trail * (k / N)
            if f < 0: break
            a = a0 + (a1 - a0) * min(1, f)
            taper = (1 - k / N) ** 0.8 * min(1, (k + 2) / 6)
            w = width * wk * taper
            outer.append((ux + (R + w * 0.35) * math.cos(a), uy + (R + w * 0.35) * math.sin(a)))
            inner.append((ux + (R - w * 0.65) * math.cos(a), uy + (R - w * 0.65) * math.sin(a)))
        if len(outer) > 2:
            d.polygon(outer + inner[::-1], fill=col[:3] + (int(col[3] * alpha),))
    c.alpha_composite(o)


def slash_line(c, a=255, w=3, glow=True):
    ux, uy, R = SLASH; o = Image.new('RGBA', (UW, UH)); d = ImageDraw.Draw(o)
    pts = []
    for x in range(-40, UW + 41, 8):
        y = uy + math.sqrt(max(0, R * R - (x - ux) ** 2)); pts.append((x, y))
    if glow:
        d.line(pts, fill=VIOLET[1][:3] + (int(a * 0.5),), width=w * 6)
        d.line(pts, fill=GOLD[0][:3] + (a,), width=w * 2)
    d.line(pts, fill=WHITE[:3] + (a,), width=w)
    c.alpha_composite(o)


def below_slash_mask():
    ux, uy, R = SLASH; m = Image.new('L', (UW, UH), 0); d = ImageDraw.Draw(m)
    d.ellipse((ux - R, uy - R, ux + R, uy + R), fill=255)
    return ImageChops.invert(m)       # 255 = above the cut line (outside circle is below in screen terms? fixed below)


# ------------------------------------------------------------------ God
def god(name, shiny=False):
    info = dict(UNITS[name]); info['tier_label'] = 'GOD  ·  SHINY' if shiny else 'GOD'
    info['star_col'] = ICE[1] if shiny else GOLD[1]
    spr = sprite(name, shiny); sil = tint(spr, INK); rim = glow_outline(spr, ICE[1] if not shiny else WHITE, 5, 255)
    ult, off = vfx_parts(info['ult'], info['ult_parts']) if info.get('ult_parts') else vfx(info['ult'])
    start = Image.open(ROOT + 'screens/03-summon.png').convert('RGBA').resize((UW, UH), Image.NEAREST)
    realm = L.dim(L.world_bg(info['bg'], 80), 140)
    stormbg = L.dim(L.world_bg(info['bg'], 80), 225)
    f = []; rnd = random.Random(11)
    parts = [(rnd.uniform(0, 6.28), rnd.uniform(260, 520), rnd.uniform(0.15, 0.3), rnd.choice(GOLD[:3])) for _ in range(90)]

    # A  altar darkens, rune circle draws itself, gold motes spiral in (0.9 s)
    for i in range(18):
        c = Image.blend(start, canvas(), min(1, i / 5))
        circ = summon_circle(i, GOLD, progress=ease(i / 14)); c.alpha_composite(circ, (CX - circ.width // 2, 430 - circ.height // 2))
        d = ImageDraw.Draw(c)
        for a0, r0, sp, col in parts:
            k = i / 30; r = r0 * (1 - k) ** 1.4; a = a0 + i * sp
            x, y = CX + r * math.cos(a), 300 + r * math.sin(a) * 0.6
            d.rectangle((x, y, x + 3, y + 3), fill=col)
        f.append(cam(c, 1 + 0.004 * i))
    # B  orb gathers power, focus lines, rising shake (0.8 s)
    for i in range(16):
        c = canvas(); circ = summon_circle(18 + i, GOLD); c.alpha_composite(circ, (CX - circ.width // 2, 430 - circ.height // 2))
        focus_lines(c, random.Random(100 + i), GOLD[0], n=40 + i * 3, a=90 + i * 6, cy=300)
        d = ImageDraw.Draw(c)
        for a0, r0, sp, col in parts:
            k = (18 + i) / 30; r = max(0, r0 * (1 - min(1, k)) ** 1.4); a = a0 + (18 + i) * sp
            x, y = CX + r * math.cos(a), 300 + r * math.sin(a) * 0.6
            d.rectangle((x, y, x + 3, y + 3), fill=col)
        R = 6 + i * 3 + (3 if i % 2 else 0)
        for rr, col in ((R + 18, GOLD[3]), (R + 9, GOLD[2]), (R, GOLD[1]), (R * 0.55, GOLD[0]), (R * 0.25, WHITE)):
            d.ellipse((CX - rr, 300 - rr, CX + rr, 300 + rr), fill=col)
        sh = (rnd.randint(-i // 4, i // 4), rnd.randint(-i // 4, i // 4))
        f.append(cam(c, 1.07 + 0.004 * i, shake=sh))
    # C  the orb squashes, then launches skyward as a living beam; the sky bursts white (0.9 s)
    def orb(d, R, sx=1.0, sy=1.0, y=300):
        for rr, col in ((R + 18, GOLD[3]), (R + 9, GOLD[2]), (R, GOLD[1]), (R * 0.55, GOLD[0]), (R * 0.25, WHITE)):
            d.ellipse((CX - rr * sx, y - rr * sy, CX + rr * sx, y + rr * sy), fill=col)
    for i in range(3):                                   # anticipation: squash and flare
        c = canvas(); circ = summon_circle(34 + i, [WHITE, GOLD[0]]); c.alpha_composite(circ, (CX - circ.width // 2, 430 - circ.height // 2))
        d = ImageDraw.Draw(c); orb(d, 52, 1 + 0.18 * (i + 1), 1 - 0.14 * (i + 1), 300 + 6 * i)
        focus_lines(c, random.Random(700 + i), GOLD[0], n=90, a=170, cy=300)
        f.append(cam(c, 1.13, cy=300, shake=(rnd.randint(-5, 5), rnd.randint(-5, 5))))
    for i in range(14):                                  # launch, hold, burst
        c = canvas(); circ = summon_circle(37 + i, [WHITE, GOLD[0]]); c.alpha_composite(circ, (CX - circ.width // 2, 430 - circ.height // 2))
        k = ease(i / 5); top = 330 - k * 420; w = 40 + 80 * k
        rays(c, i, GOLD[1], n=12, alpha=40 + i * 4, cx=CX, cy=440, spin=0.05)
        ring(c, CX, 440, 60 + i * 34, GOLD[0], max(0, 230 - i * 16), w=5)
        light_pillar(c, i, top, base=450, w=w)
        if i >= 9:                                       # the beam hits the sky: flare, then white floods down
            k2 = (i - 9) / 4
            g = Image.new('L', (UW, UH), 0); gd = ImageDraw.Draw(g)
            for y in range(0, UH, 6):
                gd.rectangle((0, y, UW, y + 5), fill=int(255 * max(0, min(1, k2 * 1.6 - y / UH))))
            wl = Image.new('RGBA', (UW, UH), WHITE); wl.putalpha(g); c.alpha_composite(wl)
            rays(c, i, WHITE, n=16, alpha=int(120 * (1 - k2 / 2)), cx=CX, cy=0, spin=0.08)
        z = 1.13 - 0.1 * k; cy = 300 - 120 * k
        f.append(cam(c, z, cy=cy, shake=(rnd.randint(-7, 7), rnd.randint(-4, 4)) if i < 6 else (0, 0)))
    f.append(canvas(WHITE)); f.append(canvas(WHITE))
    # D  storm signature: clouds roll in, the unit's own ultimate strikes 3 times,
    #    each flash shows the silhouette (1.4 s)
    strikes = [(2, -170), (10, 170), (18, 0)]
    for i in range(28):
        c = stormbg.copy(); c.alpha_composite(storm_clouds(i)); d = ImageDraw.Draw(c)
        lit = any(2 <= i - s <= 5 for s, _ in strikes)
        for s, dx in strikes:
            k = i - s
            if 0 <= k < len(ult):
                put_vfx(c, ult[k], off, CX + dx, 500)
        if lit:
            c.alpha_composite(rim, (SPR_X, SPR_Y)); c.alpha_composite(sil, (SPR_X, SPR_Y))
            if any(i == s + 2 for s, _ in strikes): flash(c, ICE[1], 140)
        f.append(cam(c, 1.0, shake=(rnd.randint(-8, 8), rnd.randint(-5, 5)) if lit else (0, 0)))
    # E  eye cut-in: a band slides across the frozen frame (0.8 s)
    frozen = L.dim(f[-1], 120); eyes = eye_band(name, info['eyes'])
    if shiny: eyes = Image.open(A + f'units/unit_{name}_256_shiny.png').convert('RGBA').crop(info['eyes']).resize((600, 168), Image.NEAREST)
    for i in range(16):
        c = frozen.copy()
        x = UW * (1 - ease(i / 4)) if i < 4 else (0 if i < 12 else -UW * ease((i - 12) / 4))
        band_frame(c, eyes, x, random.Random(200 + i), ICE[1] if name == 'zeus' else GOLD[1])
        if 6 <= i <= 9:                                     # eye glint
            d = ImageDraw.Draw(c); ex, ey = info['eye_spot']; gx = (UW - eyes.width) // 2 + (ex - info['eyes'][0]) * 6; gy = CY - 20 - eyes.height // 2 + 12 + (ey - info['eyes'][1]) * 6
            s = 10 if i in (7, 8) else 5
            d.rectangle((gx - s, gy - 1, gx + s, gy + 1), fill=WHITE); d.rectangle((gx - 1, gy - s, gx + 1, gy + s), fill=WHITE)
        f.append(c)
    # F  impact reveal: flash, scale pop, shockwave and dust, decaying shake (0.9 s)
    dust = [(rnd.uniform(-1, 1), rnd.uniform(0.2, 1)) for _ in range(40)]
    pts = edge_points(spr) if shiny else None
    for i in range(18):
        c = realm.copy(); rays(c, i, (ICE[1] if shiny else GOLD[1]), alpha=50)
        place(c, spr, scale=[1.3, 1.18, 1.08, 1.02][i] if i < 4 else 1.0, dy=-int(6 * math.sin(i / 3)) if i > 4 else 0)
        ring(c, CX, 488, 40 + i * 40, WHITE if i < 6 else GOLD[0], max(0, 255 - i * 16), w=6)
        ring(c, CX, 488, 20 + i * 26, GOLD[1], max(0, 220 - i * 18), w=3)
        d = ImageDraw.Draw(c)
        for vx, vy in dust:
            x = CX + vx * i * 26; y = 490 - vy * i * 10 + i * i * 0.6
            if i < 14: d.rectangle((x, y, x + 5, y + 4), fill=H('#9c8a74'))
        if shiny and i >= 2:
            glimmer(c, i - 2, pts, 77, burst=True); glimmer(c, i, pts, 78, density=8); sheen(c, spr, i - 4, period=7)
        if i < 2: flash(c, WHITE, 255 - i * 90)
        if name == 'zeus' and i < 10:                       # stray arcs off the body
            rr = random.Random(300 + i)
            for _ in range(2):
                x0 = rr.randint(300, 660); y0 = rr.randint(120, 400)
                bolt_line(c, jag(rr, x0, y0, x0 + rr.randint(-60, 60), y0 + rr.randint(30, 70), step=10, amp=8))
        sh = int(14 * (1 - i / 10)) if i < 10 else 0
        f.append(cam(c, shake=(rnd.randint(-sh, sh), rnd.randint(-sh, sh)) if sh else (0, 0)))
    # G  name plate, letters stamp in, stars pop, idle hold (2.6 s)
    for i in range(52):
        t = 18 + i; c = realm.copy(); rays(c, t, (ICE[1] if shiny else GOLD[1]), alpha=50)
        place(c, spr, dy=-int(round(4 * math.sin(t / 5))))
        sparkles(c, t, 9, (WHITE, ICE[1], GOLD[0], VIOLET[1]) if shiny else (GOLD[0], GOLD[1], WHITE), n=40 if shiny else 24)
        if shiny:
            glimmer(c, 18 + i, pts, 78, density=8); sheen(c, spr, (i + 12) % 40, period=7)
        name_plate(c, info, name, ICE[1] if shiny else GOLD[0], i)
        if shiny and 8 <= i < 14:                            # prismatic burst on the SHINY tag
            ring(c, CX, 440, 30 + (i - 8) * 40, WHITE, 255 - (i - 8) * 40, w=3, flat=1)
        if i >= 30: tap_hint(c, i)
        f.append(c)
    return f


# ------------------------------------------------------------------ Primordial
def primordial(name):
    info = dict(UNITS[name]); info['tier_label'] = 'PRIMORDIAL'; info['star_col'] = VIOLET[1]
    spr = sprite(name); sil = tint(spr, INK)
    ult, off = vfx(info['ult'])
    start = Image.open(ROOT + 'screens/03-summon.png').convert('RGBA').resize((UW, UH), Image.NEAREST)
    arena = L.world_bg(info['bg'], 80); arena = L.dim(arena, 110); arena.alpha_composite(Image.new('RGBA', (UW, UH), VIOLET[3][:3] + (110,)))
    f = []; rnd = random.Random(23)

    def clock(t, a=255, speed=0.0, cracked=0.0):
        o = Image.new('RGBA', (UW, UH)); d = ImageDraw.Draw(o); R = 230; cy = 260
        d.ellipse((CX - R, cy - R, CX + R, cy + R), outline=GOLD[2][:3] + (a,), width=8)
        d.ellipse((CX - R + 18, cy - R + 18, CX + R - 18, cy + R - 18), outline=GOLD[3][:3] + (a,), width=3)
        for k in range(12):
            ang = k * math.pi / 6; r1, r2 = R - 26, R - (56 if k % 3 == 0 else 40)
            d.line((CX + r1 * math.cos(ang), cy + r1 * math.sin(ang), CX + r2 * math.cos(ang), cy + r2 * math.sin(ang)), fill=GOLD[1][:3] + (a,), width=6 if k % 3 == 0 else 3)
        h1 = -t * speed; h2 = -t * speed * 12
        d.line((CX, cy, CX + 110 * math.cos(h1), cy + 110 * math.sin(h1)), fill=GOLD[0][:3] + (a,), width=10)
        d.line((CX, cy, CX + 170 * math.cos(h2), cy + 170 * math.sin(h2)), fill=GOLD[1][:3] + (a,), width=6)
        d.ellipse((CX - 14, cy - 14, CX + 14, cy + 14), fill=GOLD[2][:3] + (a,))
        if cracked:
            rr = random.Random(31)
            for k in range(9):
                ang = k * 2 * math.pi / 9 + 0.2
                pts = jag(rr, CX, cy, CX + int(R * 1.3 * math.cos(ang)), cy + int(R * 1.3 * math.sin(ang)), step=20, amp=14)
                bolt_line(o, pts[:max(2, int(len(pts) * cracked))], core=WHITE, glow=VIOLET[1], edge=VIOLET[2])
        return o

    # A  the summon screen drains of colour, then black (0.5 s)
    grey = start.convert('L').convert('RGBA')
    for i in range(10):
        c = Image.blend(start, grey, min(1, i / 4)); flash(c, INK, min(255, i * 30)); f.append(c)
    # B  silence, two violet heartbeats (0.9 s)
    for i in range(18):
        c = canvas(); k = i % 9
        if k < 6:
            ring(c, CX, CY, 20 + k * 70, VIOLET[2], 200 - k * 34, w=4, flat=1)
            v = Image.new('RGBA', (UW, UH), VIOLET[4][:3] + (max(0, 90 - k * 18),)); c.alpha_composite(v)
        f.append(c)
    # C  an ornate clock rises; time runs backwards faster and faster; the hands snap still,
    #    colour drains, and the glass cracks in three bursts with violet light leaking through (2.0 s)
    h_ang = -math.pi / 2 + 0.4; m_ang = -math.pi / 2 + 2.2; gear = 0.0; hist = []
    chips = [(rnd.uniform(-1, 1), rnd.uniform(-1, 1), rnd.uniform(2, 6)) for _ in range(30)]
    for i in range(40):
        c = canvas()
        if i < 22:                                       # fade in, spin backwards, accelerating
            sp = 0.03 + (i / 21) ** 2.2 * 0.75
            m_ang -= sp; h_ang -= sp / 12 * 3; gear += sp * 0.4
            hist = [(h_ang, m_ang)] + hist[:3]
            lay = ornate_clock(h_ang, m_ang, gear, ghosts=hist[1:] if i > 8 else ())
            if i < 8: lay.putalpha(lay.split()[3].point(lambda v, i=i: v * (i + 1) // 8))
            if i > 10:
                focus_lines(c, random.Random(400 + i), VIOLET[1], n=20 + i * 2, a=50 + i * 4, cy=260)
            ox = rnd.randint(-(i // 6), i // 6) if i > 12 else 0
            c.alpha_composite(lay, (CX - CLK + ox, 260 - CLK))
            sh = (i - 12) // 3 if i > 12 else 0
            f.append(cam(c, 1 + i * 0.004, cy=260, shake=(rnd.randint(-sh, sh), rnd.randint(-sh, sh)) if sh else (0, 0)))
        elif i < 25:                                     # the hands snap still; colour drains; silence
            lay = ornate_clock(h_ang, m_ang, gear, grey=(i > 22))
            c.alpha_composite(lay, (CX - CLK, 260 - CLK))
            if i == 22: ring(c, CX, 260, 30, WHITE, 255, w=6, flat=1)
            f.append(cam(c, 1.09, cy=260))
        else:                                            # three crack bursts, each with a jolt
            j = i - 25; p = [0.28, 0.3, 0.32, 0.34, 0.62, 0.64, 0.66, 0.68, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0][j]
            burst = j in (0, 4, 8)
            lay = ornate_clock(h_ang, m_ang, gear, grey=True)
            lay = displace(lay, p * (1 + j / 14)); lay.alpha_composite(crack_layer(p))
            c.alpha_composite(lay, (CX - CLK, 260 - CLK))
            d = ImageDraw.Draw(c)
            for vx, vy, sp in chips:                     # glass chips falling from the cracks
                if j >= 8:
                    t2 = j - 8; x = CX + vx * 220 + vx * t2 * 6; y = 260 + vy * 200 + t2 * t2 * sp * 0.8
                    d.polygon([(x, y), (x + 6, y + 2), (x + 2, y + 7)], fill=VIOLET[1] if sp > 4 else H('#dcd6e4'))
            if burst:                                    # the burst lights the cracks, not the whole screen
                hot = crack_layer(p); c.alpha_composite(hot, (CX - CLK, 260 - CLK)); c.alpha_composite(hot, (CX - CLK, 260 - CLK))
                ring(c, CX, 260, 40, WHITE, 230, w=4, flat=1)
            sh = 12 if burst else (5 if j in (1, 5, 9) else 0)
            f.append(cam(c, 1.09 + j * 0.003, cy=260, shake=(rnd.randint(-sh, sh), rnd.randint(-sh, sh)) if sh else (0, 0)))
    # D  the frame shatters into shards that fly out over a swirling void (0.6 s)
    broken = f[-1]
    def vortex(t):
        o = canvas(H('#0a0612')); d = ImageDraw.Draw(o)
        for arm in range(5):
            for k in range(140):
                r = 4 + k * 4.2; a = arm * 2 * math.pi / 5 + k * 0.08 - t * 0.12
                x, y = CX + r * math.cos(a), CY + r * math.sin(a) * 0.8
                s = 2 + k // 40; col = VIOLET[1] if k % 7 == 0 else (VIOLET[2] if k % 3 else VIOLET[3])
                d.rectangle((x, y, x + s, y + s), fill=col)
        return o
    angs = sorted(rnd.uniform(0, 2 * math.pi) for _ in range(14))
    shards = []
    for k in range(len(angs)):
        a1, a2 = angs[k], angs[(k + 1) % len(angs)] + (2 * math.pi if k == len(angs) - 1 else 0)
        poly = [(CX, 260), (CX + 900 * math.cos(a1), 260 + 900 * math.sin(a1)), (CX + 900 * math.cos(a2), 260 + 900 * math.sin(a2))]
        m = Image.new('L', (UW, UH), 0); ImageDraw.Draw(m).polygon(poly, fill=255)
        piece = Image.new('RGBA', (UW, UH)); piece.paste(broken, (0, 0), m)
        bb = piece.getbbox()
        if bb: shards.append((piece.crop(bb), bb, (a1 + a2) / 2, rnd.uniform(-25, 25)))
    for i in range(12):
        c = vortex(i)
        for img, bb, ang, rot in shards:
            dist = (i ** 1.6) * 9; r = img.rotate(rot * i / 12, expand=True, resample=Image.NEAREST)
            if i > 6: r.putalpha(r.split()[3].point(lambda v, i=i: v * (12 - i) // 6))
            x = bb[0] + dist * math.cos(ang) - (r.width - img.width) // 2; y = bb[1] + dist * math.sin(ang) - (r.height - img.height) // 2
            c.alpha_composite(r, (int(x), int(y)))
        if i == 0: flash(c, WHITE, 200)
        f.append(cam(c, shake=(rnd.randint(-10, 10), rnd.randint(-6, 6)) if i < 5 else (0, 0)))
    # E  in the void, only his eyes burn (1.0 s)
    eyes = eye_band(name, info['eyes'], mode='glow', keep_rect=info['eye_rect'])
    for i in range(20):
        c = vortex(12 + i); a = min(255, i * 40)
        e = eyes.copy(); e.putalpha(e.split()[3].point(lambda v, a=a: v * a // 255))
        c.alpha_composite(e, ((UW - e.width) // 2, CY - e.height // 2 - 20))
        f.append(cam(c, 1 + i * 0.01))
    # F  a colossal crescent of light sweeps across the screen; the cut glows, then the screen splits open (1.3 s)
    base = f[-1]; ux, uy, R = SLASH
    sparks = [(rnd.uniform(0, 1), rnd.uniform(-1, 1), rnd.uniform(3, 9)) for _ in range(70)]
    # wind-up: the eyes flare, the void pulls in
    for i in range(4):
        c = base.copy(); flash(c, GOLD[0], 30 + i * 25); focus_lines(c, random.Random(600 + i), GOLD[0], n=50, a=90 + i * 30)
        f.append(cam(c, 1.0 + 0.01 * i))
    for i in range(8):                                    # the blade sweeps left to right
        c = base.copy(); h = ease((i + 1) / 7) * 1.05
        slash_arc(c, head=h - 0.16, width=90, alpha=0.35); slash_arc(c, head=h - 0.08, width=110, alpha=0.6)
        slash_arc(c, head=h)
        if i >= 2: flash(c, VIOLET[4], 40)
        f.append(cam(c, shake=(rnd.randint(-6, 6), rnd.randint(-4, 4)) if i > 2 else (0, 0)))
    for i in range(6):                                    # the cut line burns, sparks shed off it
        c = base.copy(); slash_line(c, a=255, w=4 if i < 3 else 3)
        d = ImageDraw.Draw(c)
        for fx, side, sp in sparks:
            x = -40 + fx * (UW + 80); y = uy + math.sqrt(max(0, R * R - (x - ux) ** 2)) + side * sp * (i + 1) * 3
            d.rectangle((x, y, x + 3, y + 3), fill=GOLD[0] if side > 0 else VIOLET[1])
        if i == 0: flash(c, WHITE, 200)
        f.append(cam(c, shake=(rnd.randint(-10, 10), rnd.randint(-6, 6)) if i < 3 else (0, 0)))
    cut = base.copy(); slash_line(cut, a=255, w=3)
    inside = Image.new('L', (UW, UH), 0); ImageDraw.Draw(inside).ellipse((ux - R, uy - R, ux + R, uy + R), fill=255)
    for i in range(10):                                   # the two halves part along the curve, light pours out
        c = arena.copy(); place(c, sil); gap = int(ease(i / 8) * 320)
        top = Image.new('RGBA', (UW, UH)); top.paste(cut, (0, 0), inside)          # inside the circle = above the cut
        bot = Image.new('RGBA', (UW, UH)); bot.paste(cut, (0, 0), ImageChops.invert(inside))
        if i < 4:
            g = Image.new('RGBA', (UW, UH), VIOLET[0][:3] + (int(220 * (1 - i / 4)),)); c.alpha_composite(g)
        c.alpha_composite(top, (0, -gap)); c.alpha_composite(bot, (0, gap))
        f.append(c)
    # G  camera pulls back from his face; violet aura flickers; debris rises (0.9 s)
    aura = glow_outline(spr, VIOLET[1], 13, 255)
    debris = [(rnd.randint(180, 780), rnd.randint(200, 540), rnd.uniform(2, 6), rnd.choice((H('#3a3350'), VIOLET[2], VIOLET[3]))) for _ in range(40)]
    big_clock = clock(0, 70, 0.02)
    for i in range(18):
        t = i; c = arena.copy(); bc = ornate_clock(-t * 0.02, -t * 0.24, t * 0.01); bc.putalpha(bc.split()[3].point(lambda v: v * 60 // 255)); c.alpha_composite(bc, (CX - CLK, 250 - CLK))
        a = aura.copy(); a.putalpha(a.split()[3].point(lambda v, k=random.Random(500 + i).randint(150, 255): v * k // 255))
        c.alpha_composite(a, (SPR_X, SPR_Y)); place(c, Image.blend(sil, spr, min(1, i / 4)))
        d = ImageDraw.Draw(c)
        for x, y, sp, col in debris:
            yy = y - t * sp * 2; d.rectangle((x, yy, x + 5, yy + 5), fill=col)
        z = 1 + 0.45 * (1 - ease(i / 14)); cx = CX + 44 * (1 - ease(i / 14)); cy = CY - 78 * (1 - ease(i / 14))
        f.append(cam(c, z, cx, cy))
    # H  PRIMORDIAL slams in, then the plate; long hold (3.0 s)
    stamp_lay = text_layer('PRIMORDIAL', F_STAMP, VIOLET[1], ol=3)
    for i in range(80):
        t = 18 + i; c = arena.copy(); bc = ornate_clock(-t * 0.02, -t * 0.24, t * 0.01); bc.putalpha(bc.split()[3].point(lambda v: v * 55 // 255)); c.alpha_composite(bc, (CX - CLK, 250 - CLK))
        rays(c, t, VIOLET[1], n=10, alpha=40, spin=-0.02)
        a = aura.copy(); a.putalpha(a.split()[3].point(lambda v, k=random.Random(500 + t).randint(150, 255): v * k // 255))
        c.alpha_composite(a, (SPR_X, SPR_Y)); place(c, spr, dy=-int(round(4 * math.sin(t / 6))))
        d = ImageDraw.Draw(c)
        for x, y, sp, col in debris:
            yy = 540 - ((540 - y + t * sp * 2) % 400); d.rectangle((x, yy, x + 5, yy + 5), fill=col)
        sparkles(c, t, 5, (VIOLET[0], VIOLET[1], GOLD[0]), n=24)
        if i < 26:
            sc = [3.0, 2.0, 1.3, 1.05][i] if i < 4 else 1.0
            lay = stamp_lay
            if i >= 20:
                lay = stamp_lay.copy(); lay.putalpha(lay.split()[3].point(lambda v, i=i: v * (26 - i) // 6))
            bar = Image.new('RGBA', (UW, 96), INK[:3] + (150 if i < 20 else 150 * (26 - i) // 6,)); c.alpha_composite(bar, (0, CY - 48))
            stamp(c, lay, CX, CY, sc)
        if i == 3: flash(c, WHITE, 170)
        if i >= 26: name_plate(c, info, name, VIOLET[1], i - 26)
        if i >= 60: tap_hint(c, i)
        sh = (rnd.randint(-12, 12), rnd.randint(-8, 8)) if 3 <= i < 7 else (0, 0)
        f.append(cam(c, shake=sh))
    return f


def save(frames, path, hold_last=800):
    pal = [fr.convert('RGB').quantize(colors=255, method=Image.MEDIANCUT, dither=Image.NONE) for fr in frames]
    dur = [1000 // FPS] * len(frames); dur[-1] = hold_last
    pal[0].save(path, save_all=True, append_images=pal[1:], duration=dur, loop=0, optimize=False, disposal=1)


def main():
    os.makedirs(OUT, exist_ok=True)
    jobs = [('god_zeus', god('zeus')), ('god_zeus_shiny', god('zeus', shiny=True)), ('primordial_kronos', primordial('kronos'))]
    sheet = []
    for name, fr in jobs:
        save(fr, OUT + f'{name}.gif')
        n = len(fr); idx = [int(n * p) for p in (0.08, 0.17, 0.3, 0.42, 0.5, 0.6, 0.72, 0.99)]
        sheet.append([fr[i].convert('RGB').resize((240, 135)) for i in idx])
        print(name, n, 'frames', round(n / FPS, 1), 's')
    S = Image.new('RGB', (8 * 244 + 4, len(sheet) * 139 + 4), (20, 18, 30))
    for r, row in enumerate(sheet):
        for k, t in enumerate(row):
            S.paste(t, (4 + k * 244, 4 + r * 139))
    S.save(OUT + 'cutscenes_sheet.png')


if __name__ == '__main__':
    main()
