from items import rtile_a
# Mockup batch 2, part 3: age screen, Settings, Profile, unlock moment, helper picker, Pets, Inventory.
# UI spec 6.1, 6.4, 6.14, 6.17, 3.1 (profile), flow "Stage info -> Helper picker -> battle"; GDD 5.8 pets, 9.6 helpers; FTUE unlock order.
# Writes 20-age .. 26-inventory. Every label sits in a centring box (UI spec 2.3).
import os
from make_ui import frame, medallion, GOLD, SILVER, STONE, BRONZE
from make_ui2 import button, tile, tab as _tab
from build_screens import write, ctr, HEAD, TAIL, img, txt, ctxt, btn as _btn, header, STD_CURS, numfix

def pnl(name, w, h, **kw):
    if not os.path.exists(f'img/ui/{name}.png'): frame(name, w, h, **kw)
    return name
def btn(src, x, y, w, h, label, sub=None, dark=False):
    kind = src.split('_')[1]; name = f'btn_{kind}_{w}x{h}'
    if not os.path.exists(f'img/ui/{name}.png'): button(name, w, h, kind)
    return _btn(name, x, y, w, h, label, sub, dark)
def tabs(x, y, labels, w, active=0, gap=4):
    out = ''
    for i, lbl in enumerate(labels):
        on = i == active; name = f'tab_{"on" if on else "off"}_{w}x30'
        if not os.path.exists(f'img/ui/{name}.png'): _tab(name, w, 30, on)
        out += img(f'ui/{name}.png', x + i * (w + gap), y)
        out += ctr(x + i * (w + gap), y, w, 30, lbl, 'L' + ('' if on else ' ol'), 'font-size:12px;color:' + ('var(--ink)' if on else 'var(--n4)'))
    return out
def chip(x, y, w, h, html, bg, cls='L ol', style='font-size:10px'):
    return f'<div class="ctr {cls}" style="left:{x}px;top:{y}px;width:{w}px;height:{h}px;background:{bg};border:2px solid var(--ink);box-sizing:border-box;{style}">{numfix(html)}</div>'
def rtile(x, y, frm, icon, n, label=None, dim=False):
    return rtile_a(x, y, frm, icon, n, label, dim=dim)
def toggle(x, y, on):
    bg = 'var(--leaf2)' if on else 'var(--n1)'; knob = 'left:21px' if on else 'left:2px'
    return (f'<div class="t" style="left:{x}px;top:{y}px;width:40px;height:20px;background:{bg};border:2px solid var(--ink);box-shadow:inset 0 0 0 1px var(--g1)">'
            f'<div style="position:absolute;top:2px;{knob};width:13px;height:12px;background:var(--g3);border:1px solid var(--ink)"></div></div>')
def seg(x, y, opts, active, w=84):
    out = ''
    for i, o in enumerate(opts):
        on = i == active
        out += chip(x + i * (w + 2), y, w, 26, o, 'var(--g2)' if on else '#1b2350', 'L' + ('' if on else ' ol'), 'font-size:10px;text-transform:none;color:' + ('var(--ink)' if on else 'var(--n5)'))
    return out
def closex(x, y):
    return btn('btn_red_40x36', x, y, 40, 36, '<span style="font-size:16px">✕</span>')
def avatar(key, d, rim, portrait=None):
    name = f'av_{key}_{d}'
    if not os.path.exists(f'img/ui/{name}.png'): medallion(name, d, rim, 0, portrait)
    return name
for t_, n_ in [(1, 'tile_sil_t1_72'), (2, 'tile_sil_t2_72'), (3, 'tile_sil_t3_72'), (4, 'tile_sil_t4_72')]:
    if not os.path.exists(f'img/ui/{n_}.png'): tile(n_, 72, t_)
for tier, nm in [(4, 'rw_gold'), (5, 'rw_prism'), (3, 'rw_silver'), (2, 'rw_bronze')]:
    if not os.path.exists(f'img/ui/{nm}_56.png'): tile(nm + '_56', 56, tier)

