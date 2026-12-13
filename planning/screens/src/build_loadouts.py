# Squad screen (05): the owner chose loadout sample B 'Frieze & Scroll' on 2026-12-12 (no top tabs).
# Samples A (Temple Alcoves) and C (Formation Board) are kept as code only, not written out.
import math
from PIL import Image
import make_ui as M
from make_ui import hx, INK, GOLD, SILVER, BRONZE, STONE, PRISM, frame
from make_ui2 import button, TIER, tab
import build_screens as B   # reuses HEAD/TAIL/img/txt/ctxt/btn/header/cur/stars/world_strip (also rebuilds 02-08)
from build_screens import write, ctr, HEAD, TAIL, img, txt, ctxt, btn, header, cur, stars, world_strip, numfix

OUT = 'img/ui'
CARD_BG = {1: ('2b2d48', '20223a'), 2: ('3a2a2a', '2a1e1e'), 3: ('2e3550', '222840'), 4: ('3a3320', '2a2416'), 5: ('3a2350', '28183a')}

def silhouette(w, h, tier):
    """Full-body stand-in figure, tinted by tier (until PixelLab art exists)."""
    im = Image.new('RGBA', (w, h)); p = im.load(); ramp = TIER[tier]; cx = w / 2
    for y in range(h):
        for x in range(w):
            dx = x + .5 - cx; t = y / h
            head = math.hypot(dx, y - h * .16) < w * .13
            body = .27 < t < .66 and abs(dx) < w * (.13 + (t - .27) * .25)
            legs = t >= .66 and (abs(dx - w * .08) < w * .06 or abs(dx + w * .08) < w * .06)
            if head or body or legs:
                p[x, y] = ramp[2] if dx < -w * .04 else ramp[1]
    # outline
    q = im.copy(); qp = q.load()
    for y in range(h):
        for x in range(w):
            if p[x, y][3] == 0 and any(0 <= x + a < w and 0 <= y + b < h and p[x + a, y + b][3] for a, b in ((1, 0), (-1, 0), (0, 1), (0, -1))):
                qp[x, y] = INK
    return q

def unit_art(kind, w, h, tier):
    import os
    if kind and os.path.exists(f'img/u/{kind}.png'):
        sp = Image.open(f'img/u/{kind}.png').convert('RGBA')
        bb = sp.getbbox(); sp = sp.crop(bb); s = min(w / sp.width, h / sp.height)
        return sp.resize((max(1, int(sp.width * s)), max(1, int(sp.height * s))), Image.NEAREST)
    return silhouette(int(w * .7), h, tier)

