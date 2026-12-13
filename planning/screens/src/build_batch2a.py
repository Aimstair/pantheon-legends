from items import rtile_a
# Mockup batch 2, part 1: core-loop popups over the live Home battle (UI spec 6.8, 6.15, 6.16, 6.17).
# Writes 10-result-clear, 11-result-wipe, 12-offline, 13-login, 14-quests.
# Numbers: Othrys Act 3 first clear (economy 3.1, 5, 7); login loop (economy 11.2); daily quests (11.3);
# offline (11.6) for a player who cleared Othrys (cap 8 h + 1 h) with Othrys Infinite best wave 40.
import os
from PIL import Image
from make_ui import frame
import make_ui2 as U
from make_ui2 import button, tile
from make_ui2 import tab as _tab
from build_screens import write, ctr, HEAD, TAIL, img, txt, ctxt, btn as _btn, numfix

def btn(src, x, y, w, h, label, sub=None, dark=False):
    kind = src.split('_')[1]; name = f'btn_{kind}_{w}x{h}'
    if not os.path.exists(f'img/ui/{name}.png'): button(name, w, h, kind)
    return _btn(name, x, y, w, h, label, sub, dark)
def pnl(name, w, h, **kw):
    frame(name, w, h, **kw); return name

U.GLYPH['ticket'] = """................
................
..kkkkkkkkkkkk..
..krrrrkrrrrrk..
..krRRrkrYYYrk..
.kkrrrr.rrrrrkk.
.krrRRrkrYYYrrk.
.kkrrrr.rrrrrkk.
..krRRrkrYYYrk..
..krrrrkrrrrrk..
..kkkkkkkkkkkk..
................
................
................
................
................"""
U.glyph('ticket')
for tier, nm in [(4, 'rw_gold'), (5, 'rw_prism'), (3, 'rw_silver'), (2, 'rw_bronze')]:
    tile(nm + '_56', 56, tier)

home = open('01-home.html', encoding='utf-8').read()
BODY = home.split('<div class="s3">', 1)[1].rsplit('<div class="mock-tag"', 1)[0]
DIM = '<div class="t" style="left:0;top:0;width:960px;height:540px;background:rgba(13,11,20,.62);z-index:40"></div>'
def page(name, title, html, tag):
    write(f'{name}.html', HEAD.format(t=title) + BODY + DIM + f'<div class="t" style="left:0;top:0;width:960px;height:540px;z-index:41">{html}</div>' + TAIL.format(tag=tag))

def rtile(x, y, frm, icon, n, label=None, first=False):
    return rtile_a(x, y, frm, icon, n, label, first=first)
def title_banner(x, y, w, text, fill=('e0502a', 'a3261e')):
    return img(f'ui/{pnl(f"ttl_{w}x46_{fill[0]}", w, 46, fill=fill)}.png', x, y) + ctxt(x, y + 9, w, text, 'L ol', 'font-size:22px;color:var(--g4)')

# ---------------------------------------------------------------- 10 clear
m = img(f'ui/{pnl("mod_560x380", 560, 380)}.png', 200, 96) + title_banner(290, 74, 380, 'Victory!')
m += img('ic/laurel.png', 262, 82, 'width:24px') + img('ic/laurel.png', 674, 82, 'width:24px;transform:scaleX(-1)')
m += ctxt(200, 134, 560, 'Act 1-3 · The Satyr Grove', 'L ol', 'font-size:14px;color:var(--g3)')
m += ctxt(200, 154, 560, '15 / 15 waves · 3:12', 'L', 'font-size:11px;color:var(--n5);text-transform:none')
for i, (mp, nm, lv) in enumerate([('med_zeus', 'Zeus', '32 → 33'), ('med_hoplite', 'Hoplite', '35'), ('med_heracles', 'Heracles', '30 → 31'), ('med_odysseus', 'Odysseus', '28')]):
    x = 262 + i * 112
    m += img(f'ui/{mp}.png', x + 14, 178, 'width:56px') + ctxt(x - 6, 236, 96, nm, 'L ol', 'font-size:10px') + ctxt(x - 6, 250, 96, 'Lv ' + lv, 'N ol', 'font-size:10px;color:' + ('var(--leaf3)' if '→' in lv else 'var(--n5)'))
