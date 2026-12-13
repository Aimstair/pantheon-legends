import re
# Unit detail (06): the owner chose sample B 'Shrine' on 2026-12-12. Samples A (Codex Page) and C
# (Scroll & Armory) stay as code only and are not written out.
# Zeus data follows design/combat-balance.md section 9.1 (passive Thunderer, ultimate Aegis Storm).
from PIL import Image
from make_ui import frame, hx
from make_ui2 import button
import make_ui2 as U
from build_screens import write, ctr, HEAD, TAIL, img, txt, ctxt, btn, header, stars, world_strip, numfix
import build_screens as B
import os
_btn = btn
def btn(src, x, y, w, h, label, sub=None, dark=False):
    # make the button image at exactly the requested size (kind taken from the name)
    kind = src.split('_')[1]; name = f'btn_{kind}_{w}x{h}'
    if not os.path.exists(f'img/ui/{name}.png'): button(name, w, h, kind)
    return _btn(name, x, y, w, h, label, sub, dark)

# ---- extra glyphs for gear slots
U.GLYPH['cuirass'] = """................
..kkk......kkk..
.kyyyk....kyyyk.
.kyoookkkkoooyk.
..kyooooooooyk..
..kyoyyooyyoyk..
..kyoooooooook..
..kyoyyyyyyook..
..kyooooooooyk..
..kbooooooooobk.
...kbbooooobbk..
...kkbbbbbbkk...
....kkkkkkkk....
................
................
................"""
U.GLYPH['bracer'] = """................
....kkkkkkkk....
...kyyyyyyyyk...
...kyoooooobk...
...kkkkkkkkkk...
...kyoyyyyobk...
...kyoooooobk...
...kkkkkkkkkk...
...kyyyyyyyyk...
...kyoooooobk...
...kybbbbbbbk...
...kkkkkkkkkk...
................
................
................
................"""
for g in ('cuirass', 'bracer'): U.glyph(g, 2)
Image.open('img/ic/helmet.png').convert('RGBA').save('img/ic/helm16.png')
import make_ui as M
M.epx(Image.open('img/ic/helmet.png').convert('RGBA')).save('img/ic/helmet32.png')

STATS = [('HP', '12,480', '+1,200', 'cur_ich'), ('ATK', '2,310', '+460', 'swords'), ('DEF', '860', '', 'helm16'), ('SPD', '118', '+4%', 'back'),
         ('CRIT', '15%', '+8%', 'star'), ('CRIT DMG', '150%', '+10%', 'storm'), ('Energy', '+10%', '', 'divine'), ('Lifesteal', '0%', '', 'flame')]
GEAR = [('Head', 'Titanbane Helm', '★★★ +7', 'helmet32', True), ('Body', 'Titanbane Cuirass', '★ +3', 'cuirass', True), ('Arm', 'empty', 'Raid I drops', 'bracer', False)]

for n, w, h, kw in [('pnl_330x456', 330, 456, {}), ('pnl_602x456', 602, 456, {}), ('stat_290x30', 290, 30, {'studs': False}), ('stat_284x30', 284, 30, {'studs': False}),
                    ('skill_590x118', 590, 118, {}), ('gslot_60', 60, 60, {'fill': ('2a3470', '1b2350')}), ('gslot_60_empty', 60, 60, {'fill': ('151a3c', '121633')}),
                    ('box_306x96', 306, 96, {}), ('pnl_250x456', 250, 456, {}), ('pnl_440x300', 440, 300, {}), ('pnl_440x150', 440, 150, {}),
                    ('stat_222x28', 222, 28, {'studs': False}), ('scroll_300x456', 300, 456, {'fill': ('f7dcc0', 'e8b58c'), 'studs': False}),
                    ('pnl_340x456', 340, 456, {}), ('pnl_300x456', 300, 456, {}), ('stat_272x28', 272, 28, {'studs': False}), ('gslot_52', 52, 52, {'fill': ('2a3470', '1b2350')}),
                    ('gslot_52_empty', 52, 52, {'fill': ('151a3c', '121633')}), ('stat_210x28', 210, 28, {'studs': False}), ('stat_210x30', 210, 30, {'studs': False})]:
    frame(n, w, h, key=n.startswith('pnl') or n.startswith('skill'), **kw)
