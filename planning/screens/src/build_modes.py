from items import rtile_a
# Modes screen (07, Story tab). The owner chose sample C 'Temple Steps' on 2026-12-12 (to be refined later);
# samples A (Chapter Ledger) and B (Odyssey Map) stay as code only and are not written out. Numbers follow the approved docs:
#   Othrys Act 3: D 8.0-10.8 (combat spec 11.1) -> RP(10.8) = 1,500 x 1.024^10.8 = 1,940
#   first clear: 1,000 x 1 x 1.2 = 1,200 Offerings, 10 Greek Sigils, 1 Fate Thread, XP and Gold x3 (economy 3.1, 5, 7)
#   replay: 9 x W(10.8) = 514 Offerings, 2 Sigils
import os
from PIL import Image
from make_ui import frame
from make_ui2 import button, tile
from build_screens import write, ctr, HEAD, TAIL, img, txt, ctxt, btn as _btn, header, cur, world_strip, numfix
import build_screens as B

def btn(src, x, y, w, h, label, sub=None, dark=False):
    kind = src.split('_')[1]; name = f'btn_{kind}_{w}x{h}'
    if not os.path.exists(f'img/ui/{name}.png'): button(name, w, h, kind)
    return _btn(name, x, y, w, h, label, sub, dark)

def pnl(name, w, h, **kw):
    if not os.path.exists(f'img/ui/{name}.png'): frame(name, w, h, **kw)
    return name

# ---------------------------------------------------------------- art pieces
for _id, _t in (('minotaur', 3), ('medusa', 4), ('satyr_piper', 2), ('harpy', 2), ('cyclops', 3), ('kronos', 5)):
    tile(f'en_{_id}_48', 48, _t, portrait=f'img/pe/{_id}.png')
tile('en_sil_48', 48, 2); tile('en_boss_sil_48', 48, 5)
for n, (a, b) in {'norse': ('6fb2e0', '1b3a66'), 'egypt': ('e8b55c', '6b3a1a'), 'meso': ('3d6be0', '1b2350')}.items():
    im = Image.new('RGBA', (200, 60)); p = im.load()
    ca, cb = [tuple(int(c[i:i + 2], 16) for i in (0, 2, 4)) for c in (a, b)]
    for y in range(60):
        t = y / 59
        for x in range(200):
            p[x, y] = tuple(int(ca[k] * (1 - t) * .35 + cb[k] * (.65 + .35 * t)) for k in range(3)) + (255,)
    im.save(f'img/thumb_{n}.png')
Image.open('img/bg_othrys_960.png').crop((180, 150, 780, 330)).resize((200, 60), Image.NEAREST).save('img/thumb_othrys.png')
for _n, _bg in (('othrys', 'bg_othrys_a'), ('norse', 'bg_ginnungagap_a'), ('egypt', 'bg_amduat_a'), ('meso', 'bg_apsu_a')):
    Image.open(f'../../assets/backgrounds/{_bg}.png').convert('RGBA').crop((100, 60, 700, 240)).resize((200, 60), Image.LANCZOS).save(f'img/thumb_{_n}.png')

CURS = cur('cur_off', '12.4K', 0) + cur('cur_gold', '86.1K') + cur('cur_ich', '120')
ACTS = ["Shepherd's Pass", 'Harpy Cliffs', 'The Satyr Grove', 'Broken Aqueduct', "Gorgon's Garden",
        'Cyclops Forge', 'Labyrinth Gate', 'Stair of Storms', 'The Titan Wall', 'Throne of Othrys']
STATE = ['done', 'done', 'next'] + ['lock'] * 7
CHAPTERS = [('Chapter 1 · Greek I', 'Othrys', 'thumb_othrys', '2/10 acts', True),
            ('Chapter 2 · Norse I', 'Ginnungagap', 'thumb_norse', 'Clear Othrys', False),
            ('Chapter 3 · Egyptian I', 'Amduat', 'thumb_egypt', 'Clear Ginnungagap', False),
            ('Chapter 4 · Mesopotamian I', 'Apsû', 'thumb_meso', 'Clear Amduat', False)]