m += f'<div class="t" style="left:224px;top:270px;width:512px;height:2px;background:var(--g1)"></div>' + ctxt(200, 278, 560, 'First clear rewards', 'L ol', 'font-size:11px;color:var(--g3)')
for i, r in enumerate([('rw_gold', 'cur_off', '1,200', 'Offerings'), ('rw_silver', 'laurel', '10', 'Greek Sigils'), ('rw_prism', 'thread', '1', 'Fate Thread'),
                       ('rw_bronze', 'scroll', '3,600', 'XP'), ('rw_bronze', 'cur_gold', '5,400', 'Gold')]):
    m += rtile(284 + i * 84, 308, *r, first=True)
m += btn('btn_navy_150x48', 228, 404, 150, 48, 'Back to map') + btn('btn_navy_150x48', 390, 404, 150, 48, 'Repeat') + btn('btn_gold_180x52', 552, 402, 180, 52, 'Next act', None, dark=True)
page('10-result-clear', '10 Result clear', m, '10 Battle result · clear (UI spec 6.16; with Auto-Next on, a 1.5 s toast replaces it) · placeholder art')

# ---------------------------------------------------------------- 11 wipe
w = img(f'ui/{pnl("mod_520x360", 520, 360)}.png', 220, 100) + title_banner(300, 78, 360, 'Your squad fell', ('52206e', '2a1240'))
# content 20 units inside the popup frame (x 240-720, y 120-440)
w += ctxt(220, 128, 520, 'Act 1-5 · Gorgon\'s Garden · wave 15 / 15 · Medusa at 38%', 'L ol', 'font-size:12px;color:var(--g3);text-transform:none')
w += '<div class="t" style="left:300px;top:148px;width:360px;height:14px;background:var(--ink);border:1px solid var(--g1)"><div style="width:38%;height:100%;background:var(--f2)"></div></div>'
w += img('medusa.png', 444, 166, 'width:72px;filter:grayscale(.2)')
w += btn('btn_green_276x44', 342, 244, 276, 46, '▶ Revive (ad)', None) + ctxt(220, 296, 520, 'Squad back at 50% HP, battle continues · 1 per act', 'L', 'font-size:10px;color:var(--n5);text-transform:none')
w += f'<div class="t" style="left:248px;top:316px;width:464px;height:2px;background:var(--g1)"></div>' + txt(248, 324, 'Get stronger', 'L ol', 'font-size:11px;color:var(--g3)')
tips = [('helm16', 'RP 2,340<br>yours 2,310', 'var(--f3)'), ('swords', 'Equip Best', 'var(--white)'), ('cur_off', 'Summon', 'var(--white)'), ('scroll', 'Level up', 'var(--white)')]
for i, (ic, t, col) in enumerate(tips):
    x = 248 + i * 118                                       # 4 chips of 110 + 8 gap = 464, centred in the popup
    w += img(f'ui/{pnl("tip_110x38", 110, 38, studs=False)}.png', x, 342)
    w += ctr(x, 342, 110, 38, f'<img src="img/ic/{ic}.png" style="width:16px;height:16px;image-rendering:pixelated"><span class="L ol" style="font-size:9px;line-height:11px;text-transform:none;color:{col}">{t}</span>', '', 'gap:6px')
w += btn('btn_navy_150x48', 405, 392, 150, 38, 'Retreat')
page('11-result-wipe', '11 Result wipe', w, '11 Battle result · wipe (UI spec 6.16; Revive is free with no ad available or the Ad-Free Pass) · placeholder art')

