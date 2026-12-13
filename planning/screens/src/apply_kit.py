# Re-skins the mockup UI pieces with the PixelLab kit (assets/ui, assets/icons).
# Run after make_ui*.py. Old script-drawn stand-ins are kept in img_standin/.
import glob, os, re
from PIL import Image, ImageDraw
A = '../../assets/'
U = lambda n: Image.open(A + 'ui/ui_' + n + '.png').convert('RGBA')
I = lambda n: Image.open(A + 'icons/' + n + '.png').convert('RGBA')
OUT = 'img/ui/'

def nine(src, w, h, l, t, r, b, strip=0):
    """9-slice with tiled (not stretched) edges and centre, pixel-exact.
    strip > 0: edges and centre repeat a strip that wide from the source's middle,
    so corner ornaments are never repeated along the edges."""
    sw, sh = src.size
    if strip:
        mx, my = sw // 2, sh // 2
        core = Image.new('RGBA', (l + strip + r, t + strip + b))
        core.paste(src.crop((0, 0, l, t)), (0, 0)); core.paste(src.crop((sw - r, 0, sw, t)), (l + strip, 0))
        core.paste(src.crop((0, sh - b, l, sh)), (0, t + strip)); core.paste(src.crop((sw - r, sh - b, sw, sh)), (l + strip, t + strip))
        core.paste(src.crop((mx, 0, mx + strip, t)), (l, 0)); core.paste(src.crop((mx, sh - b, mx + strip, sh)), (l, t + strip))
        core.paste(src.crop((0, my, l, my + strip)), (0, t)); core.paste(src.crop((sw - r, my, sw, my + strip)), (l + strip, t))
        core.paste(src.crop((mx, my, mx + strip, my + strip)), (l, t))
        src = core; sw, sh = src.size
    out = Image.new('RGBA', (w, h))
    def tile(region, x0, y0, x1, y1):
        if x1 <= x0 or y1 <= y0: return
        rw, rh = region.size
        for yy in range(y0, y1, rh):
            for xx in range(x0, x1, rw):
                piece = region.crop((0, 0, min(rw, x1 - xx), min(rh, y1 - yy)))
                out.paste(piece, (xx, yy))
    c = lambda x0, y0, x1, y1: src.crop((x0, y0, x1, y1))
    tile(c(l, t, sw - r, sh - b), l, t, w - r, h - b)
    tile(c(l, 0, sw - r, t), l, 0, w - r, t); tile(c(l, sh - b, sw - r, sh), l, h - b, w - r, h)
    tile(c(0, t, l, sh - b), 0, t, l, h - b); tile(c(sw - r, t, sw, sh - b), w - r, t, w, h - b)
    out.paste(c(0, 0, l, t), (0, 0)); out.paste(c(sw - r, 0, sw, t), (w - r, 0))
    out.paste(c(0, sh - b, l, sh), (0, h - b)); out.paste(c(sw - r, sh - b, sw, sh), (w - r, h - b))
    return out

PANEL = U('panel'); GOLD = U('button'); CARD = U('card')
tab = U('tablet'); tw, th = tab.size
cap = tab.crop((tw - 14, 0, tw, th)); mid = tab.crop((150, 0, 170, th))
NAVY = Image.new('RGBA', (48, th)); NAVY.paste(cap.transpose(Image.FLIP_LEFT_RIGHT), (0, 0)); NAVY.paste(mid, (14, 0)); NAVY.paste(cap, (34, 0))