home = open('01-home.html', encoding='utf-8').read()
HOME = home.split('<div class="s3">', 1)[1].rsplit('<div class="mock-tag"', 1)[0]
modes = open('07-modes.html', encoding='utf-8').read()
MODES = modes.split('<div class="s3">', 1)[1].rsplit('<div class="mock-tag"', 1)[0]
def over(base, html, name, title, tag, dim=.62):
    write(f'{name}.html', HEAD.format(t=title) + base + f'<div class="t" style="left:0;top:0;width:960px;height:540px;background:rgba(13,11,20,{dim});z-index:40"></div>'
          + f'<div class="t" style="left:0;top:0;width:960px;height:540px;z-index:41">{html}</div>' + TAIL.format(tag=tag))
def title_banner(x, y, w, text, fill=('e0502a', 'a3261e')):
    return img(f'ui/{pnl(f"ttl_{w}x46_{fill[0]}", w, 46, fill=fill)}.png', x, y) + ctr(x, y, w, 46, text, 'L ol', 'font-size:20px;color:var(--g4)')

# ================================================================ 20 Age screen (first launch, after boot)
a = img('bg_othrys_960.png', 0, -60) + '<div class="t" style="left:0;top:0;width:960px;height:540px;background:rgba(13,11,20,.55)"></div>'
a += ctr(0, 28, 960, 44, 'Pantheon Legends', 'L ol', 'font-size:34px;color:var(--g4);letter-spacing:2px')
a += ctr(0, 74, 960, 20, 'Idle RPG', 'L ol', 'font-size:13px;color:var(--n6);letter-spacing:3px')
a += img(f'ui/{pnl("age_440x356", 440, 356)}.png', 260, 110)
a += ctr(260, 124, 440, 30, 'What year were you born?', 'L ol', 'font-size:16px;color:var(--g3);text-transform:none')
a += ctr(276, 154, 408, 36, 'We use it to set up chat and ads for your age. It is not shared.', 'L', 'font-size:10px;color:var(--n5);text-transform:none;white-space:normal;text-align:center;line-height:14px')
a += f'<div class="t" style="left:380px;top:200px;width:200px;height:168px;background:var(--ink);border:2px solid var(--g1);overflow:hidden"></div>'
for i, yr in enumerate(['2008', '2009', '', '2010', '2011']):
    y = 202 + i * 33
    if i == 2: a += ctr(384, y, 192, 32, 'Select year', 'L', 'font-size:12px;color:var(--n4);text-transform:none', ) + f'<div class="t" style="left:384px;top:{y}px;width:192px;height:32px;border-top:2px solid var(--g2);border-bottom:2px solid var(--g2)"></div>'
    else: a += ctr(384, y, 192, 32, f'<span class="N" style="font-size:13px;color:var(--n{4 if i in (0, 4) else 5})">{yr}</span>')
a += btn('btn_stone_200x48', 380, 376, 200, 48, 'Continue')
a += ctr(260, 428, 440, 14, 'Continue unlocks once a year is picked', 'L', 'font-size:9px;color:var(--n4);text-transform:none')
a += '<div class="t" style="left:330px;top:486px;width:300px;height:8px;background:var(--ink);border:1px solid var(--g1)"><div style="width:100%;height:100%;background:var(--g3)"></div></div>'
a += ctr(330, 498, 300, 16, 'Loaded · tip: tap a glowing medallion to cast an ultimate', 'L', 'font-size:9px;color:var(--n5);text-transform:none')
write('20-age.html', HEAD.format(t='20 Age screen') + a + TAIL.format(tag='20 Boot finished + age screen (UI spec 6.1; FTUE T0–T1) · neutral year wheel, no pre-filled adult year'))

# ================================================================ 21 Settings (Display section)
s = img('bg_page.png', 0, 0) + header('Settings', STD_CURS)
s += img(f'ui/{pnl("set_nav_220x456", 220, 456)}.png', 16, 76)
secs = ['Sound', 'Display', 'Notifications', 'Account', 'Privacy', 'Chat', 'Support', 'Delete account']
for i, sname in enumerate(secs):
    on = i == 1; y = 90 + i * 50; red = sname == 'Delete account'
    s += chip(30, y, 192, 42, sname, 'var(--g2)' if on else '#1b2350', 'L' + ('' if on else ' ol'), 'font-size:12px;color:' + ('var(--ink)' if on else 'var(--f3)' if red else 'var(--n6)'))