# ---------------------------------------------------------------- 12 offline
o = img(f'ui/{pnl("mod_540x336", 540, 336)}.png', 210, 100) + title_banner(300, 78, 360, 'Welcome back!', ('3d6be0', '1b2350'))
o += img('ui/btm_chest.png', 444, 126, 'width:72px')
o += ctxt(210, 200, 540, 'Away 6h 42m', 'L ol', 'font-size:14px;color:var(--g3)')
o += '<div class="t" style="left:330px;top:222px;width:300px;height:12px;background:var(--ink);border:1px solid var(--g1)"><div style="width:74%;height:100%;background:var(--g3)"></div></div>'
o += ctxt(210, 238, 540, 'Chest holds up to 9h · based on Othrys Infinite wave 40', 'L', 'font-size:10px;color:var(--n5);text-transform:none')
for i, r in enumerate([('rw_bronze', 'cur_gold', '1.21M', 'Gold'), ('rw_bronze', 'scroll', '806K', 'XP'), ('rw_silver', 'gem', '4,020', 'Ore'),
                       ('rw_gold', 'cur_off', '8,070', 'Offerings'), ('rw_prism', 'orb', '6', 'Eternal Dust')]):
    o += rtile(284 + i * 84, 262, *r)
# two equal buttons, 16 apart, centred on the modal; 20 below the reward labels, 28 above the frame
from make_ui2 import button as _button
_button('btn_navy_200x52', 200, 52, 'navy'); _button('btn_green_200x52', 200, 52, 'green')
o += btn('btn_navy_200x52', 272, 356, 200, 52, 'Claim') + btn('btn_green_200x52', 488, 356, 200, 52, '▶ Claim 2x', 'Ad')
page('12-offline', '12 Offline rewards', o, '12 Offline rewards (UI spec 6.15; economy 11.6) · placeholder numbers')

# ---------------------------------------------------------------- 13 login
l = img(f'ui/{pnl("mod_760x280", 760, 280)}.png', 100, 120) + title_banner(290, 98, 380, 'Daily Offering')
l += ctr(100, 144, 760, 16, 'A gift from the gods each day · missing a day pauses the loop, never resets it · <img class="cur" src="img/ic/thread.png" style="margin:0 3px 0 0">+1 Fate Thread daily once Blessings unlock', 'L', 'font-size:10px;color:var(--n5);text-transform:none')
days = [('cur_gold', '50K', 'Gold'), ('scroll', '20', 'XP Scrolls'), ('cur_off', '5,000', 'Offerings'), ('gem', '100', 'Ore'), ('orb', '20', 'Eternal Dust'), ('ticket', '1', 'Raid Ticket'), ('cur_off', '30,000', 'Offerings')]
for i, (ic, n, nm) in enumerate(days):
    x = 124 + i * 102; big = i == 6; st = 'done' if i < 2 else 'today' if i == 2 else 'later'
    fn = pnl(f'day_94x142_{st}', 94, 142, **({'fill': ('3d4a90', '2a3470')} if st == 'today' else {'fill': ('52206e', '2a1240')} if big else {}))
    l += img(f'ui/{fn}.png', x, 166)
    if st == 'today': l += f'<div class="t" style="left:{x}px;top:166px;width:94px;height:142px;box-shadow:0 0 0 2px var(--g4),0 0 14px 4px rgba(242,208,101,.7)"></div>'
    l += ctxt(x, 174, 94, f'Day {i + 1}', 'L ol', 'font-size:12px;color:' + ('var(--g4)' if st != 'done' else 'var(--n4)'))
    l += img(f'ic/{ic}.png', x + 23, 196, f'width:48px;height:48px' + (';opacity:.4' if st == 'done' else ''))
    l += ctxt(x, 250, 94, n, 'N ol', 'font-size:14px' + (';color:var(--n4)' if st == 'done' else ';color:var(--g3)' if big else ''))
    l += ctxt(x, 270, 94, nm, 'L', 'font-size:9px;text-transform:none;color:var(--n5)')
    if st == 'done': l += img('ic/check.png', x + 39, 286)
l += btn('btn_gold_180x48', 390, 328, 180, 48, 'Claim Day 3', None, dark=True)
page('13-login', '13 Login rewards', l, '13 Daily login, 7-day loop (UI spec 6.17; economy 11.2) · placeholder art')