for n, w, h, k in [('btn_green_190x46', 190, 46, 'green'), ('btn_violet_150x46', 150, 46, 'violet'), ('btn_stone_150x46', 150, 46, 'stone'),
                   ('btn_gold_110x36', 110, 36, 'gold'), ('btn_navy_110x36', 110, 36, 'navy'), ('btn_gold_96x32', 96, 32, 'gold'), ('btn_navy_96x32', 96, 32, 'navy'),
                   ('btn_green_200x44', 200, 44, 'green'), ('btn_violet_130x44', 130, 44, 'violet'), ('btn_stone_130x44', 130, 44, 'stone'),
                   ('btn_green_176x44', 176, 44, 'green'), ('btn_violet_104x44', 104, 44, 'violet'), ('btn_stone_104x44', 104, 44, 'stone'), ('btn_gold_102x36', 102, 36, 'gold'), ('btn_navy_102x36', 102, 36, 'navy')]:
    button(n, w, h, k)

def form_chips(x, y, labels, on=0, w=96):
    out = ''
    for i, l in enumerate(labels):
        o = i == on
        out += img(f'ui/btn_{"gold" if o else "navy"}_96x32.png', x + i * (w + 6), y) + ctxt(x + i * (w + 6), y + 8, w, l, 'L' + ('' if o else ' ol'), f'font-size:11px;color:{"var(--ink)" if o else "var(--white)"}')
    return out

def badge(x, y, html, bg='var(--n1)', col='var(--white)'):
    return f'<div class="ctr" style="left:{x}px;top:{y}px;height:24px;background:{bg};border:2px solid var(--ink);box-shadow:inset 0 0 0 1px var(--g1);padding:0 8px"><span class="L ol" style="font-size:11px;color:{col}">{numfix(html)}</span></div>'