s += img(f'ui/{pnl("set_main_700x456", 700, 456)}.png', 244, 76)
s += txt(262, 90, 'Display', 'L ol', 'font-size:16px;color:var(--g3)')
rows = [('Large text', 'Bigger text in menus and battle', ('t', True)), ('Reduce flashing', 'Softer ultimate flash and screen shake', ('t', False)),
        ('Damage numbers', 'Show the numbers over enemies', ('s', ['On', 'Crits only', 'Off'], 0)),
        ('Ultimate cut-ins', 'The frieze banner when an ultimate is cast', ('s', ['All', 'First per wave', 'Off'], 0)),
        ('Left-handed controls', 'Swap the left and right button columns', ('t', False)), ('Battery saver', '30 fps and fewer effects', ('t', False)),
        ('Clip-mode guide', 'Show the 9:16 frame in clip mode', ('t', True)), ('Show tips', 'Pythia\'s hints for new features', ('t', True))]
for i, (k, sub, ctl) in enumerate(rows):
    y = 122 + i * 48
    s += img(f'ui/{pnl("set_row_668x44", 668, 44, studs=False)}.png', 260, y)
    s += ctr(274, y, 380, 44, f'<span class="L ol" style="font-size:12px;text-transform:none">{k}</span><span class="L" style="font-size:9px;color:var(--n5);text-transform:none">{sub}</span>', 'col', 'align-items:flex-start;gap:5px')
    if ctl[0] == 't': s += toggle(872, y + 12, ctl[1])
    else: s += seg(912 - len(ctl[1]) * 104 + 2, y + 9, ctl[1], ctl[2], 102)
s += ctr(244, 508, 700, 14, 'Pantheon Legends <span class="N" style="font-size:9px">v1.0.0</span> · player ID <span class="N" style="font-size:9px">8F3K-22QX</span>', 'L', 'font-size:9px;color:var(--n4);text-transform:none')
write('21-settings.html', HEAD.format(t='21 Settings') + s + TAIL.format(tag='21 Settings · Display section (UI spec 6.14) · placeholder art'))