ENEMIES = [('en_minotaur_48', 'Minotaur', 'storm'), ('en_satyr_piper_48', 'Satyr Piper', 'flame'), ('en_harpy_48', 'Harpy', 'storm'),
           ('en_cyclops_48', 'Cyclops', 'flame'), ('en_medusa_48', 'Medusa · Act 5', 'abyss'), ('en_kronos_48', 'Kronos · Act 10', 'abyss')]

from make_ui2 import tab as _tab
def mode_tabs(x, y, w=104):
    out = ''
    for i, (lbl, lock) in enumerate([('Story', ''), ('Infinite', '🔒'), ('Legends', '🔒'), ('Raids', '🔒'), ('Events', '🔒')]):
        on = i == 0
        name = f'tab_{"on" if on else "off"}_{w}x30'
        if not os.path.exists(f'img/ui/{name}.png'): _tab(name, w, 30, on)
        out += img(f'ui/{name}.png', x + i * (w + 4), y)
        lk = '<img src="img/ic/lock.png" style="width:12px;height:12px;image-rendering:pixelated;opacity:.8">' if lock else ''
        out += ctr(x + i * (w + 4), y, w, 30, lbl + lk, 'L' + ('' if on else ' ol'), 'font-size:12px;color:' + ('var(--ink)' if on else 'var(--n4)'))
    return out

def el(x, y, e, s=16):
    return img(f'ic/{e}.png', x, y, f'width:{s}px;height:{s}px')

def toggle(x, y, label, on):
    bg = 'var(--leaf2)' if on else 'var(--n1)'
    knob = 'left:21px' if on else 'left:2px'
    return (f'<div class="t" style="left:{x}px;top:{y}px;width:40px;height:20px;background:{bg};border:2px solid var(--ink);box-shadow:inset 0 0 0 1px var(--g1)">'
            f'<div style="position:absolute;top:2px;{knob};width:13px;height:12px;background:var(--g3);border:1px solid var(--ink)"></div></div>'
            + txt(x + 48, y + 3, label, 'L ol', 'font-size:11px'))

def rp_line(x, y, big=False):
    fs = 15 if big else 13
    return (txt(x, y, 'Recommended', 'L ol', 'font-size:10px;color:var(--n5)') + txt(x, y + 13, '1,940', 'N ol', f'font-size:{fs}px;color:var(--g3)')
            + txt(x + 104, y, 'Your squad', 'L ol', 'font-size:10px;color:var(--n5)') + txt(x + 104, y + 13, '2,310 ✓', 'N ol', f'font-size:{fs}px;color:var(--leaf3)'))

def rewards(x, y, w, ink=False):
    c = '#3d2219' if ink else 'var(--white)'; h = '#5e3d0f' if ink else 'var(--g3)'; o = '' if ink else ' ol'
    st = f'font-size:11px;color:{c};text-transform:none'
    s = txt(x, y, 'First clear', 'L' + o, f'font-size:11px;color:{h}')
    s += txt(x, y + 16, '<img class="cur" src="img/ic/cur_off.png"> 1,200 Offerings &nbsp;<img class="cur" src="img/ic/laurel.png"> 10 Greek Sigils', 'L', st)
    s += txt(x, y + 32, '<img class="cur" src="img/ic/scroll.png"> 1 Fate Thread &nbsp;· XP and Gold ×3', 'L', st)
    s += txt(x, y + 52, 'Each replay', 'L' + o, f'font-size:11px;color:{h}')
    s += txt(x, y + 68, '<img class="cur" src="img/ic/cur_off.png"> 514 &nbsp;<img class="cur" src="img/ic/laurel.png"> 2 Greek Sigils &nbsp;· XP and Gold', 'L', st)
    return s