def stele(name, w, h, tier, kind=None, sel=False, arch=True, bg=None):
    """Tall roster card shaped like a Greek grave stele: arched (or flat) top, tier-metal rim."""
    rim = TIER[tier]; im = Image.new('RGBA', (w, h)); p = im.load()
    f0, f1 = (hx(c) for c in (bg or CARD_BG[tier]))
    R = w / 2
    def inside(x, y, inset):
        if arch and y < R:
            return math.hypot(x + .5 - w / 2, y + .5 - R) <= R - .5 - inset
        return inset <= x < w - inset and y < h - inset and (y >= inset or arch)
    for y in range(h):
        for x in range(w):
            if not inside(x, y, 0): continue
            if not inside(x, y, 1): col = INK
            elif not inside(x, y, 4):
                lit = (x < w / 2 and y < h * .6) or y < 6
                col = (GOLD[4] if sel else rim[4]) if not inside(x, y, 2) and lit else (GOLD[3] if sel else rim[3]) if lit else (GOLD[1] if sel else rim[1])
            elif not inside(x, y, 5): col = INK
            else: col = f0 if y < h * .55 else f1
            p[x, y] = col
    # floor strip under the figure
    for y in range(h - 26, h - 22):
        for x in range(6, w - 6):
            if p[x, y][3] and p[x, y] not in (INK,): p[x, y] = rim[2] if y == h - 26 else rim[1]
    if kind is not None:
        art = unit_art(kind, w - 14, h - 40, tier)
        im.alpha_composite(art, ((w - art.width) // 2, h - 24 - art.height))
    im.save(f'{OUT}/{name}.png')

def alcove(name, w, h, tier, kind):
    """Squad slot: a temple niche (arched recess) with a marble surround."""
    im = Image.new('RGBA', (w, h)); p = im.load(); R = w / 2 - 8
    for y in range(h):
        for x in range(w):
            e = min(x, y, w - 1 - x, h - 1 - y)
            if e == 0: col = INK
            elif e <= 6:
                col = SILVER[4] if e == 1 and (y < 3 or x < 3) else SILVER[3] if (x < w / 2) else SILVER[2]
                if e == 6: col = INK
            else:
                ny = y - 8; inniche = (ny >= R and 12 <= x < w - 12) or (ny < R and math.hypot(x + .5 - w / 2, ny + .5 - R) <= R - 4)
                if inniche:
                    edge = (ny >= R and (x in (12, w - 13))) or (ny < R and math.hypot(x + .5 - w / 2, ny + .5 - R) > R - 5.2)
                    col = INK if edge else (hx('1b2350') if ny < h * .55 else hx('151a3c'))
                else:
                    col = SILVER[3] if (x + y) % 11 else SILVER[2]
            p[x, y] = col
    # plinth
    for y in range(h - 30, h - 20):
        for x in range(20, w - 20):
            p[x, y] = INK if y in (h - 30, h - 21) or x in (20, w - 21) else GOLD[3] if y == h - 29 else SILVER[3] if y < h - 25 else SILVER[2]
    art = unit_art(kind, w - 40, h - 64, tier) if kind else silhouette(int((w - 40) * .7), h - 64, tier)
    im.alpha_composite(art, ((w - art.width) // 2, h - 30 - art.height))
    im.save(f'{OUT}/{name}.png')

ROSTER = [('zeus', 4, 'Zeus', 32, 2, True), ('heracles', 3, 'Heracles', 30, 1, True), ('odysseus', 2, 'Odysseus', 28, 1, True), ('hoplite', 1, 'Hoplite', 35, 3, True),
          ('athena', 4, 'Athena', 41, 1, False), ('valkyrie', 3, 'Valkyrie', 22, 1, False), ('sigurd', 2, 'Sigurd', 19, 1, False), ('enkidu', 2, 'Enkidu', 17, 2, False),
          ('shieldmaiden', 1, 'Shieldmaiden', 40, 4, False), ('medjay', 1, 'Medjay', 33, 2, False), ('priestess', 1, 'Priestess', 12, 1, False), ('kronos', 5, 'Kronos', 1, 1, False),
          ('sphinx', 3, 'Sphinx', 9, 1, False), ('setne', 2, 'Setne', 14, 1, False), ('thor', 4, 'Thor', 25, 1, False), ('anubis', 4, 'Anubis', 21, 1, False)]
DOTS = {4, 7, 8, 13}   # red dot = upgrade ready


def bust(w, h, tier):
    """Head-and-shoulders stand-in (until PixelLab portraits exist), tinted by tier."""
    im = Image.new('RGBA', (w, h)); p = im.load(); ramp = TIER[tier]; cx = w / 2
    for y in range(h):
        for x in range(w):
            dx = x + .5 - cx
            head = math.hypot(dx, y - h * .36) < w * .17
            neck = h * .5 < y < h * .62 and abs(dx) < w * .07
            sh = y >= h * .6 and abs(dx) < w * .2 + (y - h * .6) * 1.1
            if head or neck or sh: p[x, y] = ramp[2] if dx < -w * .06 else ramp[1]
    q = im.copy(); qp = q.load()
    for y in range(h):
        for x in range(w):
            if p[x, y][3] == 0 and any(0 <= x + a < w and 0 <= y + b < h and p[x + a, y + b][3] for a, b in ((1, 0), (-1, 0), (0, 1), (0, -1))):
                qp[x, y] = INK
    return q

def bust_card(name, w, h, tier, kind, sel=False):
    """Roster card: tier-metal rim, portrait window (head + upper body, like the Home medallions), star band."""
    rim = TIER[tier]; im = Image.new('RGBA', (w, h)); p = im.load()
    f0, f1 = (hx(c) for c in CARD_BG[tier]); band = h - 21
    for y in range(h):
        for x in range(w):
            if (x in (0, w - 1)) and (y in (0, h - 1)): continue
            e = min(x, y, w - 1 - x, h - 1 - y)
            if e == 0: col = INK
            elif e <= 3:
                lit = y <= 3 or x <= 3
                col = (GOLD[4] if sel else rim[4]) if e == 1 and lit else (GOLD[3] if sel else rim[3]) if lit else (GOLD[1] if sel else rim[1])
            elif e == 4 or y == band: col = INK
            elif y > band: col = hx('151a3c')
            else: col = f0 if y < band * .6 else f1
            p[x, y] = col
    win_w, win_h = w - 10, band - 5
    import os
    if kind and os.path.exists(f'img/p/{kind}.png'):
        pi = Image.open(f'img/p/{kind}.png').convert('RGBA').resize((win_w, win_w), Image.NEAREST).crop((0, 0, win_w, win_h))
    else:
        pi = bust(win_w, win_h, tier)
    im.alpha_composite(pi, (5, 5))
    for x in range(5, w - 5): p[x, band] = INK
    im.save(f'{OUT}/{name}.png')

def make_cards(w, h, arch, suffix):
    for i, (k, t, n, lv, st, sq) in enumerate(ROSTER):
        if suffix == 'b': bust_card(f'st{suffix}_{i}', w, h, t, k, sel=(i == 0)); continue
        stele(f'st{suffix}_{i}', w, h, t, k if k != 'sil' else 'sil', sel=(i == 0), arch=arch)

def roster_grid(x0, y0, cols, w, h, gx, gy, suffix, n=16, names=False):
    out = ''
    for i in range(n):
        k, t, nm, lv, st, sq = ROSTER[i]
        x = x0 + (i % cols) * (w + gx); y = y0 + (i // cols) * (h + gy)
        out += img(f'ui/st{suffix}_{i}.png', x, y)
        if suffix == 'b': out += f'<div class="ctr" style="left:{x + 5}px;top:{y + h - 35}px;width:{w - 10}px;height:14px;gap:2px;background:linear-gradient(rgba(13,11,20,0),rgba(13,11,20,.9) 45%)"><span class="n8" style="color:var(--g3)">LV</span><span class="N" style="font-size:10px">{lv}</span></div>'
        else: out += txt(x + w - 26, y + h - 42, f'<span class="n8">LV</span>{lv}', 'N ol', 'font-size:12px')
        out += stars(x + (w - st * 11) // 2 + 1, y + h - 17, st, st)
        if sq: out += f'<div class="t" style="left:{x + 4}px;top:{y + 6}px;width:14px;height:14px;background:var(--leaf2);border:2px solid var(--ink);border-radius:50%;display:flex;align-items:center;justify-content:center"><span class="n8">✓</span></div>'
        if i in DOTS: out += f'<div class="t" style="left:{x + w - 14}px;top:{y - 2}px;width:12px;height:12px;background:var(--f2);border:2px solid var(--ink);border-radius:50%"></div>'
        if names: out += ctxt(x - 6, y + h + 2, w + 12, nm, 'L ol', 'font-size:10px')
    return out

def detail_panel(x, y, w, h, style='navy'):
    """Selected-unit panel (Zeus)."""
    d = img(f'ui/pnl_{w}x{h}.png', x, y)
    d += txt(x + 18, y + 22, '<img class="cur" src="img/ic/storm.png" style="width:20px;height:20px;vertical-align:-4px"> Zeus', 'L ol', 'font-size:18px;color:var(--g3)')
    d += txt(x + w - 92, y + 26, 'GOD', 'L ol', 'font-size:12px;color:var(--g3);background:var(--g0);padding:2px 8px;border:2px solid var(--ink)')
    d += img('ui/win_zeus.png', x + 16, y + 54)
    sx = x + 16 + 150; d += txt(sx, y + 58, 'Lv <span class="N" style="font-size:18px;color:var(--white)">32</span> <span class="N" style="font-size:12px;color:var(--n4)">/ 40</span>', 'L ol', 'font-size:12px')
    rows = [('plus', 'Mystic', ''), ('cur_ich', 'HP', '12,480'), ('swords', 'ATK', '2,310'), ('star', 'Power', '18,420')]
    for i, (ic, a, b) in enumerate(rows):
        ry = y + 86 + i * 30
        d += img('ui/row_' + str(w - 182) + 'x26.png', sx, ry) + img(f'ic/{ic}.png', sx + 6, ry + 5) + txt(sx + 28, ry + 6, a, 'L ol', 'font-size:11px' + (';color:var(--ab3)' if a == 'Mystic' else ''))
        if b: d += txt(sx + w - 182 - 66, ry + 5, b, 'N ol', 'font-size:13px')
    d += stars(x + 20, y + 214, 2) + txt(x + 82, y + 211, 'Ascension 2★', 'L', 'font-size:10px;color:var(--n5)')
    by = y + 236
    d += btn(f'btn_navy_{(w - 44) // 2}x44', x + 16, by, (w - 44) // 2, 44, 'Swap in') + btn(f'btn_gold_{(w - 44) // 2}x44', x + 28 + (w - 44) // 2, by, (w - 44) // 2, 44, 'Upgrade', None, dark=True)
    d += f'<div class="t" style="left:{x + w - 26}px;top:{by - 6}px;width:14px;height:14px;background:var(--f2);border:2px solid var(--ink);border-radius:50%"></div>'
    d += ctxt(x, by + 50, w, '2 copies ready · tap Upgrade', 'L', 'font-size:10px;color:var(--f3);text-transform:none')
    ly = by + 72
    d += txt(x + 18, ly, 'Passive: <span style="color:var(--g3)">Thunderer</span>', 'L', 'font-size:11px;color:var(--n5)')
    d += txt(x + 18, ly + 20, 'Ultimate: <span style="color:var(--g3)">Aegis Storm</span>', 'L', 'font-size:11px;color:var(--n5)')
    d += txt(x + 18, ly + 44, 'Blessing: <span style="color:var(--ice3)">Hawk-Eyed</span> (Rare)', 'L', 'font-size:11px;color:var(--n5);text-transform:none')
    d += btn(f'btn_stone_{(w - 44) // 2}x40', x + 16, y + h - 56, (w - 44) // 2, 40, 'Evolve 🔒') + btn(f'btn_navy_{(w - 44) // 2}x40', x + 28 + (w - 44) // 2, y + h - 56, (w - 44) // 2, 40, 'Details')
    return d

def pieces_for_detail(w, h):
    frame(f'pnl_{w}x{h}', w, h, key=True); frame(f'row_{w - 182}x26', w - 182, 26, studs=False)
    for k in ('navy', 'gold'): button(f'btn_{k}_{(w - 44) // 2}x44', (w - 44) // 2, 44, k)
    for k in ('stone', 'navy'): button(f'btn_{k}_{(w - 44) // 2}x40', (w - 44) // 2, 40, k)

# window with the selected unit standing in a temple niche
alcove('win_zeus', 140, 150, 4, 'zeus')

def tabs_row(x, y, labels, on=0, w=110):
    out = ''
    for i, l in enumerate(labels):
        out += img(f'ui/tab_{"on" if i == on else "off"}_110x30.png', x + i * (w + 4), y) + ctr(x + i * (w + 4), y, 110, 30, l, 'L' + ('' if i == on else ' ol'), 'font-size:12px;' + ('color:var(--ink)' if i == on else ''))
    return out

def preset_chips(x, y):
    out = ''
    for i in range(3):
        on = i == 0
        out += f'<div class="ctr" style="left:{x + i * 34}px;top:{y}px;width:28px;height:24px;background:{"var(--g2)" if on else "#1b2350"};border:2px solid var(--ink);box-shadow:inset 0 0 0 1px {"var(--g4)" if on else "var(--g1)"}"><span class="N" style="font-size:13px;color:{"var(--ink)" if on else "var(--white)"}">{i + 1}</span></div>'
    return out

def filters(x, y, w):
    out = img(f'ui/plq_{w}x28.png', x, y) + ctr(x + 10, y, w - 20, 28, 'Search unit…', 'L', 'font-size:11px;color:var(--n4);justify-content:flex-start')
    for i, l in enumerate(['Role: All', 'Myth: All', 'Sort: Rarest']):
        out += img('ui/btn_navy_120x28.png', x + w + 8 + i * 126, y) + ctr(x + w + 8 + i * 126, y + 1, 120, 25, l, 'L ol', 'font-size:10px')
    return out

button('btn_navy_120x28', 120, 28, 'navy'); button('btn_navy_100x40', 100, 40, 'navy'); button('btn_gold_100x40', 100, 40, 'gold'); frame('plq_160x28', 160, 28, studs=False); frame('plq_130x28', 130, 28, studs=False)

# ============================================================== A · Temple Alcoves (closest to the reference)
make_cards(64, 88, True, 'a')
for i, (k, t) in enumerate([('zeus', 4), ('heracles', 3), ('odysseus', 2), ('hoplite', 1)]): alcove(f'alc_{i}', 132, 150, t, k)
frame('pnl_620x424', 620, 424, key=True); pieces_for_detail(324, 424)
a = img('bg_page.png', 0, 0) + header('Pantheon', B.STD_CURS) + tabs_row(16, 72, ['Squad', 'Gear', 'Pets', 'Codex'])
a += img('ui/pnl_620x424.png', 8, 108) + txt(24, 128, 'Equipped squad', 'L ol', 'font-size:12px;color:var(--g3)') + preset_chips(172, 124)
a += txt(430, 128, '<img class="cur" src="img/ic/swords.png"> Squad Power <span class="N" style="font-size:15px;color:var(--g3)">48.2K</span>', 'L ol', 'font-size:11px')
for i, (slot, nm, lv) in enumerate([('Back L', 'Zeus', 32), ('Back R', 'Heracles', 30), ('Front L', 'Odysseus', 28), ('Front R', 'Hoplite', 35)]):
    x = 24 + i * 148
    a += img(f'ui/alc_{i}.png', x, 156) + txt(x + 8, 162, slot, 'L', 'font-size:9px;color:var(--ink)')
    a += img('ui/plq_120x24.png', x + 6, 300) + ctr(x + 6, 300, 120, 24, f'{nm} <span class="n8" style="color:var(--g3)">LV</span>{lv}', 'L ol', 'font-size:11px')
a += filters(24, 334, 160)
a += txt(24, 368, 'Tap to pick, tap again for details, drag onto a slot · owned 24 / ∞', 'L', 'font-size:10px;color:var(--n4);text-transform:none')
a += roster_grid(24, 386, 8, 64, 88, 10, 8, 'a', 8)
a += detail_panel(632, 108, 324, 424)
# partial third row peeking (scroll hint)
peek = ''.join(img(f'ui/sta_{i}.png', 24 + (i - 8) * 74, 482, 'clip-path:inset(0 0 46px 0)') for i in range(8, 16))
a += peek + '<div class="t" style="left:614px;top:386px;width:6px;height:140px;background:var(--n1)"><div style="height:60px;background:var(--g2)"></div></div>'

# ============================================================== B · Frieze & Scroll  (owner's choice -> 05 Squad, no top tabs)
make_cards(64, 76, False, 'b')
frame('pnl_944x150', 944, 150, key=True); frame('pnl_600x298', 600, 298, key=True); frame('scroll_336x298', 336, 298, fill=('f7dcc0', 'e8b58c'), studs=False)
frame('plq_420x24', 420, 24, studs=False)
b = img('bg_page.png', 0, 0) + header('Squad', B.STD_CURS)
b += img('ui/pnl_944x150.png', 8, 76) + world_strip(16, 84, 928, 134, .2)
b += '<div class="t" style="left:16px;top:188px;width:928px;height:34px;background:linear-gradient(#dcd6e4 0 3px,#b3abc0 3px 22px,#847c96 22px);border-top:2px solid var(--ink);border-bottom:2px solid var(--ink)"></div>'
for i, (slot, sp, nm) in enumerate([('Back L', 'u/zeus', 'Zeus 32'), ('Back R', 'u/heracles', 'Heracles 30'), ('Front L', 'u/odysseus', 'Odysseus 28'), ('Front R', 'u/hoplite', 'Hoplite 35')]):
    x = 170 + i * 150
    # platform runs to the frame's inner edge (no gap); units 100 px with feet on the platform, heads clear of the bonus tab
    if sp: b += img(f'{sp}.png', x + 6, 94, 'width:100px;height:100px')
    else: b += f'<div class="t" style="left:{x}px;top:80px;width:112px;height:112px"><div class="sil" style="left:40px;top:34px;transform:scale(1.5)"></div></div>'
    b += ctr(x - 24, 197, 160, 16, slot + ' · ' + nm, 'L', 'font-size:11px;color:var(--ink);font-weight:700')
b += img('ui/plq_420x24.png', 270, 66) + ctr(270, 66, 420, 24, '<span style="color:var(--g3)">Greek ×4</span> · Glory +30% &nbsp;·&nbsp; <span style="color:var(--leaf3)">Balanced Court</span> +10% all', 'L ol', 'font-size:10px;text-transform:none')
b += txt(30, 96, 'Preset', 'L ol', 'font-size:12px;color:var(--g3)') + preset_chips(30, 116) + txt(30, 150, '<img class="cur" src="img/ic/swords.png"> <span class="N" style="font-size:15px;color:var(--g3)">48.2K</span>', 'L ol', '')
b += btn('btn_gold_140x44', 788, 96, 140, 44, 'Equip Best', None, dark=True)
b += img('ui/btm_pet.png', 786, 146, 'width:36px') + txt(824, 152, 'Pet', 'L ol', 'font-size:10px;color:var(--n5)')
b += img('ui/med_helper.png', 850, 142, 'width:40px') + txt(892, 152, 'Helper', 'L ol', 'font-size:9px;color:var(--n5)')
b += img('ui/pnl_600x298.png', 8, 234) + filters(28, 254, 130)
# roster scrolls inside the panel; Release and Auto-release sit under it (owner 2026-12-13: no separate Units screen)
button('btn_navy_276x36', 276, 36, 'navy')
b += f'<div class="t" style="left:28px;top:290px;width:560px;height:186px;overflow:hidden">{roster_grid(0, 4, 7, 64, 76, 18, 30, "b", 14, names=True)}</div>'
b += '<div class="t" style="left:28px;top:452px;width:560px;height:24px;background:linear-gradient(rgba(26,22,44,0),rgba(26,22,44,.95))"></div>'
b += '<div class="t" style="left:592px;top:290px;width:4px;height:186px;background:var(--n1)"><div style="height:120px;background:var(--g2)"></div></div>'
b += btn('btn_navy_276x36', 28, 484, 276, 36, 'Release') + btn('btn_navy_276x36', 312, 484, 276, 36, 'Auto-release')
b += img('ui/scroll_336x298.png', 616, 234)
b += '<div class="t" style="left:608px;top:228px;width:352px;height:14px;background:linear-gradient(#9a6a1c,#5e3d0f);border:2px solid var(--ink);border-radius:7px"></div>'
b += img('u/zeus.png', 626, 254, 'width:120px;height:120px') + txt(754, 258, 'Zeus', 'L', 'font-size:20px;color:#5e3d0f;font-weight:700') + txt(754, 284, 'God · Storm · Mystic', 'L', 'font-size:10px;color:#6b3a2a')
b += txt(754, 304, 'Lv <span class="N" style="font-size:15px;color:#3d2219">32</span> / 40', 'L', 'font-size:11px;color:#6b3a2a') + stars(754, 326, 2)
b += txt(754, 344, '<span style="color:#6b3a2a">HP</span> <span class="N" style="font-size:12px;color:#3d2219">12,480</span>', 'L', 'font-size:10px')
b += txt(754, 360, '<span style="color:#6b3a2a">ATK</span> <span class="N" style="font-size:12px;color:#3d2219">2,310</span> &nbsp;<span style="color:#6b3a2a">PWR</span> <span class="N" style="font-size:12px;color:#3d2219">18,420</span>', 'L', 'font-size:10px')
b += '<div class="t" style="left:634px;top:388px;width:300px;height:2px;background:#c98a5e"></div>'
b += txt(634, 398, 'Passive · Thunderer<br>Ultimate · Aegis Storm<br>Blessing · Hawk-Eyed (Rare)', 'L', 'font-size:10px;color:#3d2219;line-height:17px;text-transform:none')
b += btn('btn_navy_140x44', 634, 456, 140, 44, 'Swap in') + btn('btn_gold_140x44', 786, 456, 140, 44, 'Upgrade', None, dark=True)
b += '<div class="t" style="left:918px;top:450px;width:14px;height:14px;background:var(--f2);border:2px solid var(--ink);border-radius:50%"></div>'
b += ctxt(616, 506, 336, '2 copies ready · Details ›', 'L', 'font-size:10px;color:#9a6a1c;text-transform:none')
write('05-squad.html', HEAD.format(t='05 Squad') + b + TAIL.format(tag='05 Squad (owner-chosen Frieze & Scroll) · placeholder art'))

# ============================================================== C · Formation Board
make_cards(66, 92, True, 'c')
frame('pnl_250x456', 250, 456, key=True); frame('pnl_440x456', 440, 456, key=True); pieces_for_detail(250, 456)
c = img('bg_page.png', 0, 0) + header('Pantheon', B.STD_CURS)
c += img('ui/pnl_250x456.png', 8, 76) + txt(24, 96, 'Formation', 'L ol', 'font-size:12px;color:var(--g3)') + preset_chips(150, 92)
c += world_strip(18, 122, 230, 200, .25)
form = [('zeus', 34, 140, 'Back L'), (None, 34, 222, 'Back R'), (None, 136, 150, 'Front L'), ('hoplite', 136, 232, 'Front R')]
for sp, x, y, lab in form:
    c += f'<div class="gshadow" style="left:{x + 14}px;top:{y + 78}px;width:60px;height:8px"></div>'
    if sp: c += img(f'{sp}.png', x, y, 'width:90px;height:90px')
    else: c += f'<div class="t" style="left:{x}px;top:{y}px;width:90px;height:90px"><div class="sil" style="left:30px;top:24px;transform:scale(1.2)"></div></div>'
    c += txt(x + 4, y + 2, lab, 'L ol', 'font-size:9px;color:var(--g4)')
c += f'<div class="t" style="left:132px;top:126px;width:2px;height:192px;background:repeating-linear-gradient(var(--g3) 0 6px,transparent 6px 12px)"></div>'
c += txt(24, 332, '<span style="color:var(--g3)">Greek ×4</span> · Glory +30%', 'L ol', 'font-size:10px;text-transform:none') + txt(24, 350, '<span style="color:var(--leaf3)">Balanced Court</span> · +10% all', 'L ol', 'font-size:10px;text-transform:none')
c += img('ui/btm_pet.png', 24, 376) + txt(76, 386, 'Pet · none', 'L', 'font-size:10px;color:var(--n5)') + img('ui/med_helper.png', 140, 374, 'width:48px') + txt(192, 386, 'Helper', 'L', 'font-size:10px;color:var(--n5)')
c += txt(24, 438, 'Squad Power', 'L', 'font-size:10px;color:var(--n5)') + txt(24, 454, '48.2K → <span style="color:var(--leaf3)">51.6K</span>', 'N ol', 'font-size:16px')
c += btn('btn_gold_220x60', 22, 476, 220, 48, 'Equip Best', None, dark=True)
c += img('ui/pnl_440x456.png', 264, 76) + tabs_row(276, 88, ['Units', 'Gear', 'Pets'], 0, 100)
c += img('ui/plq_130x28.png', 276, 126) + txt(286, 133, 'Search…', 'L', 'font-size:11px;color:var(--n4)')
for i, l in enumerate(['Role', 'Myth', 'Rarest']):
    c += img('ui/btn_navy_120x28.png', 412 + i * 96, 126, 'width:90px') + ctxt(412 + i * 96, 133, 90, l + ' ▾', 'L ol', 'font-size:10px')
c += roster_grid(278, 166, 5, 66, 92, 16, 10, 'c', 15)
c += '<div class="t" style="left:690px;top:166px;width:6px;height:352px;background:var(--n1)"><div style="height:120px;background:var(--g2)"></div></div>'
# narrower detail column for C
frame('pnl_240x456', 240, 456, key=True)
c += img('ui/pnl_240x456.png', 712, 76) + txt(728, 96, 'Zeus', 'L ol', 'font-size:18px;color:var(--g3)') + txt(888, 99, 'GOD', 'L ol', 'font-size:11px;color:var(--g3);background:var(--g0);padding:1px 6px;border:2px solid var(--ink)')
c += img('ui/win_zeus.png', 762, 122) + stars(800, 278, 2)
for i, (a1, b1) in enumerate([('Lv', '32 / 40'), ('Mystic · Storm', ''), ('HP', '12,480'), ('ATK', '2,310'), ('Power', '18,420')]):
    ry = 296 + i * 24
    c += txt(728, ry, a1, 'L ol', 'font-size:11px' + (';color:var(--ab3)' if 'Mystic' in a1 else '')) + (txt(860, ry - 1, b1, 'N ol', 'font-size:13px') if b1 else '')
c += btn('btn_navy_100x40', 726, 420, 100, 40, 'Swap in') + btn('btn_gold_100x40', 834, 420, 100, 40, 'Upgrade', None, dark=True)
c += '<div class="t" style="left:924px;top:414px;width:14px;height:14px;background:var(--f2);border:2px solid var(--ink);border-radius:50%"></div>'
c += txt(728, 470, 'Ult · Aegis Storm', 'L', 'font-size:10px;color:var(--n5);text-transform:none') + txt(728, 488, 'Blessing · Hawk-Eyed', 'L', 'font-size:10px;color:var(--ice3);text-transform:none')
c += txt(728, 508, 'Details ›', 'L ol', 'font-size:11px;color:var(--g3)')
print('loadouts built')