# ================================================================ 22 Profile (modal over Home)
# ID card layout (owner asked to rearrange, 2026-12-13): identity column left, 2x2 stat tiles right,
# account banner full width, Settings centred. Modal 560x356; 24 px padding inside the frame.
from make_ui2 import button as _button
_button('btn_navy_76x26', 76, 26, 'navy'); _button('btn_navy_64x26', 64, 26, 'navy')
p = img(f'ui/{pnl("prof_560x356", 560, 356)}.png', 200, 96) + title_banner(330, 74, 300, 'Profile', ('3d6be0', '1b2350')) + closex(724, 104)
CX = 304                                                   # identity column centre (x 224..384)
p += f'<div class="t" style="left:{CX - 56}px;top:126px;width:112px;height:112px;border-radius:50%;background:radial-gradient(circle,rgba(242,208,101,.35),rgba(242,208,101,0) 70%)"></div>'
p += img('ui/med_player.png', CX - 44, 134, 'width:88px;height:88px')
p += ctr(224, 228, 160, 22, 'Summoner', 'L ol', 'font-size:18px;color:var(--white);text-transform:none')
p += btn('btn_navy_76x26', CX - 38, 254, 76, 26, 'Rename')
# level row and player ID row span the column
p += ctr(224, 290, 160, 16, '<span class="L" style="font-size:10px;color:var(--g3)">Lv</span><span class="N ol" style="font-size:13px">23</span><span class="N" style="font-size:9px;color:var(--n5)">· 62%</span>', '', 'gap:5px')
p += '<div class="t" style="left:232px;top:310px;width:144px;height:8px;background:var(--ink);border:1px solid var(--g1)"><div style="width:62%;height:100%;background:var(--ab2)"></div></div>'
# stat tiles: icon well left, label over value right
stats = [('swords32', 'Squad Power', '48.2K'), ('laurel32', 'Story', 'Othrys · Act 3'), ('crown32', 'Collection', '9 / 30'), ('social32', 'Support unit', 'Zeus Lv 32')]
for i, (ic, k, v) in enumerate(stats):
    x = 400 + (i % 2) * 172; y = 128 + (i // 2) * 76
    p += img(f'ui/{pnl("pstat_164x68", 164, 68, studs=False)}.png', x, y)
    p += ctr(x + 8, y + 12, 44, 44, f'<img src="img/ic/{ic}.png" style="width:28px;height:28px;image-rendering:pixelated">', '', 'background:var(--ink);border:2px solid var(--g1)')
    p += ctr(x + 60, y, 96, 68, f'<span class="L" style="font-size:9px;color:var(--n5);text-transform:none">{k}</span><span class="L ol" style="font-size:12px;color:var(--g3);text-transform:none;white-space:nowrap">{numfix(v)}</span>', 'col', 'align-items:flex-start;gap:5px')
# player ID under the tiles, right column
p += img(f'ui/{pnl("pid_336x34", 336, 34, studs=False, fill=("151a3c", "121633"))}.png', 400, 284)
p += ctr(412, 284, 230, 34, '<span class="L" style="font-size:9px;color:var(--n5)">Player ID</span><span class="N ol" style="font-size:13px">8F3K-22QX</span>', '', 'gap:8px;justify-content:flex-start')
p += btn('btn_navy_64x26', 664, 288, 64, 26, 'Copy')
# account banner, full width
p += img(f'ui/{pnl("plink_512x60", 512, 60, fill=("52206e", "2a1240"))}.png', 224, 332)
p += ctr(240, 332, 300, 60, '<span class="L ol" style="font-size:12px;color:var(--f3)">Guest account</span><span class="L" style="font-size:9px;color:var(--n5);text-transform:none">Link Google Play Games so your progress is never lost</span>', 'col', 'align-items:flex-start;gap:6px')
p += btn('btn_green_150x44', 572, 340, 150, 44, 'Link account')
p += btn('btn_navy_150x38', 405, 404, 150, 38, 'Settings')
over(HOME, p, '22-profile', '22 Profile', '22 Profile modal from the player medallion (UI spec 3.1, 6.17) · placeholder art')

# ================================================================ 23 Unlock moment (modal over Home)
u = img(f'ui/{pnl("unl_440x300", 440, 300, fill=("3d4a90", "2a3470"))}.png', 260, 124) + title_banner(330, 102, 300, 'New feature!')
u += f'<div class="t" style="left:432px;top:158px;width:96px;height:96px;border-radius:50%;background:radial-gradient(circle,rgba(242,208,101,.55),rgba(242,208,101,0) 70%)"></div>'
u += img('ic/up.png', 456, 182, 'width:48px;height:48px')
u += ctr(260, 260, 440, 30, 'Ascension', 'L ol', 'font-size:20px;color:var(--g4)')
u += ctr(290, 292, 380, 40, 'Feed copies of a unit to it to raise its stars. Each star adds stats, up to 5.', 'L', 'font-size:11px;color:var(--n6);text-transform:none;white-space:normal;text-align:center;line-height:16px')
u += btn('btn_navy_150x48', 314, 352, 150, 48, 'Later') + btn('btn_gold_150x48', 496, 352, 150, 48, 'Show me', None, dark=True)
over(HOME, u, '23-unlock', '23 Unlock moment', '23 Unlock moment after Othrys Act 6 (UI spec 6.17; FTUE unlock order) · "Show me" starts the hint pointer · placeholder art')

# ================================================================ 24 Helper picker (modal over Modes, after Fight)
h = img(f'ui/{pnl("help_700x440", 700, 440)}.png', 130, 72) + title_banner(330, 50, 300, 'Pick a helper', ('3d6be0', '1b2350')) + closex(766, 120)
h += img(f'ui/{pnl("hstage_604x44", 604, 44, studs=False, fill=("151a3c", "121633"))}.png', 150, 116)
h += ctr(162, 116, 390, 44, '<span class="L ol" style="font-size:12px;color:var(--g3);text-transform:none">Act 1-3 · The Satyr Grove</span><span class="L" style="font-size:9px;color:var(--n5);text-transform:none">15 waves · boss on wave 15</span>', 'col', 'align-items:flex-start;gap:5px')
h += ctr(556, 116, 190, 44, '<span class="L" style="font-size:9px;color:var(--n5)">RP</span><span class="N ol" style="font-size:12px">1,940</span><span class="L" style="font-size:9px;color:var(--n5)">yours</span><span class="N ol" style="font-size:12px;color:var(--leaf3)">2,310</span>', '', 'gap:5px')
h += tabs(150, 168, ['Friends', 'Recommended'], 160, 0)
helpers = [('Nyx_Wanderer', 'zeus', 'Zeus', 44, '61.4K', 'ok', True), ('Thalassa', 'hop', 'Hoplite', 45, '52.0K', 'ok', False),
           ('IronHoplite', 'sil1', 'Valkyrie', 38, '47.7K', 'used', False), ('Sekhmet88', 'sil2', 'Sphinx', 35, '40.9K', 'ok', False)]
rim = {'zeus': (GOLD, 'img/p/zeus.png'), 'hop': (STONE, 'img/p/hoplite.png'), 'sil1': (SILVER, 'img/p/valkyrie.png'), 'sil2': (SILVER, 'img/p/sphinx.png')}
for i, (owner, av, unit, lv, pw, st, sel) in enumerate(helpers):
    x = 150 + (i % 2) * 334; y = 208 + (i // 2) * 92          # two cards of 326 + 8 gap = 660 = panel content width
    f = pnl('hcard_326x84_on', 326, 84, studs=False, fill=('3d4a90', '2a3470')) if sel else pnl('hcard_326x84', 326, 84, studs=False, fill=('151a3c', '121633'))
    h += img(f'ui/{f}.png', x, y, 'opacity:.5' if st == 'used' else '')
    if sel: h += f'<div class="t" style="left:{x}px;top:{y}px;width:326px;height:84px;box-shadow:0 0 0 2px var(--g4),0 0 10px 2px rgba(242,208,101,.55)"></div>'
    h += img(f'ui/{avatar(av, 56, *rim[av])}.png', x + 14, y + 14, 'opacity:.5' if st == 'used' else '')
    h += ctr(x + 82, y, 150, 84, f'<span class="L ol" style="font-size:13px;text-transform:none">{unit} <span class="N" style="font-size:11px;color:var(--g3);line-height:0">{lv}</span></span><span class="L" style="font-size:9px;color:var(--n5);text-transform:none">{owner}</span>', 'col', 'align-items:flex-start;gap:6px')
    h += ctr(x + 228, y + 20, 86, 44, ('<span class="L" style="font-size:9px;color:var(--n4);text-transform:none">used today</span>' if st == 'used'
                                     else f'<img class="cur" src="img/ic/swords.png"><span class="N ol" style="font-size:12px">{pw}</span>'), '', 'gap:5px')
h += ctr(150, 394, 660, 20, 'Helpers fight as a fifth ally · they don\'t count for synergies · not allowed in Infinite · each friend once a day', 'L', 'font-size:9px;color:var(--n5);text-transform:none')
h += ctr(150, 412, 660, 18, '+10 Friendship Points for you and the owner', 'L', 'font-size:9px;color:var(--leaf3);text-transform:none')
h += btn('btn_navy_180x48', 296, 438, 180, 48, 'No helper') + btn('btn_gold_180x48', 484, 438, 180, 48, 'Fight', None, dark=True)
over(MODES, h, '24-helper', '24 Helper picker', '24 Helper picker after Fight on a Story act (UI spec flow; GDD 9.6) · player names are examples · placeholder art')

# ================================================================ 25 Units hub · Pets tab
PET_ID = {'Pegasus Foal': 'pegasus', 'Cerberus Pup': 'cerberus', 'Sleipnir Foal': 'sleipnir', "Odin's Ravens": 'ravens', 'Bennu Chick': 'bennu', 'Sacred Scarab': 'scarab'}
PETS = [('Pegasus Foal', 3, 'divine', 12, 2, True), ('Cerberus Pup', 3, 'abyss', 8, 1, False), ('Sleipnir Foal', 3, 'storm', 5, 1, False),
        ('Odin\'s Ravens', 2, 'abyss', 15, 3, False), ('Bennu Chick', 4, 'flame', 1, 1, False), ('Sacred Scarab', 2, 'flame', 20, 2, False),
        ('Sacred Scarab', 2, 'flame', 1, 1, False), ('Odin\'s Ravens', 2, 'abyss', 1, 1, False), ('Cerberus Pup', 3, 'abyss', 3, 1, False),
        ('Sacred Scarab', 2, 'flame', 1, 1, False), ('Pegasus Foal', 3, 'divine', 1, 1, False), ('Odin\'s Ravens', 2, 'abyss', 1, 1, False)]
q = img('bg_page.png', 0, 0) + header('Bag', STD_CURS) + tabs(16, 72, ['Pets', 'Inventory', 'Codex'], 140, 0)
q += ctr(460, 72, 140, 30, '<span class="N ol" style="font-size:13px">14 / 100</span><span class="L" style="font-size:9px;color:var(--n5)">pets</span>', '', 'gap:6px')
q += img(f'ui/{pnl("pets_grid_560x420", 560, 420)}.png', 16, 112)
# same controls as Units and Inventory (owner 2026-12-13): search · sort · tier, then element chips, then one scrolling grid
q += img(f'ui/{pnl("isearch_244x28", 244, 28, studs=False, fill=("151a3c", "121633"))}.png', 40, 144)
q += ctr(50, 144, 224, 28, 'Search pets…', 'L', 'font-size:11px;color:var(--n4);text-transform:none;justify-content:flex-start')
q += img('ui/btn_navy_120x28.png', 292, 144) + ctr(292, 145, 120, 25, 'Sort: Rarest ▾', 'L ol', 'font-size:10px;text-transform:none')
q += img('ui/btn_navy_120x28.png', 420, 144) + ctr(420, 145, 120, 25, 'Tier: All ▾', 'L ol', 'font-size:10px;text-transform:none')
EL = [('All', None), ('Flame', 'flame'), ('Tide', 'tide'), ('Storm', 'storm'), ('Divine', 'divine'), ('Abyss', 'abyss')]
for i, (lb, el) in enumerate(EL):
    x = 40 + i * 85; on = i == 0
    icon = f'<img src="img/ui/el_{el}.png" style="width:14px;height:14px;image-rendering:pixelated">' if el else ''
    q += chip(x, 182, 83, 26, f'{icon}<span>{lb}</span>', 'var(--g2)' if on else '#1b2350', 'L' + ('' if on else ' ol'),
              'font-size:10px;text-transform:none;gap:5px;color:' + ('var(--ink)' if on else 'var(--n5)'))
PETS += [('Bennu Chick', 4, 'flame', 1, 1, False), ('Sleipnir Foal', 3, 'storm', 1, 1, False)]
PETS.sort(key=lambda r: (-r[1], -r[3]))                       # Sort: Rarest (tier, then level)
GX, GY, GW, GH = 40, 218, 506, 240
grid = ''
for i, (nm, t, el, lv, st, sel) in enumerate(PETS):
    x = 6 + (i % 6) * 84; y = 6 + (i // 6) * 112
    grid += img(f'ui/tile_pet_{PET_ID[nm]}_72.png', x, y)
    grid += img(f'ui/el_{el}.png', x + 54, y + 2, 'width:16px') if os.path.exists(f'img/ui/el_{el}.png') else ''
    grid += chip(x + 4, y + 50, 64, 18, f'<span class="n8" style="color:var(--g3)">LV</span><span class="N" style="font-size:10px">{lv}</span>', 'rgba(13,11,20,.85)', '', 'gap:2px;border-width:0')
    grid += ctxt(x - 6, y + 76, 84, nm, 'L', 'font-size:8px;color:var(--n5);text-transform:none')
    grid += ''.join(img(f'ui/star_on.png', x + 36 - st * 5 + k * 10, y + 90, 'width:9px') for k in range(st))
    if sel: grid += f'<div class="t" style="left:{x - 3}px;top:{y - 3}px;width:78px;height:78px;box-shadow:0 0 0 2px var(--g4),0 0 10px 2px rgba(242,208,101,.6)"></div>'
q += f'<div class="t" style="left:{GX}px;top:{GY}px;width:{GW}px;height:{GH}px;overflow:hidden">{grid}</div>'
q += f'<div class="t" style="left:{GX}px;top:{GY + GH - 24}px;width:{GW}px;height:24px;background:linear-gradient(rgba(26,22,44,0),rgba(26,22,44,.95))"></div>'
q += f'<div class="t" style="left:552px;top:{GY}px;width:6px;height:{GH}px;background:var(--n1)"><div style="height:{int(GH * 2 / 3)}px;background:var(--g2)"></div></div>'
q += btn('btn_violet_200x48', 34, 468, 200, 48, 'Hatch · Amduat Egg x2') + btn('btn_navy_150x48', 244, 468, 150, 48, 'Sell / Salvage') + btn('btn_navy_150x48', 404, 468, 150, 48, 'Egg odds')
q += img(f'ui/{pnl("pet_det_360x420", 360, 420, fill=("3d4a90", "2a3470"))}.png', 584, 112)
q += img('ui/tile_pet_pegasus_96.png', 716, 128)
q += ctr(584, 232, 360, 26, 'Pegasus Foal', 'L ol', 'font-size:18px;color:var(--g4)')
q += ctr(584, 258, 360, 18, 'Tier 3 · Divine · Lv 12 / 60 · 2★', 'L', 'font-size:10px;color:var(--n5);text-transform:none')
for i, (k, v) in enumerate([('Active · every 12 s', 'Heal the lowest-HP ally for 15% of max HP'), ('Passive', '+5% squad HP')]):
    y = 286 + i * 58
    q += img(f'ui/{pnl("pskill_328x52", 328, 52, studs=False, fill=("151a3c", "121633"))}.png', 600, y)
    q += ctr(612, y, 304, 52, f'<span class="L ol" style="font-size:10px;color:var(--g3);text-transform:none">{k}</span><span class="L" style="font-size:10px;color:var(--n6);text-transform:none">{v}</span>', 'col', 'align-items:flex-start;gap:6px')
q += btn('btn_green_150x50', 600, 404, 150, 50, 'Equip') + btn('btn_gold_170x50', 758, 404, 170, 50, 'Level up', '<img class="cur" src="img/it/cur_beast_spirit.png" style="width:14px;height:14px;margin-right:3px">120', dark=True)   # two-line label: taller button
q += btn('btn_violet_150x44', 600, 462, 150, 44, 'Ascend') + btn('btn_navy_170x44', 758, 462, 170, 44, 'Lock')
write('25-pets.html', HEAD.format(t='25 Pets') + q + TAIL.format(tag='25 Bag · Pets tab (UI spec 6.4; GDD 5.8 Amduat Egg pets) · pet sprites are placeholders'))

# ================================================================ 26 Units hub · Inventory tab, with the source popup
v = img('bg_page.png', 0, 0) + header('Bag', STD_CURS) + tabs(16, 72, ['Pets', 'Inventory', 'Codex'], 140, 1)
v += img(f'ui/{pnl("inv_560x420", 560, 420)}.png', 16, 112)
# One scrolling grid, not category columns (owner 2026-12-13: categories overflow once every evolution line has its own crest).
# Top: search + sort dropdown + hide-empty; then type chips; then 5 per row, rarest first, empty items last; scrolls.
v += img(f'ui/{pnl("isearch_244x28", 244, 28, studs=False, fill=("151a3c", "121633"))}.png', 40, 144)
v += ctr(50, 144, 224, 28, 'Search items…', 'L', 'font-size:11px;color:var(--n4);text-transform:none;justify-content:flex-start;gap:6px')
v += img('ui/btn_navy_120x28.png', 292, 144) + ctr(292, 145, 120, 25, 'Sort: Rarity ▾', 'L ol', 'font-size:10px;text-transform:none')
v += toggle(428, 148, False) + ctr(474, 144, 80, 28, 'Hide empty', 'L', 'font-size:10px;color:var(--n5);text-transform:none;justify-content:flex-start')
v += seg(40, 182, ['All', 'Upgrade', 'Evolution', 'Sigils', 'Tickets', 'Event'], 0, 83)
ITEMS = [('rw_prism', 'it/cur_eternal_dust.png', '20', 'Eternal Dust'), ('rw_prism', 'it/cur_fate_thread.png', '3', 'Fate Threads'),
         ('rw_gold', 'it/crest_hoplite.png', '7', 'Hoplite Crest'), ('rw_gold', 'it/crest_heracles.png', '4', 'Heracles Crest'),
         ('rw_gold', 'it/crest_valkyrie.png', '2', 'Valkyrie Crest'), ('rw_gold', 'it/relic_ambrosia.png', '6', 'Ambrosia'),
         ('rw_silver', 'it/cur_ore.png', '4,020', 'Ore'), ('rw_silver', 'it/sigil_greek.png', '124', 'Greek Sigils'),
         ('rw_bronze', 'it/cur_xp_scroll.png', '312', 'XP Scrolls'), ('rw_prism', 'it/cur_divine_core.png', '0', 'Divine Cores'),
         ('rw_gold', 'it/crest_shieldmaiden.png', '0', 'Shieldmaiden Crest'), ('rw_gold', 'it/crest_medjay.png', '0', 'Medjay Crest'),
         ('rw_gold', 'it/crest_priestess.png', '0', 'Priestess Crest'), ('rw_gold', 'it/crest_sphinx.png', '0', 'Sphinx Crest'),
         ('rw_gold', 'it/crest_gilgamesh.png', '0', 'Gilgamesh Crest'), ('rw_silver', 'it/cur_raid_ticket.png', '0 / 10', 'Raid Tickets'),
         ('rw_silver', 'it/sigil_norse.png', '0', 'Norse Sigils'), ('rw_silver', 'it/sigil_egyptian.png', '0', 'Egyptian Sigils'),
         ('rw_silver', 'it/sigil_meso.png', '0', 'Mesopotamian Sigils'), ('rw_bronze', 'it/cur_beast_spirit.png', '0', 'Beast Spirit')]
GX, GY, GW, GH = 40, 218, 506, 298                          # grid viewport inside the panel
grid = ''
for i, (frm, ic, n, nm) in enumerate(ITEMS):
    x = 22 + (i % 5) * 101; y = 8 + (i // 5) * 96
    grid += rtile(x, y, frm, ic, n, nm, n.startswith('0'))
    if nm == 'Hoplite Crest': grid += f'<div class="t" style="left:{x - 3}px;top:{y - 3}px;width:62px;height:62px;box-shadow:0 0 0 2px var(--g4),0 0 10px 2px rgba(242,208,101,.6)"></div>'
v += f'<div class="t" style="left:{GX}px;top:{GY}px;width:{GW}px;height:{GH}px;overflow:hidden">{grid}</div>'
v += f'<div class="t" style="left:{GX}px;top:{GY + GH - 26}px;width:{GW}px;height:26px;background:linear-gradient(rgba(26,22,44,0),rgba(26,22,44,.95))"></div>'
v += f'<div class="t" style="left:552px;top:{GY}px;width:6px;height:{GH}px;background:var(--n1)"><div style="height:{int(GH * 3.2 / 4)}px;background:var(--g2)"></div></div>'
v += img(f'ui/{pnl("src_360x420", 360, 420, fill=("3d4a90", "2a3470"))}.png', 584, 112)
v += img('it/crest_hoplite.png', 600, 128, 'width:32px;height:32px') + txt(642, 128, 'Hoplite Crest', 'L ol', 'font-size:16px;color:var(--g4);text-transform:none') + txt(642, 150, 'You have 7', 'L', 'font-size:10px;color:var(--n5);text-transform:none')
v += ctr(600, 172, 328, 40, 'Evolves the Spartan Hoplite. Every evolution line has its own crest and its own Legend Stage.', 'L', 'font-size:10px;color:var(--n6);text-transform:none;white-space:normal;line-height:14px;justify-content:flex-start')
v += txt(600, 222, 'Where to get', 'L ol', 'font-size:11px;color:var(--g3)')
srcs = [('Legend Stages · Thermopylae', 'first clear 2–5 each', True), ('Legend Stages · Nemea', 'unlocks after Othrys', False), ('Limited events', 'milestones and shop', False)]
for i, (k, sub, ok) in enumerate(srcs):
    yy = 242 + i * 62
    v += img(f'ui/{pnl("srow_328x56", 328, 56, studs=False, fill=("151a3c", "121633"))}.png', 600, yy)
    v += ctr(612, yy, 210, 56, f'<span class="L ol" style="font-size:10px;text-transform:none{"" if ok else ";color:var(--n4)"}">{k}</span><span class="L" style="font-size:9px;color:var(--n5);text-transform:none">{sub}</span>', 'col', 'align-items:flex-start;gap:5px')
    v += btn('btn_navy_84x36', 834, yy + 10, 84, 36, 'Go') if ok else img('ic/lock.png', 868, yy + 20, 'opacity:.8')
v += ctr(600, 440, 328, 30, 'Crests are never sold', 'L', 'font-size:9px;color:var(--n4);text-transform:none')
v += btn('btn_gold_200x44', 664, 474, 200, 44, 'Go to Legend Stages', None, dark=True)
write('26-inventory.html', HEAD.format(t='26 Inventory') + v + TAIL.format(tag='26 Bag · Inventory tab with the source popup (UI spec 5.11, 6.4) · counts for a player in Othrys · placeholder art'))
print('batch 2c built')