# ============================================================== A · Chapter Ledger (closest to the reference)
a = img('bg_page.png', 0, 0) + header('Story', CURS) + mode_tabs(16, 70)
for i, (cn, nm, th, pr, on) in enumerate(CHAPTERS):
    x = 16 + i * 234
    a += img(f'ui/{pnl("chc_226x74_on" if on else "chc_226x74", 226, 74, **({"fill": ("3d4a90", "2a3470")} if on else {}))}.png', x, 104)
    a += img(f'{th}.png', x + 6, 110, 'width:214px;height:38px;object-fit:cover' + ('' if on else ';filter:grayscale(.6) brightness(.6)'))
    if not on: a += img('ic/lock.png', x + 104, 120)
    a += txt(x + 10, 150, cn, 'L', 'font-size:9px;color:var(--n4)') + txt(x + 10, 160, nm, 'L ol', 'font-size:12px;color:' + ('var(--g3)' if on else 'var(--n4)'))
    a += txt(x + 214 - 110, 158, pr, 'L' if not on else 'N ol', 'font-size:10px;width:110px;text-align:right;text-transform:none;color:' + ('var(--leaf3)' if on else 'var(--n4)'))
a += img(f'ui/{pnl("ban_928x112", 928, 112)}.png', 16, 184) + world_strip(22, 190, 916, 100, .25)
a += txt(34, 198, 'Othrys, Throne of the Titans', 'L ol', 'font-size:20px;color:var(--g4)')
a += txt(34, 226, 'Greek I · 10 acts · 15 waves each · bosses on Acts 5 and 10', 'L ol', 'font-size:11px;text-transform:none')
a += txt(34, 244, 'Enemy elements', 'L ol', 'font-size:10px;color:var(--n5)') + el(130, 241, 'storm') + el(150, 241, 'flame') + el(170, 241, 'divine')
a += txt(34, 262, 'Clear to unlock: <span style="color:var(--g3)">Othrys Infinite · Legends: Thermopylae, Nemea</span>', 'L ol', 'font-size:10px;text-transform:none')
a += txt(580, 194, 'Enemies', 'L ol', 'font-size:10px;color:var(--g3)')
for i, (t, nm, e) in enumerate(ENEMIES):
    ex = 580 + i * 58
    a += img(f'ui/{t}.png', ex, 208) + el(ex + 34, 206, e, 14)
    a += ctxt(ex - 6, 258, 60, nm.split(' · ')[0], 'L ol', 'font-size:8px;text-transform:none' + (';color:var(--f3)' if '·' in nm else ''))
for i, (nm, st) in enumerate(zip(ACTS, STATE)):
    x = 16 + i * 93; boss = i in (4, 9)
    fn = pnl(f'act_88x66_{st}', 88, 66, **({'fill': ('3d4a90', '2a3470')} if st == 'next' else {'fill': ('151a3c', '121633')} if st == 'lock' else {}))
    a += img(f'ui/{fn}.png', x, 304)
    if st == 'next': a += f'<div class="t" style="left:{x}px;top:304px;width:88px;height:66px;box-shadow:0 0 0 2px var(--g4),0 0 10px 2px rgba(242,208,101,.6)"></div>'
    a += txt(x + 7, 310, f'1-{i + 1}', 'N ol', 'font-size:12px;color:' + ('var(--n4)' if st == 'lock' else 'var(--g3)'))
    tag = ('BOSS', 'var(--f2)') if boss else ('NEXT', 'var(--leaf3)') if st == 'next' else ('✓', 'var(--leaf3)') if st == 'done' else ('', '')
    a += txt(x + 81 - 34, 311, tag[0], 'L ol', f'font-size:9px;color:{tag[1]};width:34px;text-align:right')
    a += txt(x + 7, 328, nm, 'L', 'font-size:9px;line-height:11px;width:76px;text-transform:none;color:' + ('var(--n4)' if st == 'lock' else 'var(--white)'))
    if st == 'lock': a += img('ic/lock.png', x + 64, 348, 'width:14px')
