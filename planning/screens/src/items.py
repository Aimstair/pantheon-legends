"""Reward item frames, three sample styles (owner asked for richer item tiles, 2026-12-13).
  A plinth    : square bevelled frame in the rarity metal, glowing niche, amount on an inner plate
  B medallion : round metal medallion with notched rim, amount on a tab hanging under it
  C niche     : arched temple-niche card with light rays, amount on a striped base plate
item(style, x, y, icon, amount, label, rarity) returns HTML; frames are drawn here as pixel art."""
import math, os
from PIL import Image
from make_ui import hx
INK = hx('0d0b14')
RAMP = {'common': ('1f1a2e', '3a3350', '5c5470', '847c96', 'b3abc0'), 'bronze': ('3d2219', '8f5527', 'c4823e', 'e8b58c', 'f7dcc0'),
        'silver': ('3a3350', '847c96', 'b3abc0', 'dcd6e4', 'ffffff'), 'gold': ('5e3d0f', '9a6a1c', 'd4a02a', 'f2d065', 'fff2b3'),
        'prism': ('2a1240', '52206e', '8a3fb0', 'c98ce8', 'f2d9ff')}
GLOW = {'common': '847c96', 'bronze': 'c4823e', 'silver': 'b3d8ff', 'gold': 'f2d065', 'prism': 'c98ce8'}
def mix(a, b, t): return tuple(int(a[i] + (b[i] - a[i]) * t) for i in range(3)) + (255,)


def gem(p, cx, cy, r, R, glow, k=3):
    """small faceted diamond gem with an ink outline, centred at cx, cy"""
    for dy in range(-k - 1, k + 2):
        for dx in range(-k - 1, k + 2):
            m = abs(dx) + abs(dy)
            if m > k + 1: continue
            col = INK if m == k + 1 else (255, 255, 255, 255) if (dx, dy) == (-1, -1) else hx(glow) if dy < 0 or (dy == 0 and dx < 0) else R[1]
            p[cx + dx, cy + dy] = col

def pedestal(p, cx, top, wid, R):
    """little stone plinth the icon stands on"""
    for row in range(5):
        half = wid // 2 + (row if row < 2 else 2)
        for dx in range(-half, half + 1):
            edge = abs(dx) == half or row in (0, 4)
            p[cx + dx, top + row] = INK if edge else (hx('dcd6e4') if row == 1 else hx('847c96') if row == 2 else hx('5c5470'))

def brackets(p, w, h, R, m=6, L=7, bottom=None):
    bottom = h - 24 if bottom is None else bottom
    for (sx, sy, ex, ey) in ((m, m, 1, 1), (w - 1 - m, m, -1, 1), (m, bottom, 1, -1), (w - 1 - m, bottom, -1, -1)):
        for i in range(L):
            p[sx + ex * i, sy] = R[3]; p[sx, sy + ey * i] = R[3]
            p[sx + ex * i, sy + ey] = R[1] if i else R[3]; p[sx + ex, sy + ey * i] = R[1] if i else R[3]