# ---------------------------------------------------------------- 14 quests (side panel, right)
q = img(f'ui/{pnl("side_420x540", 420, 540)}.png', 540, 0)
q += txt(560, 20, 'Quests', 'L ol', 'font-size:20px;color:var(--g3)') + txt(790, 26, 'Resets in 7h 18m', 'L ol', 'font-size:10px;color:var(--n5);text-transform:none;width:150px;text-align:right')
for i, lbl in enumerate(['Daily', 'Weekly', 'Achievements']):
    tn = f'tab_{"on" if i == 0 else "off"}_122x30'
    if not os.path.exists(f'img/ui/{tn}.png'): _tab(tn, 122, 30, i == 0)
    q += img(f'ui/{tn}.png', 560 + i * 128, 50) + ctr(560 + i * 128, 50, 122, 30, lbl, 'L' + ('' if i == 0 else ' ol'), 'font-size:12px;color:' + ('var(--ink)' if i == 0 else 'var(--n4)'))
rows = [('Clear 3 Story acts', 3, 3, 'claim'), ('Reach wave 50 in any Infinite', 41, 50, 'go'), ('Summon 100 times', 100, 100, 'claim'),
        ('Level up a unit', 1, 1, 'done'), ('Do 1 Raid', 0, 1, 'go')]
for i, (t, a, b, st) in enumerate(rows):
    y = 88 + i * 68                                         # rows 64 tall, 4 apart; content block centred in the row
    q += img(f'ui/{pnl("qrow_380x64", 380, 64, studs=False, **({"fill": ("151a3c", "121633")} if st == "done" else {}))}.png', 560, y)
    q += txt(572, y + 8, t, 'L ol', 'font-size:11px;text-transform:none' + (';color:var(--n4)' if st == 'done' else ''))
    q += f'<div class="t" style="left:572px;top:{y + 25}px;width:170px;height:10px;background:var(--ink);border:1px solid var(--g1)"><div style="width:{int(100 * a / b)}%;height:100%;background:{"var(--leaf2)" if a >= b else "var(--ab2)"}"></div></div>'
    q += txt(748, y + 24, f'{a}/{b}', 'N ol', 'font-size:10px')
    q += img('ic/crown.png', 572, y + 38) + txt(590, y + 39, '+10 pass XP', 'L', 'font-size:9px;color:var(--n5);text-transform:none')
    if st == 'claim': q += btn('btn_gold_96x36', 832, y + 14, 96, 36, 'Claim', None, dark=True)
    elif st == 'go': q += btn('btn_navy_96x36', 832, y + 14, 96, 36, 'Go')
    else: q += img('ic/check.png', 872, y + 24)
q += img(f'ui/{pnl("bonus_380x80", 380, 80, fill=("52206e", "2a1240"))}.png', 560, 432)
q += txt(572, 442, 'All 5 done · 3/5', 'L ol', 'font-size:11px;color:var(--g3)')
q += '<div class="t" style="left:572px;top:460px;width:170px;height:10px;background:var(--ink);border:1px solid var(--g1)"><div style="width:60%;height:100%;background:var(--g3)"></div></div>'
q += txt(572, 480, '<img class="cur" src="img/ic/cur_off.png"> 5,000 &nbsp;<img class="cur" src="img/ic/thread.png"> 2 Fate Threads &nbsp;<img class="cur" src="img/ic/crown.png"> 50 pass XP', 'L', 'font-size:11px;text-transform:none')
q += btn('btn_gold_96x36', 832, 448, 96, 36, 'Claim all', None, dark=True)
write('14-quests.html', HEAD.format(t='14 Quests') + BODY
    + '<div class="t" style="left:0;top:0;width:540px;height:540px;background:rgba(13,11,20,.35);z-index:40"></div>'
    + f'<div class="t" style="left:0;top:0;width:960px;height:540px;z-index:41">{q}</div>' + TAIL.format(tag='14 Quests side panel, Daily tab (UI spec 6.8; economy 11.3) · battle keeps running on the left'))
print('batch 2a built')