def stat_rows(x, y, cols, frame_name, w, gap=34, colgap=8):
    """Fixed columns on every row (owner: 'too disorganized'): icon · label (left) · value (right-aligned) · bonus (right-aligned).
    A stat with no bonus keeps its value in the value column. Everything is centred on the row face."""
    out = ''
    hh = int(re.search(r'x(\d+)$', frame_name).group(1))
    ft, fh = 4, hh - 8                                           # face rows: below the 4-px top rim, above the 4-px lip
    for i, (a, v, b, ic) in enumerate(STATS):
        cx = x + (i % cols) * (w + colgap); cy = y + (i // cols) * gap
        out += img(f'ui/{frame_name}.png', cx, cy)
        out += ctr(cx + 6, cy + ft, 20, fh, f'<img src="img/ic/{ic}.png" style="width:16px;height:16px;image-rendering:pixelated">', '')
        out += ctr(cx + 30, cy + ft, 70, fh, a, 'L ol', 'font-size:11px;justify-content:flex-start')
        out += ctr(cx + 100, cy + ft, 54, fh, v, 'N ol', 'font-size:12px;justify-content:flex-end')
        if b: out += ctr(cx + w - 56, cy + ft, 48, fh, b, 'N', 'font-size:11px;color:var(--leaf3);justify-content:flex-end')
    return out

def gear_slot(x, y, size, slot, name, sub, icon, filled):
    out = img(f'ui/gslot_{size}{"" if filled else "_empty"}.png', x, y)
    # slot name over the icon, the pair centred in the slot (equal gaps on every side)
    out += ctr(x, y, size, size, f'<span class="n8" style="color:var(--n5)">{slot}</span><img src="img/ic/{icon}.png" style="width:30px;height:30px;image-rendering:pixelated;{"" if filled else "opacity:.3;filter:grayscale(1)"}">', 'col', 'gap:2px;padding-bottom:2px')
    return out

def skills_block(x, y, w, ink=False):
    c1, c2, c3 = ('#5e3d0f', '#3d2219', '#6b3a2a') if ink else ('var(--g3)', 'var(--n6)', 'var(--n5)')
    o = '' if ink else ' ol'; narrow = w < 400
    tag = txt(x, y + 18, 'Lv 3 · hits 4 enemies', 'L', f'font-size:10px;color:{"#a3261e" if ink else "var(--f2)"}') if narrow else txt(x + w - 130, y + 1, 'Lv 3 · hits 4 enemies', 'L', 'font-size:10px;color:var(--f2)')
    d1 = y + (34 if narrow else 20); p = d1 + (38 if narrow else 30); d2 = p + 18; bl = d2 + (36 if narrow else 22)
    s = txt(x, y, 'Ultimate · Aegis Storm', 'L' + o, f'font-size:13px;color:{c1}') + tag
    s += txt(x, d1, 'Chain lightning hits 4 enemies for 260% ATK each; the first is stunned for 1 s.', 'L', f'font-size:11px;color:{c2};text-transform:none;width:{w}px;line-height:16px')
    s += txt(x, p, 'Passive · Thunderer', 'L' + o, f'font-size:12px;color:{c1}')
    s += txt(x, d2, 'Basic attacks have a 20% chance to chain to 1 more enemy for 50%.', 'L', f'font-size:11px;color:{c2};text-transform:none;width:{w}px;line-height:16px')
    s += txt(x, bl, 'Basic · 110% ATK to a random enemy', 'L', f'font-size:10px;color:{c3};text-transform:none')
    return s

# ============================================================== A · Codex Page (closest to the reference)
a = img('bg_page.png', 0, 0) + header('Zeus', B.STD_CURS)
a += img('ui/pnl_330x456.png', 8, 76) + form_chips(22, 92, ['Normal', 'Shiny', 'Skins'])
a += world_strip(22, 132, 302, 206, .3) + '<div class="t" style="left:22px;top:132px;width:302px;height:206px;box-shadow:inset 0 0 0 2px var(--ink),inset 0 0 0 4px var(--g2)"></div>'
a += img('ui/pedestal.png', 98, 300, 'width:150px;height:30px') + img('zeus.png', 92, 140, 'width:168px;height:168px')
a += img('ui/el_storm.png', 30, 142, 'width:30px') + badge(30, 178, 'Storm', 'var(--n1)', 'var(--g3)')
a += badge(30, 300, 'Mystic · ATK ×1.1 · HP ×0.95', 'rgba(13,11,20,.85)', 'var(--ab3)')
a += badge(250, 142, 'GOD', 'var(--g0)', 'var(--g3)') + badge(264, 176, 'Greek', 'var(--lap)')
a += stars(26, 350, 2) + txt(88, 347, 'Ascension 2★', 'L', 'font-size:10px;color:var(--n5)') + txt(232, 344, '<img class="cur" src="img/ic/swords.png"> 18,420', 'N ol', 'font-size:14px;color:var(--g3)')
a += img('ui/box_306x96.png', 20, 368, 'height:64px') + txt(32, 378, 'Level', 'L ol', 'font-size:11px;color:var(--n5)') + txt(32, 396, '32<span style="font-size:12px;color:var(--n4)">/40</span>', 'N ol', 'font-size:20px;color:var(--g3)')
a += '<div class="t" style="left:112px;top:382px;width:96px;height:10px;background:var(--ink);border:1px solid var(--g1)"><div style="width:62%;height:100%;background:var(--ab2)"></div></div>'
a += txt(112, 398, '<img class="cur" src="img/ic/scroll.png"> 4,200', 'N ol', 'font-size:11px') + btn('btn_gold_110x36', 210, 382, 110, 36, 'Level up', None, dark=True)
a += img('ui/box_306x96.png', 20, 440, 'height:84px') + txt(32, 450, 'Blessing · Hawk-Eyed', 'L ol', 'font-size:12px;color:var(--ice3)') + badge(236, 446, 'Rare', 'var(--lap)')
a += txt(32, 470, '+8% CRIT, +10% CRIT DMG · ⚔️ Striker tag', 'L', 'font-size:10px;color:var(--n5);text-transform:none') + btn('btn_navy_110x36', 32, 484, 110, 32, 'Roll · 1') + btn('btn_navy_110x36', 150, 484, 110, 32, 'Focused · 3')
a += img('ui/pnl_602x456.png', 348, 76) + stat_rows(362, 92, 2, 'stat_284x30', 284)
a += img('ui/skill_590x118.png', 354, 228, 'width:590px;height:138px') + skills_block(370, 246, 556)
a += txt(362, 372, 'Gear · Titanbane 2-set: +12% ATK, ultimates +25% vs bosses', 'L ol', 'font-size:11px;color:var(--g3);text-transform:none')
for i, (sl, nm, sub, ic, f) in enumerate(GEAR):
    gx = 362 + i * 196
    a += gear_slot(gx, 392, 60, sl, nm, sub, ic, f) + txt(gx + 66, 398, nm, 'L ol', 'font-size:11px;text-transform:none' + ('' if f else ';color:var(--n4)')) + txt(gx + 66, 416, sub, 'N' if f else 'L', 'font-size:11px;color:' + ('var(--g3)' if f else 'var(--n4);text-transform:none'))
a += btn('btn_green_190x46', 362, 468, 190, 46, 'Add to squad') + btn('btn_violet_150x46', 562, 468, 150, 46, 'Ascend') + btn('btn_stone_150x46', 722, 468, 150, 46, 'Evolve 🔒')
a += '<div class="t" style="left:700px;top:462px;width:14px;height:14px;background:var(--f2);border:2px solid var(--ink);border-radius:50%"></div>'
a += txt(880, 482, 'Gods<br>don\'t evolve', 'L', 'font-size:9px;color:var(--n4);text-transform:none;line-height:12px')
_unused_a = (HEAD.format(t='10 Unit A · Codex Page') + a + TAIL.format(tag='10 Unit detail sample A · Codex Page · placeholder art'))

# ============================================================== B · Shrine (statue in the middle)
b = img('bg_page.png', 0, 0) + header('Zeus', B.STD_CURS)
# panel content inset: 20 units from every panel edge (frame 10-12 + 8 padding)
b += img('ui/pnl_250x456.png', 8, 76) + txt(28, 96, 'Stats', 'L ol', 'font-size:13px;color:var(--g3)')
b += stat_rows(28, 118, 1, 'stat_210x30', 210, gap=31)
b += txt(28, 372, 'Level <span class="N" style="font-size:18px;color:var(--g3)">32</span><span class="N" style="font-size:11px;color:var(--n4)">/40</span>', 'L ol', 'font-size:11px')
b += '<div class="t" style="left:28px;top:396px;width:210px;height:10px;background:var(--ink);border:1px solid var(--g1)"><div style="width:62%;height:100%;background:var(--ab2)"></div></div>'
b += btn('btn_gold_102x36', 28, 414, 102, 36, 'Level up', None, dark=True) + btn('btn_navy_102x36', 136, 414, 102, 36, 'Max')
b += ctr(28, 456, 210, 22, '<span style="display:flex;align-items:center;gap:5px"><img src="img/ic/scroll.png" style="width:16px;height:16px;image-rendering:pixelated"><span>4,200</span></span><span style="display:flex;align-items:center;gap:5px"><img src="img/ic/cur_gold.png" style="width:16px;height:16px;image-rendering:pixelated"><span>12.6K</span></span>', 'N ol', 'font-size:11px;line-height:1;gap:16px;justify-content:flex-start')
b += img('ui/pnl_440x300.png', 260, 76) + world_strip(268, 84, 424, 284, .15)
b += form_chips(300, 96, ['Normal', 'Shiny', 'Skins'], 0, 96)
b += img('ui/pedestal.png', 384, 318, 'width:180px;height:36px') + img('zeus.png', 380, 130, 'width:192px;height:192px')
b += img('ui/el_storm.png', 284, 138, 'width:30px') + badge(282, 174, 'Storm') + badge(282, 202, 'Mystic', 'var(--n1)', 'var(--ab3)') + badge(282, 230, 'Greek', 'var(--lap)')
b += badge(630, 136, 'GOD', 'var(--g0)', 'var(--g3)')
for i, (sl, nm, sub, ic, f) in enumerate(GEAR):
    b += gear_slot(626, 170 + i * 60, 52, sl, nm, sub, ic, f)
b += ctxt(260, 352, 440, '', '')
b += img('ui/pnl_440x150.png', 260, 382)
# info strip: 16 px padding inside the frame on every side (content box x 280-680, y 412-512); rows 10 apart (owner: fix spacing)
_st = ''.join(f'<img src="img/ui/star_{"on" if k < 2 else "off"}.png" style="width:9px;height:9px;image-rendering:pixelated">' for k in range(5))
b += ctr(280, 412, 260, 22, f'<span style="display:flex;gap:2px">{_st}</span><span>Ascension 2★ · 2 copies ready</span>', 'L', 'font-size:10px;color:var(--f3);text-transform:none;gap:8px;justify-content:flex-start')
b += ctr(540, 412, 140, 22, '<img src="img/ic/swords.png" style="width:16px;height:16px;image-rendering:pixelated"><span>18,420</span>', 'N ol', 'font-size:15px;line-height:1;color:var(--g3);gap:6px;justify-content:flex-end')
b += ctr(280, 444, 400, 14, '<span>Blessing · <span style="color:var(--ice3)">Hawk-Eyed</span> (Rare) · Titanbane 2-set +12% ATK</span>', 'L', 'font-size:10px;color:var(--n5);text-transform:none;justify-content:flex-start')
b += btn('btn_green_176x44', 280, 468, 176, 44, 'Add to squad') + btn('btn_violet_104x44', 464, 468, 104, 44, 'Ascend') + btn('btn_stone_104x44', 576, 468, 104, 44, 'Evolve')
b += img('ui/pnl_250x456.png', 708, 76) + txt(728, 96, 'Skills', 'L ol', 'font-size:13px;color:var(--g3)')
b += txt(728, 120, 'Ultimate · Aegis Storm', 'L ol', 'font-size:12px;color:var(--g3)') + txt(728, 140, 'Chain lightning hits 4 enemies for 260% ATK each; the first is stunned 1&nbsp;s.', 'L', 'font-size:10px;color:var(--n6);text-transform:none;width:210px;line-height:15px')
b += btn('btn_navy_110x36', 728, 204, 110, 32, 'Enhance') + txt(846, 212, 'Lv 3', 'N ol', 'font-size:12px')
b += txt(728, 252, 'Passive · Thunderer', 'L ol', 'font-size:12px;color:var(--g3)') + txt(728, 272, 'Basic attacks have a 20% chance to chain to 1 more enemy for 50%.', 'L', 'font-size:10px;color:var(--n6);text-transform:none;width:210px;line-height:15px')
b += txt(728, 334, 'Basic · 110% ATK to a random enemy', 'L', 'font-size:10px;color:var(--n5);text-transform:none;width:210px')
b += '<div class="t" style="left:728px;top:362px;width:210px;height:2px;background:var(--g1)"></div>'
b += txt(728, 374, 'Lore', 'L ol', 'font-size:12px;color:var(--g3)') + txt(728, 394, 'King of Olympus, who threw down Kronos and the Titans from the heights of Othrys.', 'L', 'font-size:10px;color:var(--n5);text-transform:none;width:210px;line-height:15px')
write('06-unit-detail.html', HEAD.format(t='06 Unit detail') + b + TAIL.format(tag='06 Unit detail (owner-chosen Shrine layout) · placeholder art'))

# ============================================================== C · Scroll & Armory (matches the Squad scroll)
c = img('bg_page.png', 0, 0) + header('Zeus', B.STD_CURS)
c += img('ui/scroll_300x456.png', 8, 76) + '<div class="t" style="left:0;top:70px;width:316px;height:14px;background:linear-gradient(#9a6a1c,#5e3d0f);border:2px solid var(--ink);border-radius:7px"></div>'
c += txt(26, 98, 'Zeus', 'L', 'font-size:22px;color:#5e3d0f;font-weight:700') + txt(26, 126, 'God · Storm · Mystic · Greek', 'L', 'font-size:10px;color:#6b3a2a')
c += stars(26, 146, 2) + txt(88, 143, '<span style="color:#6b3a2a">Power</span> <span class="N" style="font-size:13px;color:#3d2219">18,420</span>', 'L', 'font-size:10px')
c += '<div class="t" style="left:26px;top:166px;width:264px;height:2px;background:#c98a5e"></div>'
c += skills_block(26, 178, 264, ink=True)
c += '<div class="t" style="left:26px;top:318px;width:264px;height:2px;background:#c98a5e"></div>'
c += txt(26, 326, 'Blessing · Hawk-Eyed (Rare)', 'L', 'font-size:12px;color:#2a4fb8;text-transform:none') + txt(26, 346, '+8% CRIT, +10% CRIT DMG · Striker tag', 'L', 'font-size:10px;color:#3d2219;text-transform:none')
c += btn('btn_navy_110x36', 26, 368, 110, 32, 'Roll · 1') + btn('btn_navy_110x36', 144, 368, 110, 32, 'Focused · 3')
c += '<div class="t" style="left:26px;top:410px;width:264px;height:2px;background:#c98a5e"></div>'
c += txt(26, 420, 'Lore', 'L', 'font-size:12px;color:#5e3d0f') + txt(26, 438, 'King of Olympus, who threw down Kronos and the Titans from the heights of Othrys.', 'L', 'font-size:10px;color:#6b3a2a;text-transform:none;width:264px;line-height:15px')
c += img('ui/pnl_340x456.png', 316, 76) + world_strip(324, 84, 324, 440, .2)
c += form_chips(338, 92, ['Normal', 'Shiny', 'Skins'], 0, 96)
c += img('ui/pedestal.png', 396, 410, 'width:200px;height:40px') + img('zeus.png', 380, 186, 'width:232px;height:232px')
gpos = [(340, 182), (556, 268), (340, 344)]   # paper-doll slots: head near the head, body by the torso, arm by the hand
lines = [(392, 208, 450, 214), (556, 294, 520, 300), (392, 370, 440, 330)]
for (x1, y1, x2, y2) in lines:
    c += f'<svg class="t" style="left:0;top:0" width="960" height="540"><line x1="{x1}" y1="{y1}" x2="{x2}" y2="{y2}" stroke="#f2d065" stroke-width="2" stroke-dasharray="4 3"/></svg>'
for (gx, gy), (sl, nm, sub, ic, f) in zip(gpos, GEAR):
    c += gear_slot(gx, gy, 52, sl, nm, sub, ic, f) + txt(gx, gy + 54, sub, 'N ol' if f else 'L ol', 'font-size:10px;color:' + ('var(--g3)' if f else 'var(--n4);text-transform:none'))
c += badge(560, 136, 'GOD', 'var(--g0)', 'var(--g3)') + img('ui/el_storm.png', 340, 136, 'width:30px')
c += ctxt(316, 470, 340, 'Titanbane 2-set: +12% ATK · ultimates +25% vs bosses', 'L ol', 'font-size:10px;color:var(--g3);text-transform:none')
c += btn('btn_navy_110x36', 330, 488, 150, 36, 'Equip Best gear') + btn('btn_navy_110x36', 488, 488, 154, 36, 'Gear list')
c += img('ui/pnl_300x456.png', 652, 76) + txt(668, 94, 'Level <span class="N" style="font-size:18px;color:var(--g3)">32</span><span class="N" style="font-size:11px;color:var(--n4)">/40</span>', 'L ol', 'font-size:11px')
c += '<div class="t" style="left:668px;top:118px;width:268px;height:10px;background:var(--ink);border:1px solid var(--g1)"><div style="width:62%;height:100%;background:var(--ab2)"></div></div>'
c += stat_rows(664, 138, 1, 'stat_272x28', 272, gap=30)
c += btn('btn_gold_110x36', 664, 386, 130, 40, 'Level up', None, dark=True) + btn('btn_navy_110x36', 800, 386, 140, 40, 'x10 · Max')
c += btn('btn_green_200x44', 664, 434, 276, 44, 'Add to squad')
c += btn('btn_violet_130x44', 664, 484, 134, 40, 'Ascend') + btn('btn_stone_130x44', 806, 484, 134, 40, 'Evolve 🔒')
c += '<div class="t" style="left:790px;top:478px;width:14px;height:14px;background:var(--f2);border:2px solid var(--ink);border-radius:50%"></div>'
_unused_c = (HEAD.format(t='12 Unit C · Scroll & Armory') + c + TAIL.format(tag='12 Unit detail sample C · Scroll & Armory · placeholder art'))
print('unit samples built')