a += img(f'ui/{pnl("det_640x156", 640, 156)}.png', 16, 378)
a += txt(32, 390, 'Act 1-3 · The Satyr Grove', 'L ol', 'font-size:15px;color:var(--g3)')
a += txt(32, 410, '15 waves · Elites from wave 10', 'L', 'font-size:10px;color:var(--n5);text-transform:none')
a += rp_line(32, 430) + txt(32, 466, 'Strong here:', 'L ol', 'font-size:10px;color:var(--n5)') + el(110, 463, 'flame') + txt(128, 466, 'vs Storm', 'L', 'font-size:10px;text-transform:none') + el(188, 463, 'tide') + txt(206, 466, 'vs Flame', 'L', 'font-size:10px;text-transform:none')
a += btn('btn_navy_110x36', 32, 486, 200, 32, 'Squad · Equip Best')
a += '<div class="t" style="left:268px;top:390px;width:2px;height:132px;background:var(--g1)"></div>' + rewards(284, 390, 360)
a += img(f'ui/{pnl("fgt_280x156", 280, 156)}.png', 664, 378)
a += btn('btn_gold_240x56', 684, 392, 240, 56, '⚔ Fight', None, dark=True)
a += toggle(684, 460, 'Auto-Next', True) + toggle(684, 486, 'Auto-Repeat', False)
a += txt(820, 462, '1 revive per act (ad)', 'L', 'font-size:9px;color:var(--n5);text-transform:none') + txt(820, 488, 'Auto-Next wins', 'L', 'font-size:9px;color:var(--n5);text-transform:none')
_unused_a = (HEAD.format(t='13 Modes A') + a + TAIL.format(tag='13 Modes sample A · Chapter Ledger · placeholder art'))

# ============================================================== B · Odyssey Map (the chapter is a journey)
b = img('bg_page.png', 0, 0) + header('Story', CURS) + world_strip(0, 64, 960, 476, .05)
for i, (cn, nm, th, pr, on) in enumerate(CHAPTERS):
    x = 14 + i * 150
    b += img(f'ui/{pnl("pen_144x40_on" if on else "pen_144x40", 144, 40, **({"fill": ("e0502a", "a3261e")} if on else {"fill": ("151a3c", "121633")}))}.png', x, 70)
    b += ctxt(x, 74, 144, nm + ('' if on else ' 🔒'), 'L ol', 'font-size:12px;color:' + ('var(--g4)' if on else 'var(--n4)')) + ctxt(x, 92, 144, cn.split(' · ')[1], 'L', 'font-size:8px;color:' + ('var(--g3)' if on else 'var(--n4)'))