rows = [0, 1, 2] + [th // 2] * 10 + [th - 3, th - 2, th - 1]
NAVY_SLIM = Image.new('RGBA', (48, len(rows)))
for i, r in enumerate(rows): NAVY_SLIM.paste(NAVY.crop((0, r, 48, r + 1)), (0, i))
def slim(fill, gold=False):
    # thin kit-coloured frame for small plaques: 1 px ink, 2 px gold bevel, 1 px ink, then the fill
    w, h = 16, 16; im = Image.new('RGBA', (w, h), (13, 11, 20, 255)); p = im.load()
    for y in range(1, h - 1):
        for x in range(1, w - 1):
            e = min(x - 1, y - 1, w - 2 - x, h - 2 - y)
            if e == 0: p[x, y] = (242, 208, 101, 255) if (y == 1 or x == 1) else (154, 106, 28, 255)
            elif e == 1: p[x, y] = (212, 160, 42, 255) if (y <= 2 or x <= 2) else (154, 106, 28, 255)
            elif e == 2: p[x, y] = (13, 11, 20, 255)
            else: p[x, y] = fill
    for cx, cy in ((0, 0), (w - 1, 0), (0, h - 1), (w - 1, h - 1)): p[cx, cy] = (0, 0, 0, 0)
    return im
SLIM_NAVY = slim((24, 26, 52, 255)); SLIM_GOLD = slim((196, 130, 62, 255))
RAMPS = {'violet': [(58, 20, 92), (110, 47, 150), (138, 63, 176), (201, 140, 232)],
         'green': [(26, 74, 40), (46, 122, 58), (90, 168, 72), (150, 214, 110)],
         'red': [(92, 22, 20), (163, 38, 30), (224, 80, 42), (255, 154, 60)],
         'stone': [(58, 51, 80), (92, 84, 112), (132, 124, 150), (179, 171, 192)],
         'lapis': [(16, 24, 60), (30, 48, 112), (50, 82, 164), (112, 150, 222)]}   # secondary buttons: blue enamel, same shape as the gold primary
def plate(w, h, fill):
    # level-2 surface (rows, cards, boxes inside a panel): flat plate, no key band, no caps, so it never echoes the panel frame.
    # 1 px ink outline, 1 px muted bronze edge, 1 px lighter top/left highlight, darker bottom/right shade, then the fill.
    im = Image.new('RGBA', (w, h), (13, 11, 20, 255)); px = im.load()
    fr, fg, fb = fill[:3]
    hi = (min(255, fr + 22), min(255, fg + 22), min(255, fb + 30), 255); lo = (max(0, fr - 10), max(0, fg - 10), max(0, fb - 12), 255)
    for y in range(1, h - 1):
        for x in range(1, w - 1):
            if x == 1 or y == 1 or x == w - 2 or y == h - 2: px[x, y] = (122, 85, 52, 255)
            elif y == 2 or x == 2: px[x, y] = hi
            elif y == h - 3 or x == w - 3: px[x, y] = lo
            else: px[x, y] = (fr, fg, fb, 255)
    for cx, cy in ((0, 0), (w - 1, 0), (0, h - 1), (w - 1, h - 1)): px[cx, cy] = (0, 0, 0, 0)
    return im
def recolor_inside(img, l, t, r, b, ramp):
    img = img.copy(); px = img.load(); w, h = img.size
    for y in range(t, h - b):
        for x in range(l, w - r):
            R, G, B, a = px[x, y]
            if a == 0: continue
            lum = (R * 3 + G * 6 + B) / 10 / 255
            px[x, y] = ramp[min(3, int(lum * 4))] + (a,)
    return img

def fit(dst, size, kind):
    w, h = size
    if kind == 'box':
        return plate(w, h, dst)
    if kind == 'panel':
        k = 28 if min(w, h) >= 70 else 14
        return nine(PANEL, w, h, k, k, k, k, strip=2)
    if kind == 'navy':
        if h >= 36: return nine(NAVY, w, h, 14, 8, 14, 8, strip=2)
        return nine(SLIM_NAVY, w, h, 4, 4, 4, 4, strip=2)
    if kind == 'slimgold':
        return nine(SLIM_GOLD, w, h, 4, 4, 4, 4, strip=2)
    if kind == 'gold':
        return nine(GOLD, w, h, 10, 10, 10, 10, strip=2)
    ramp = RAMPS[kind]
    g = nine(GOLD, w, h, 10, 10, 10, 10, strip=2)
    return recolor_inside(g, 5, 5, 5, 5, ramp)

done = 0
for f in sorted(glob.glob(OUT + '*.png')):
    n = os.path.basename(f); size = Image.open(f).size
    kind = None
    if re.match(r'(box|frow|qrow|mrow|crow|hcard|row|stat|pstat|hstage|mopen|tip|bonus|day|plink|chc|set_row|pskill|srow)_', n): kind = 'box'   # level-2 surfaces inside a panel
    elif re.match(r'(pnl|mod|side|hdr|det|fgt|unl|help|prof|inv|age|col)_', n): kind = 'panel'
    elif re.match(r'plq_\d', n) or n.startswith('plq_lv'): kind = 'navy'
    elif n.startswith('plq_summon'): kind = 'slimgold'
    elif n.startswith('btn_navy'): kind = 'lapis'
    elif n.startswith('btn_gold'): kind = 'gold'
    else:
        m = re.match(r'btn_(violet|green|red|stone)_', n)
        if m: kind = m.group(1)
    if kind == 'box':   # keep the builder's fill colour (selected / read / done rows differ)
        src = Image.open(f).convert('RGBA')   # builder's stand-in (or an earlier plate): its centre pixel is the fill
        fit(src.getpixel((size[0] // 2, size[1] // 2)), size, kind).save(f); done += 1
    elif kind:
        fit(None, size, kind).save(f); done += 1

# fixed pieces
U('pediment').save(OUT + 'pediment.png'); nine(NAVY, 282, 32, 14, 8, 14, 8, strip=2).save(OUT + 'tablet_282x32.png'); a_ = U('altar'); c_ = Image.new('RGBA', (112, 108)); c_.alpha_composite(a_.crop((0, 4, 112, 112))); c_.save(OUT + 'altar.png')
U('frieze_greek').save(OUT + 'frieze_compact.png')

# coins with glyphs
def disc(img, cx, cy, r, col):
    d = ImageDraw.Draw(img); d.ellipse((cx - r - 1, cy - r - 1, cx + r + 1, cy + r + 1), fill=(13, 11, 20, 255)); d.ellipse((cx - r, cy - r, cx + r, cy + r), fill=col)
def coin(base, size, glyph, enamel, gsize):
    b = U(base); can = Image.new('RGBA', size); ox = (size[0] - b.width) // 2; oy = (size[1] - b.height) // 2
    can.alpha_composite(b, (max(ox, 0), max(oy, 0)) if ox >= 0 else (0, 0))
    cx, cy = size[0] // 2, size[1] // 2
    disc(can, cx, cy, int(min(size) * 0.33), enamel)
    g = I(glyph)
    if g.size != (gsize, gsize): g = g.resize((gsize, gsize), Image.NEAREST)   # 64-px generated glyphs (ui_bag) scale down
    can.alpha_composite(g, (cx - gsize // 2, cy - gsize // 2)); return can
EN = {'red': (163, 38, 30, 255), 'navy': (20, 42, 107, 255), 'violet': (110, 47, 150, 255), 'green': (46, 122, 58, 255), 'gold': (154, 106, 28, 255)}
for n, g, e in (('nav_modes', 'ui_modes', 'red'), ('nav_squad', 'ui_squad', 'navy'), ('nav_bag', 'ui_bag', 'green'), ('nav_social', 'ui_social', 'violet')):
    coin('coin_lg', (66, 62), g, EN[e], 32).crop((3, 1, 63, 61)).save(OUT + n + '.png')
for n, g, e in (('top_events', 'ui_event', 'red'), ('top_mail', 'ui_mail', 'navy'), ('top_pass', 'ui_pass', 'gold'), ('top_quests', 'ui_quests', 'violet'), ('top_shop', 'ui_shop', 'violet')):
    coin('coin_sm', (42, 42), g, EN[e], 24).crop((1, 1, 41, 41)).save(OUT + n + '.png')
def plain(base, size, enamel):
    b = U(base); can = Image.new('RGBA', size); can.alpha_composite(b, ((size[0] - b.width) // 2, (size[1] - b.height) // 2))
    disc(can, size[0] // 2, size[1] // 2, 16, enamel); return can
for n, e in (('ctl_pause', 'violet'), ('ctl_speed', 'navy'), ('ctl_auto', 'green'), ('ctl_clip', 'navy')):
    plain('coin_sm', (42, 42), EN[e]).save(OUT + n + '.png')
for n, g, e, s in (('btm_chat', 'ui_chat', 'navy', 48), ('btm_chest', 'ui_chest', 'gold', 52), ('btm_pet', 'egg_amduat', 'navy', 46)):
    coin('coin_sm', (s, s), g, EN[e], 24).save(OUT + n + '.png')

# ultimate medallions with real portraits
med = U('medallion_hollow')
def medal(unit, size=78):
    import json
    FACE = json.load(open('img/faces.json'))
    can = Image.new('RGBA', (size, size)); cx, cy = size // 2, size // 2
    spr = Image.open(A + 'units/unit_' + unit + '.png').convert('RGBA')
    fx, fy = FACE[unit]; win = 52
    x0 = max(0, min(128 - win, fx - win // 2)); y0 = max(0, min(128 - win, fy - int(win * .42)))   # eye line at 42 %, as the portraits
    por = spr.crop((x0, y0, x0 + win, y0 + win))
    mask = Image.new('L', por.size, 0); ImageDraw.Draw(mask).ellipse((1, 1, win - 2, win - 2), fill=255)
    bgc = Image.new('RGBA', por.size, (20, 42, 107, 255)); bgc.alpha_composite(por); bgc.putalpha(mask)
    can.alpha_composite(bgc, (cx - win // 2, cy - win // 2)); can.alpha_composite(med, (cx - med.width // 2, cy - med.height // 2)); return can
for u in ('zeus', 'hoplite', 'heracles', 'odysseus'): medal(u).save(OUT + 'med_' + u + '.png')

# icons: 16 px slots get the 32 px art (CSS shows them at 16 UI px = 32 screen px)
ICON = {'abyss': 'el_abyss', 'divine': 'el_divine', 'flame': 'el_flame', 'storm': 'el_storm', 'tide': 'el_tide', 'chat': 'ui_chat', 'chest': 'ui_chest',
        'crown': 'ui_pass', 'cur_gold': 'cur_gold', 'cur_ich': 'cur_ichor', 'cur_off': 'cur_offerings', 'egg': 'egg_amduat', 'gem': 'ui_shop',
        'helmet': 'ui_squad', 'helm16': 'ui_squad', 'laurel': 'ui_units', 'mail': 'ui_mail', 'orb': 'role_mystic', 'scroll': 'cur_xp_scroll',
        'social': 'ui_social', 'star': 'ui_event', 'swords': 'role_striker', 'thread': 'cur_fate_thread', 'ticket': 'cur_raid_ticket',
        'crown32': 'ui_pass', 'cur_gold32': 'cur_gold', 'cur_off32': 'cur_offerings', 'helmet32': 'ui_squad', 'laurel32': 'ui_units',
        'scroll32': 'cur_xp_scroll', 'social32': 'ui_social', 'swords32': 'role_striker', 'thread32': 'cur_fate_thread',
        'bracer': 'gear_titanbane_bracer', 'cuirass': 'gear_titanbane_cuirass'}
for k, v in ICON.items(): I(v).save('img/ic/' + k + '.png')
print('nine-sliced', done, 'pieces; coins, medallions, icons and fixed pieces replaced')