def plinth(r, w=64, h=64, plate=True):
    R = [hx(c) for c in RAMP[r]]; g = hx(GLOW[r]); im = Image.new('RGBA', (w, h)); p = im.load()
    ph = 14 if w >= 56 else 11; top = h - 5 - ph            # amount plate rows [top, h-5)
    for y in range(h):
        for x in range(w):
            e = min(x, y, w - 1 - x, h - 1 - y)
            if e == 0: c = INK
            elif e <= 3:
                if (x, y) in ((1, 1), (w - 2, 1), (1, h - 2), (w - 2, h - 2)): c = R[4]
                elif y <= 3 or x <= 3: c = R[3] if e > 1 else R[4]
                else: c = R[1] if e > 1 else R[0]
            elif e == 4: c = INK
            else:
                d = math.hypot((x - w / 2) / (w / 2), (y - h * .42) / (h / 2))
                base = mix(hx('241f3d'), hx('120f22'), y / h)
                c = mix(base, g, min(1, max(0, .6 - d) * 1.6))
                if plate and top <= y < h - 5: c = mix(hx('0d0b14'), base, .35)
                if plate and y == top - 1: c = R[2]
            p[x, y] = c
    small = w < 56
    brackets(p, w, h, R, m=5 if small else 6, L=5 if small else 7, bottom=(top - 4) if plate else h - 9)
    pedestal(p, w // 2, (top - 6) if plate else h - 16, int(w * .34), R)
    gem(p, w // 2, 2, 3, R, GLOW[r], 2 if small else 3)
    return im

def medallion(r, n=64):
    R = [hx(c) for c in RAMP[r]]; g = hx(GLOW[r]); im = Image.new('RGBA', (n, n)); p = im.load(); c0 = (n - 1) / 2
    for y in range(n):
        for x in range(n):
            d = math.hypot(x - c0, y - c0); ang = math.atan2(y - c0, x - c0)
            if d > c0 + .5: continue
            if d > c0 - 1: col = INK
            elif d > c0 - 6:
                notch = (int((ang + math.pi) / (2 * math.pi) * 24) % 2 == 0) and d > c0 - 3
                lit = (x + y) < 2 * c0
                col = (R[4] if lit else R[2]) if notch else (R[3] if lit else R[1])
            elif d > c0 - 7: col = INK
            else:
                t = d / (c0 - 7)
                col = mix(mix(hx("2a2450"), hx("15122a"), t), g, min(1, max(0, .65 - t) * 1.4))
            p[x, y] = col
    gem(p, n // 2, 3, 4, R, GLOW[r], 4)
    for a, b in ((-1, 1), (1, 1)):                 # laurel sprigs on the lower rim
        for i in range(5):
            ang = math.pi / 2 + a * (0.5 + i * 0.16); rr = c0 - 3
            px_, py_ = int(c0 + math.cos(ang) * rr), int(c0 + math.sin(ang) * rr)
            for dx, dy in ((0, 0), (a, -1)):
                p[px_ + dx, py_ + dy] = hx('5aa848') if (dx, dy) == (0, 0) else hx('a8dc6a')
    return im

def niche(r, w=60, h=76, plate=True):
    R = [hx(c) for c in RAMP[r]]; g = hx(GLOW[r]); im = Image.new('RGBA', (w, h)); p = im.load(); cx = (w - 1) / 2; ar = w / 2
    def inside(x, y, m):            # arch top (half circle) + rectangle
        if y < ar: return math.hypot(x - cx, y - ar) <= ar - m
        return m <= x <= w - 1 - m and y <= h - 1 - m
    for y in range(h):
        for x in range(w):
            if not inside(x, y, 0): continue
            if not inside(x, y, 1): c = INK
            elif not inside(x, y, 4): c = R[3] if (x < cx and y < h * .6) else R[2] if y < h * .6 else R[1]
            elif not inside(x, y, 5): c = INK
            else:
                ang = math.atan2(y - h * .42, x - cx); ray = (int((ang + math.pi) / (2 * math.pi) * 16) % 2 == 0)
                d = math.hypot((x - cx) / ar, (y - h * .42) / (h * .5))
                base = mix(hx('231d3b'), hx('120f22'), y / h)
                c = mix(base, g, min(1, max(0, .55 - d) * (1.6 if ray else .8)))
                if plate and y >= h - 20: c = mix(hx('0d0b14'), base, .3)
                if plate and (y == h - 21 or y == h - 20): c = R[2] if y == h - 21 else INK
            p[x, y] = c
    gem(p, int(cx), 4, 4, R, GLOW[r], 4)
    pedestal(p, int(cx), h - 26 if plate else h - 14, 22, R)
    for xx in (8, w - 9):                         # fluted pilasters inside the niche
        for y in range(int(ar), h - 22):
            p[xx, y] = R[2] if y % 4 else R[1]; p[xx + (1 if xx < cx else -1), y] = R[1]
    return im

DRAW = {'A': (plinth, 64, 64), 'B': (medallion, 64, 64), 'C': (niche, 60, 76)}
def ensure():
    for st, (f, w, h) in DRAW.items():
        for r in RAMP:
            path = f'img/ui/itf_{st}_{r}.png'
            if not os.path.exists(path): f(r).save(path)
            if st != 'B' and not os.path.exists(f'img/ui/itf_{st}_{r}_np.png'): f(r, plate=False).save(f'img/ui/itf_{st}_{r}_np.png')

def item(style, x, y, icon, amount, label, rarity, label_w=96, icon_px=32):
    """x, y = top-left of the frame. icon: file in img/it or img/ic (path relative to img/)."""
    ensure(); f, w, h = DRAW[style]
    np = '' if (amount or style == 'B') else '_np'
    s = f'<img class="ui" src="img/ui/itf_{style}_{rarity}{np}.png" style="left:{x}px;top:{y}px">'
    iy = y + (10 if style == 'A' else 16 if style == 'B' else 18) + (6 if np else 0)
    s += f'<img class="ui" src="img/{icon}" style="left:{x + (w - icon_px) // 2}px;top:{iy}px;width:{icon_px}px;filter:drop-shadow(0 2px 0 rgba(13,11,20,.6))">'
    if amount:
        if style == 'A':
            s += f'<div class="ctr" style="left:{x + 5}px;top:{y + h - 19}px;width:{w - 10}px;height:14px"><span class="N ol" style="font-size:13px;line-height:1">{amount}</span></div>'
        elif style == 'B':
            s += (f'<div class="ctr" style="left:{x + 8}px;top:{y + h - 8}px;width:{w - 16}px;height:16px;background:#1f1a2e;border:2px solid #0d0b14;'
                  f'box-shadow:inset 0 0 0 1px #{RAMP[rarity][2]}"><span class="N ol" style="font-size:13px;line-height:1">{amount}</span></div>')
        else:
            s += f'<div class="ctr" style="left:{x + 5}px;top:{y + h - 19}px;width:{w - 10}px;height:14px"><span class="N ol" style="font-size:13px;line-height:1">{amount}</span></div>'
    if label:
        ly = y + h + (12 if style == 'B' else 4)
        s += f'<div class="ctr" style="left:{x + w // 2 - label_w // 2}px;top:{ly}px;width:{label_w}px;height:16px"><span class="L ol" style="font-size:12px;text-transform:none;line-height:1">{label}</span></div>'
    return s

# ---- style A everywhere: drop-in replacement for the old rw_* reward tiles ----
RW = {'rw_bronze': 'bronze', 'rw_silver': 'silver', 'rw_gold': 'gold', 'rw_prism': 'prism'}
ICON = {'cur_off': 'it/cur_offerings.png', 'cur_gold': 'it/cur_gold.png', 'scroll': 'it/cur_xp_scroll.png', 'gem': 'it/cur_ore.png',
        'thread': 'it/cur_fate_thread.png', 'divine': 'it/cur_divine_core.png', 'egg': 'it/cur_beast_spirit.png',
        'ticket': 'it/cur_raid_ticket.png', 'cur_ich': 'it/cur_ichor.png', 'crown': 'ic/crown32.png', 'perseus32': 'ic/perseus32.png'}
def icon_for(icon, label=''):
    label = label or ''
    if '/' in icon: return icon
    if icon == 'orb': return 'ic/orb.png' if 'Relic' in label else 'it/cur_eternal_dust.png'
    if icon == 'laurel': return 'it/sigil_norse.png' if 'Norse' in label else 'it/sigil_greek.png'
    return ICON.get(icon, f'ic/{icon}.png')

def frame_a(rarity, size, plate=True):
    name = f'img/ui/itf_A{size}_{rarity}{"" if plate else "_np"}.png'
    if not os.path.exists(name): plinth(rarity, size, size, plate).save(name)
    return name[4:]

def rtile_a(x, y, frm, icon, n, label=None, dim=False, first=False, size=56, label_w=88, label_px=10):
    """Old call signature: frm = rw_gold etc., icon = old ic name. Draws a style A tile of `size` at x, y."""
    r = RW.get(frm.replace('_56', '').replace('_40', ''), 'common'); ip = 32 if size >= 56 else 24
    op = 'opacity:.45;' if dim else ''
    s = f'<img class="ui" src="img/{frame_a(r, size, bool(n))}" style="left:{x}px;top:{y}px;{op}">'
    ph = 14 if size >= 56 else 11
    iy = y + (7 if size >= 56 else 5) + (0 if n else 6)
    s += f'<img class="ui" src="img/{icon_for(icon, label)}" style="left:{x + (size - ip) // 2}px;top:{iy}px;width:{ip}px;height:{ip}px;{op}filter:drop-shadow(0 2px 0 rgba(13,11,20,.6))">'
    if n:
        fs = 12 if size >= 56 else 10
        s += f'<div class="ctr" style="left:{x + 5}px;top:{y + size - 5 - ph}px;width:{size - 10}px;height:{ph}px;{op}"><span class="N ol" style="font-size:{fs}px;line-height:1;letter-spacing:0">{n}</span></div>'
    if label:
        if len(label) > 15: label_px = min(label_px, 9); label_w = max(label_w, 98)   # long names shrink a step instead of spilling
        s += f'<div class="ctr" style="left:{x + size // 2 - label_w // 2}px;top:{y + size + 4}px;width:{label_w}px;height:14px"><span class="L" style="font-size:{label_px}px;line-height:1;color:var(--n5);text-transform:none;white-space:nowrap">{label}</span></div>'
    if first:
        s += f'<div class="badge3" style="left:{x - 6}px;top:{y - 7}px;width:28px;height:16px;background:var(--g3)"><span class="N" style="font-size:10px;line-height:1;color:var(--ink)">1st</span></div>'
    return s