pts = [(60, 470), (128, 420), (200, 456), (262, 398), (330, 344), (404, 400), (462, 336), (516, 276), (574, 324), (596, 222)]
path = ' '.join(f'{x},{y}' for x, y in pts)
b += f'<svg class="t" style="left:0;top:0" width="960" height="540"><polyline points="{path}" fill="none" stroke="#0d0b14" stroke-width="8"/><polyline points="{path}" fill="none" stroke="#f2d065" stroke-width="3" stroke-dasharray="7 6"/></svg>'
for i, ((x, y), nm, st) in enumerate(zip(pts, ACTS, STATE)):
    boss = i in (4, 9); d = 52 if boss else 38
    n = 'node_done' if st == 'done' else 'node_now' if st == 'next' else 'node_boss' if (boss and i == 4) else 'node_lock'
    if st == 'next': b += f'<div class="t" style="left:{x - 28}px;top:{y - 28}px;width:56px;height:56px;border-radius:50%;box-shadow:0 0 16px 6px rgba(111,178,224,.85)"></div>'
    b += img(f'ui/{n}.png', x - d // 2, y - d // 2, f'width:{d}px') + ctxt(x - 30, y - 9, 60, str(i + 1), 'N ol', 'font-size:14px' + (';color:var(--n4)' if n == 'node_lock' else ''))
    if st == 'done': b += ctxt(x - 30, y + 18, 60, '✓', 'L ol', 'font-size:12px;color:var(--leaf3)')
    lx = min(x - 50, 540); ly = y + (24 if i not in (4, 9) else 30)
    b += f'<div class="t" style="left:{lx}px;top:{ly + (14 if st == "done" else 0)}px;width:100px;text-align:center"><span class="L ol" style="font-size:9px;text-transform:none;background:rgba(13,11,20,.72);padding:1px 4px;color:{"var(--n4)" if st == "lock" else "var(--white)"}">{nm}</span></div>'
b += img('medusa.png', 294, 248, 'width:72px') + img('ui/en_boss_sil_48.png', 572, 150, 'opacity:.9')
b += txt(572, 200, 'Kronos', 'L ol', 'font-size:10px;color:var(--f3)')
b += img(f'ui/{pnl("prog_300x34", 300, 34)}.png', 16, 118) + txt(28, 127, 'Othrys · 2/10 acts', 'L ol', 'font-size:11px')
b += '<div class="t" style="left:150px;top:128px;width:150px;height:12px;background:var(--ink);border:1px solid var(--g1)"><div style="width:20%;height:100%;background:var(--g3)"></div></div>'
for i, (lbl, why) in enumerate([('Infinite', 'Clear Othrys'), ('Legends', 'Clear Othrys'), ('Raids', 'Clear Ginnungagap'), ('Events', 'Amduat Act 5')]):
    x = 16 + i * 74
    b += img('ui/btn_stone_96x44.png', x, 160, 'width:70px;height:36px') + ctxt(x, 166, 70, lbl, 'L ol', 'font-size:10px;color:var(--n4)') + ctxt(x, 180, 70, '🔒', 'L', 'font-size:9px')
b += img('ui/scroll_300x456.png', 652, 76) + '<div class="t" style="left:644px;top:70px;width:316px;height:14px;background:linear-gradient(#9a6a1c,#5e3d0f);border:2px solid var(--ink);border-radius:7px"></div>'
b += txt(670, 96, 'Act 3 · The Satyr Grove', 'L', 'font-size:16px;color:#5e3d0f;font-weight:700')
b += txt(670, 120, '15 waves · Elites from wave 10 · boss on wave 15', 'L', 'font-size:10px;color:#6b3a2a;text-transform:none')
b += txt(670, 140, 'Enemies', 'L', 'font-size:11px;color:#5e3d0f')
for i, (t, nm, e) in enumerate(ENEMIES[:4]):
    b += img(f'ui/{t}.png', 670 + i * 54, 156) + el(670 + i * 54 + 34, 154, e, 14)
b += txt(670, 212, 'Strong here', 'L', 'font-size:10px;color:#6b3a2a') + el(750, 209, 'flame') + txt(768, 212, 'vs Storm', 'L', 'font-size:10px;color:#3d2219;text-transform:none') + el(830, 209, 'tide') + txt(848, 212, 'vs Flame', 'L', 'font-size:10px;color:#3d2219;text-transform:none')
b += '<div class="t" style="left:670px;top:232px;width:262px;height:2px;background:#c98a5e"></div>'
b += txt(670, 242, 'Recommended <span class="N" style="color:#3d2219;font-size:13px">1,940</span> &nbsp; Yours <span class="N" style="color:#2f7a2a;font-size:13px">2,310 ✓</span>', 'L', 'font-size:10px;color:#6b3a2a')
b += '<div class="t" style="left:670px;top:266px;width:262px;height:2px;background:#c98a5e"></div>'
b += rewards(670, 276, 262, ink=True)
b += btn('btn_gold_240x56', 682, 372, 240, 52, '⚔ Fight', None, dark=True)
for i, (lbl, on) in enumerate([('Auto-Next', True), ('Auto-Repeat', False)]):
    bg = '#5aa04a' if on else '#b3abc0'
    b += f'<div class="t" style="left:{682 + i * 124}px;top:436px;width:36px;height:18px;background:{bg};border:2px solid #3d2219"><div style="position:absolute;top:2px;{"left:19px" if on else "left:2px"};width:11px;height:10px;background:#fff2b3;border:1px solid #3d2219"></div></div>'
    b += txt(724 + i * 124, 438, lbl, 'L', 'font-size:10px;color:#3d2219')
b += txt(682, 466, '1 revive per act (watch an ad) · Auto-Next wins over Auto-Repeat', 'L', 'font-size:9px;color:#6b3a2a;text-transform:none;width:250px')
_unused_b = (HEAD.format(t='14 Modes B') + b + TAIL.format(tag='14 Modes sample B · Odyssey Map · placeholder art'))

# ============================================================== C · Temple Steps (list + battle preview)
c = img('bg_page.png', 0, 0) + header('Story', CURS) + mode_tabs(16, 70, 96)
# every column: content 20 units in from the column edge (frame 10-12 + 8 padding); boxes inside keep 10 units
c += img(f'ui/{pnl("col_220x430", 220, 430)}.png', 8, 104)
for i, (cn, nm, th, pr, on) in enumerate(CHAPTERS):
    y = 124 + i * 98
    c += img(f'ui/{pnl("chv_180x92_on" if on else "chv_180x92", 180, 92, **({"fill": ("3d4a90", "2a3470")} if on else {}))}.png', 28, y)
    c += img(f'{th}.png', 36, y + 8, 'width:164px;height:42px;object-fit:cover' + ('' if on else ';filter:grayscale(.6) brightness(.55)'))
    if not on: c += img('ic/lock.png', 110, y + 21)
    c += txt(38, y + 56, cn.split(' · ')[1], 'L', 'font-size:9px;color:var(--n4)') + txt(38, y + 68, nm, 'L ol', 'font-size:13px;color:' + ('var(--g3)' if on else 'var(--n4)'))
    c += txt(86, y + 70, pr, 'N ol' if on else 'L', 'font-size:9px;width:112px;text-align:right;text-transform:none;color:' + ('var(--leaf3)' if on else 'var(--n4)'))
c += img(f'ui/{pnl("col_330x430", 330, 430)}.png', 234, 104) + txt(254, 122, 'Othrys · Acts', 'L ol', 'font-size:13px;color:var(--g3)') + txt(434, 124, '2/10 cleared', 'N ol', 'font-size:10px;width:110px;text-align:right;color:var(--leaf3)')
for i, (nm, st) in enumerate(zip(ACTS, STATE)):
    y = 142 + i * 37; boss = i in (4, 9); rx = 254
    fn = pnl(f'step_290x34_{st}', 290, 34, studs=False, **({'fill': ('3d4a90', '2a3470')} if st == 'next' else {'fill': ('151a3c', '121633')} if st == 'lock' else {}))
    c += img(f'ui/{fn}.png', rx, y)
    if st == 'next': c += f'<div class="t" style="left:{rx}px;top:{y}px;width:290px;height:34px;box-shadow:0 0 0 2px var(--g4),0 0 10px 2px rgba(242,208,101,.55)"></div>'
    col = 'var(--n4)' if st == 'lock' else 'var(--white)'
    c += txt(rx + 10, y + 10, f'1-{i + 1}', 'N ol', 'font-size:12px;color:' + ('var(--n4)' if st == 'lock' else 'var(--g3)')) + txt(rx + 48, y + 10, nm, 'L ol', f'font-size:11px;text-transform:none;color:{col}')
    if boss: c += txt(rx + 172, y + 11, 'BOSS', 'L ol', 'font-size:9px;color:var(--f2)')
    if st == 'lock': c += img('ic/lock.png', rx + 264, y + 9, 'opacity:.8')
    else: c += txt(rx + 196, y + 11, '✓ claimed' if st == 'done' else 'NEXT', 'L ol', 'font-size:9px;width:84px;text-align:right;color:var(--leaf3)')
# reward tiles: tier rim, dark well, icon, count
for tier, nm in [(4, 'rw_gold'), (5, 'rw_prism'), (3, 'rw_silver'), (2, 'rw_bronze')]:
    tile(nm, 40, tier)
def rtile(x, y, frm, icon, n, label=''):
    return rtile_a(x, y, frm, icon, n, label, size=40)
X, W = 590, 344                                            # column content box
c += img(f'ui/{pnl("col_384x430", 384, 430)}.png', 570, 104)
c += txt(X, 122, 'Act 1-3 · The Satyr Grove', 'L ol', 'font-size:14px;color:var(--g3)')
c += world_strip(X, 142, W, 56, .1) + f'<div class="t" style="left:{X}px;top:142px;width:{W}px;height:56px;box-shadow:inset 0 0 0 2px var(--ink),inset 0 0 0 4px var(--g2)"></div>'
c += txt(X + 8, 150, 'Wave 1 preview', 'L ol', 'font-size:9px;color:var(--n5)')
c += txt(X, 206, '15 waves · Elites from wave 10 · boss on wave 15', 'L', 'font-size:10px;color:var(--n5);text-transform:none')
c += txt(X, 222, 'Strong here', 'L ol', 'font-size:10px;color:var(--n5)') + el(X + 80, 219, 'flame') + txt(X + 98, 222, 'vs Storm', 'L', 'font-size:10px;text-transform:none') + el(X + 160, 219, 'tide') + txt(X + 178, 222, 'vs Flame', 'L', 'font-size:10px;text-transform:none')
c += txt(X, 238, 'Recommended Power', 'L ol', 'font-size:10px;color:var(--n5)') + txt(X + 134, 238, 'RP 1,940', 'N ol', 'font-size:10px;color:var(--g3)') + txt(X + 214, 238, 'You 2,310 ✓', 'N ol', 'font-size:10px;width:130px;text-align:right;color:var(--leaf3)')
c += f'<div class="t" style="left:{X}px;top:252px;width:{W}px;height:12px;background:var(--ink);border:1px solid var(--g1)"><div style="width:100%;height:100%;background:linear-gradient(90deg,var(--f2) 0 45%,#e0c040 45% 56%,var(--leaf2) 56% 100%)"></div>'
c += '<div style="position:absolute;left:66%;top:-4px;width:3px;height:18px;background:var(--white);box-shadow:0 0 0 1px var(--ink)"></div></div>'
# enemies frame: title, headshot row, names; 10 units of padding inside the box frame
pnl('box_344x88', W, 88, studs=False, fill=('151a3c', '121633')); pnl('box_344x90', W, 90, studs=False, fill=('151a3c', '121633'))
c += img('ui/box_344x88.png', X, 272) + txt(X + 12, 282, 'Enemies', 'L ol', 'font-size:11px;color:var(--g3)')
foes = [('en_minotaur_48', 'Minotaur', 'storm', ''), ('en_satyr_piper_48', 'Satyr Piper', 'flame', ''), ('en_harpy_48', 'Harpy', 'storm', ''),
        ('en_cyclops_48', 'Cyclops', 'flame', ''), ('en_minotaur_48', 'Elite', 'storm', 'elite')]
for i, (t, nm, e, k) in enumerate(foes):
    x = X + 2 + i * 68                                     # 5 slots of 64 + 4 gap = 336; the element badge overhangs right, so start 2 in
    c += img(f'ui/{t}.png', x + 12, 298, 'width:40px;height:40px' + (';filter:hue-rotate(-30deg) saturate(1.6)' if k else ''))
    c += img(f'ui/el_{e}.png', x + 44, 294, 'width:16px')
    if k: c += img('ic/crown.png', x + 4, 292)
    c += ctxt(x, 341, 64, nm, 'L ol', 'font-size:8px;text-transform:none' + (';color:var(--f3)' if k else ''))
# rewards / drops frame
c += img('ui/box_344x90.png', X, 366) + txt(X + 12, 376, 'First clear', 'L ol', 'font-size:11px;color:var(--g3)') + txt(X + 240, 376, 'Each replay', 'L ol', 'font-size:11px;color:var(--g3)')
first = [('rw_gold', 'cur_off', '1,200', 'Offerings'), ('rw_silver', 'laurel', '10', 'Sigils'), ('rw_prism', 'thread', '1', 'Fate Thread'), ('rw_bronze', 'cur_gold', '×3', 'XP·Gold')]
for i, (f, ic, n, nm) in enumerate(first):
    x = X + 14 + i * 54
    c += rtile(x, 392, f, ic, n) + ctxt(x - 8, 435, 56, nm, 'L', 'font-size:8px;color:var(--n5);text-transform:none;white-space:nowrap')
c += f'<div class="t" style="left:{X + 228}px;top:378px;width:2px;height:66px;background:var(--g1)"></div>'
for i, (f, ic, n, nm) in enumerate([('rw_gold', 'cur_off', '514', 'Offerings'), ('rw_silver', 'laurel', '2', 'Sigils')]):
    x = X + 242 + i * 50
    c += rtile(x, 392, f, ic, n) + ctxt(x - 8, 435, 56, nm, 'L', 'font-size:8px;color:var(--n5);text-transform:none;white-space:nowrap')
c += btn('btn_gold_200x56', X, 464, 180, 48, '⚔ Fight', None, dark=True)
c += toggle(X + 196, 464, 'Auto-Next', True) + toggle(X + 196, 490, 'Auto-Repeat', False)
write('07-modes.html', HEAD.format(t='07 Modes') + c + TAIL.format(tag='07 Modes · Story (owner-chosen Temple Steps layout, to be refined) · placeholder art'))
print('modes samples built')
