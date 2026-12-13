from items import rtile_a
# Mockup batch 2, part 2: Mail (side panel), Pilgrimage Pass, Event, Social, Chat (side panel). UI spec 6.7, 6.9, 6.10, 6.12, 6.13.
# Writes 15-mail, 16-pass, 17-event, 18-social, 19-chat. Every label sits in a centring box (UI spec 2.3).
# Numbers: pass (economy 11.3: 50 tiers x 300 pass XP, free track Offerings 5,000-50,000, paid $4.99);
# Friendship Points and shop (economy 9); event rules (GDD 9.5, example event "Trials of Olympus" with Perseus).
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
for tier, nm in [(4, 'rw_gold'), (5, 'rw_prism'), (3, 'rw_silver'), (2, 'rw_bronze')]:
    if not os.path.exists(f'img/ui/{nm}_56.png'): tile(nm + '_56', 56, tier)
def rtile(x, y, frm, icon, n, label=None, dim=False):
    return rtile_a(x, y, frm, icon, n, label, dim=dim)
def chip(x, y, w, h, html, bg, cls='L ol', style='font-size:10px'):
    return f'<div class="ctr {cls}" style="left:{x}px;top:{y}px;width:{w}px;height:{h}px;background:{bg};border:2px solid var(--ink);{style}">{numfix(html)}</div>'
def dot(x, y, col='var(--f2)', d=12):
    return f'<div class="t" style="left:{x}px;top:{y}px;width:{d}px;height:{d}px;background:{col};border:2px solid var(--ink);border-radius:50%"></div>'
AV = {}
def avatar(key, d, rim, portrait=None):
    name = f'av_{key}_{d}'
    if not os.path.exists(f'img/ui/{name}.png'): medallion(name, d, rim, 0, portrait)
    return name

home = open('01-home.html', encoding='utf-8').read()
BODY = home.split('<div class="s3">', 1)[1].rsplit('<div class="mock-tag"', 1)[0]
def side(html, left, tag, name, title):
    dim_x = 420 if left else 0
    write(f'{name}.html', HEAD.format(t=title) + BODY
          + f'<div class="t" style="left:{dim_x}px;top:0;width:540px;height:540px;background:rgba(13,11,20,.35);z-index:40"></div>'
          + f'<div class="t" style="left:0;top:0;width:960px;height:540px;z-index:41">{html}</div>' + TAIL.format(tag=tag))

# ================================================================ 15 Mail (side panel, right)
m = img(f'ui/{pnl("side_420x540", 420, 540)}.png', 540, 0)
m += txt(560, 20, 'Mail', 'L ol', 'font-size:20px;color:var(--g3)') + chip(836, 22, 96, 24, '3 unread', 'var(--f1)')
# opened message
m += img(f'ui/{pnl("mopen_380x176", 380, 176, fill=("3d4a90", "2a3470"))}.png', 560, 52)
m += img('ic/scroll32.png', 572, 64) + txt(612, 62, 'Welcome, Summoner', 'L ol', 'font-size:13px;color:var(--g4);text-transform:none')
m += txt(612, 80, 'From Pythia · expires in 29d', 'L', 'font-size:9px;color:var(--n5);text-transform:none')
m += txt(572, 104, 'The gods are scattered and Tiamat stirs. Take these gifts for the road ahead.', 'L', 'font-size:10px;color:var(--n6);text-transform:none;width:356px;line-height:14px')
for i, r in enumerate([('rw_gold', 'cur_off', '10,000', 'Offerings'), ('rw_bronze', 'cur_gold', '100K', 'Gold'), ('rw_prism', 'thread', '3', 'Fate Threads')]):
    m += rtile(572 + i * 64, 138, *r)
m += btn('btn_gold_120x44', 808, 150, 120, 44, 'Claim', None, dark=True)
rows = [('chest', 'Maintenance gift', 'System · expires in 6d', '5,000', 'cur_off', True),
        ('social', 'Invite reward', '1 friend cleared Othrys · expires in 13d', '30,000', 'cur_off', True),
        ('crown', 'Season 1 begins', 'Pilgrimage Pass is live · read', None, None, False)]
for i, (ic, t, sub, n, cur_ic, unread) in enumerate(rows):
    y = 236 + i * 66
    m += img(f'ui/{pnl("mrow_380x60", 380, 60, studs=False) if unread else pnl("mrow_380x60_read", 380, 60, studs=False, fill=("151a3c", "121633"))}.png', 560, y)
    m += ctr(570, y + 10, 40, 40, f'<img src="img/ic/{ic}.png" style="width:24px;height:24px;image-rendering:pixelated{";opacity:.5" if not unread else ""}">', '', 'background:var(--ink);border:2px solid var(--g1)')
    m += ctr(620, y, 210, 60, f'<span class="L ol" style="font-size:12px;text-transform:none{"" if unread else ";color:var(--n4)"}">{t}</span><span class="L" style="font-size:9px;color:var(--n5);text-transform:none">{numfix(sub)}</span>', 'col', 'align-items:flex-start;gap:8px')
    if n: m += chip(838, y + 18, 90, 24, f'<img class="cur" src="img/ic/{cur_ic}.png" style="width:12px;height:12px">{numfix(n)}', 'var(--n1)', 'L ol', 'font-size:11px;gap:4px;padding-left:2px')
    else: m += img('ic/check.png', 876, y + 22, 'opacity:.6')
    if unread: m += dot(930, y - 4)
m += btn('btn_navy_176x48', 570, 458, 176, 48, 'Delete read') + btn('btn_gold_176x48', 754, 458, 180, 48, 'Claim all', None, dark=True)
side(m, False, '15 Mail side panel (UI spec 6.9) · rewards claimed from mail never include paid items · placeholder art', '15-mail', '15 Mail')

# ================================================================ 16 Pilgrimage Pass (full)
p = img('bg_page.png', 0, 0) + header('Pilgrimage Pass', STD_CURS)
p += img(f'ui/{pnl("pass_top_928x60", 928, 60)}.png', 16, 72)
p += txt(30, 82, 'Season 1', 'L ol', 'font-size:16px;color:var(--g3)') + txt(30, 104, '6-week season · 38d 6h left', 'L', 'font-size:10px;color:var(--n5);text-transform:none')
p += ctr(250, 78, 70, 48, '<span class="L" style="font-size:9px;color:var(--n5)">Tier</span><span class="N ol" style="font-size:20px;color:var(--g4)">12</span>', 'col', 'gap:4px;padding-top:2px;background:var(--ink);border:2px solid var(--g2)')
p += '<div class="t" style="left:334px;top:94px;width:420px;height:14px;background:var(--ink);border:1px solid var(--g1)"><div style="width:60%;height:100%;background:var(--ab2)"></div></div>'
p += ctr(334, 110, 420, 18, '<span class="N" style="font-size:11px">180 / 300</span><span class="L" style="font-size:9px;color:var(--n5);text-transform:none">pass XP to tier 13 · quests and 1 per 10 waves</span>', '', 'gap:8px;justify-content:flex-start')
p += btn('btn_violet_160x40', 768, 82, 160, 40, 'Quests', None)
# track labels
p += ctr(16, 150, 88, 120, '<span class="L ol" style="font-size:13px;color:var(--white)">Free</span>', '', 'background:#1b2350;border:2px solid var(--ink);box-shadow:inset 0 0 0 1px var(--g1)')
p += ctr(16, 278, 88, 120, '<span class="L ol" style="font-size:13px;color:var(--g4)">Paid</span><img src="img/ic/lock.png" style="width:14px;height:14px;image-rendering:pixelated">', 'col', 'gap:6px;background:#3a1650;border:2px solid var(--ink);box-shadow:inset 0 0 0 1px var(--g2)')
free = [('rw_bronze', 'cur_off', '5,000'), ('rw_bronze', 'scroll', '30'), ('rw_silver', 'cur_off', '10,000'), ('rw_prism', 'thread', '2'),
        ('rw_silver', 'gem', '200'), ('rw_gold', 'cur_off', '20,000'), ('rw_silver', 'orb', '10')]
paid = [('rw_prism', 'cur_ich', '60'), ('rw_gold', 'star', 'Frame'), ('rw_prism', 'cur_ich', '60'), ('rw_gold', 'flame', 'Effect'),
        ('rw_prism', 'cur_ich', '60'), ('rw_gold', 'crown', 'Skin'), ('rw_prism', 'cur_ich', '60')]
for i in range(7):
    t = 10 + i; x = 112 + i * 92; st = 'done' if t < 12 else 'now' if t == 12 else 'later'
    p += chip(x + 18, 150, 50, 22, f'<span class="N" style="font-size:11px">{t}</span>', 'var(--g2)' if st == 'now' else 'var(--n1)', '', '')
    for row, (frm, ic, n) in ((0, free[i]), (1, paid[i])):
        y = 186 + row * 128
        if st == 'now' and row == 0: p += f'<div class="t" style="left:{x + 15}px;top:{y - 3}px;width:62px;height:62px;box-shadow:0 0 0 2px var(--g4),0 0 10px 3px rgba(242,208,101,.7)"></div>'
        p += rtile(x + 18, y, frm, ic, n, dim=(st == 'later' or row == 1))
        if st == 'done' and row == 0: p += img('ic/check.png', x + 54, y - 6)
        if row == 1: p += img('ic/lock.png', x + 38, y + 20)
    if st == 'now': p += btn('btn_gold_84x30', x + 4, 248, 84, 30, 'Claim', None, dark=True)
p += f'<div class="t" style="left:762px;top:150px;width:2px;height:248px;background:var(--g1)"></div>'
# tier 50 pinned
p += chip(800, 150, 120, 22, '<span class="L" style="font-size:10px;color:var(--ink)">Tier 50</span>', 'var(--g3)', '', '')
# Season 1 unit: the Völva, as head-and-shoulders tiles (normal and shiny) instead of silhouettes (owner 2026-12-13)
tile('tile_volva_72', 72, 3, portrait='img/p/volva.png')
tile('tile_volva_shiny_72', 72, 3, portrait='img/p/volva_shiny.png')
for row, (lbl, tl) in enumerate([('Völva', 'tile_volva_72'), ('Shiny Völva', 'tile_volva_shiny_72')]):
    y = 180 + row * 128
    p += img(f'ui/{tl}.png', 824, y) + ctxt(780, y + 76, 160, lbl, 'L ol', 'font-size:10px;text-transform:none;color:' + ('var(--g4)' if row else 'var(--white)'))
    if row: p += img('ui/shiny_mark_27.png', 813, y - 11)
p += img(f'ui/{pnl("pass_btm_928x110", 928, 110, fill=("52206e", "2a1240"))}.png', 16, 414)
p += txt(32, 426, 'Paid track · Season 1', 'L ol', 'font-size:14px;color:var(--g4)')
perks = ['3x battle speed all season', 'Shiny season unit (tier 50)', 'Season skin', 'Frame and effects', '600 Ichor across tiers']
for i, t in enumerate(perks):
    x = 32 + (i % 3) * 196; y = 452 + (i // 3) * 26
    p += img('ic/star.png', x, y) + txt(x + 22, y + 2, t, 'L', 'font-size:10px;text-transform:none;color:var(--n6)')
p += btn('btn_gold_220x60', 708, 440, 220, 60, 'Unlock', '$4.99', dark=True)
write('16-pass.html', HEAD.format(t='16 Pilgrimage Pass') + p + TAIL.format(tag='16 Pilgrimage Pass, Season 1 (UI spec 6.10; economy 11.3) · season unit TBD · placeholder art'))

# ================================================================ 17 Event (full, Milestones tab)
e = img('bg_page.png', 0, 0) + header('Event', STD_CURS)
e += f'<div class="t" style="left:16px;top:72px;width:928px;height:92px;overflow:hidden;box-shadow:inset 0 0 0 2px var(--ink),inset 0 0 0 4px var(--g2)"><img src="img/bg_othrys_960.png" style="position:absolute;left:-16px;top:-150px;image-rendering:pixelated"><div style="position:absolute;inset:0;background:linear-gradient(90deg,rgba(13,11,20,.75),rgba(13,11,20,.2))"></div></div>'
e += txt(36, 86, 'Trials of Olympus', 'L ol', 'font-size:24px;color:var(--g4)')
e += txt(36, 118, 'Limited event · 3 weeks · returns as an Echo within 6–12 months', 'L ol', 'font-size:10px;color:var(--n6);text-transform:none')
e += chip(790, 100, 136, 36, '<img src="img/ic/lock.png" style="display:none"><span class="L ol" style="font-size:10px;color:var(--n5)">Ends in</span><span class="N ol" style="font-size:14px;color:var(--f3)">12d 04h</span>', 'rgba(13,11,20,.85)', '', 'gap:6px')
e += tabs(16, 176, ['Story', 'Milestones', 'Shop'], 122, 1)
e += ctr(770, 176, 174, 30, '<img class="cur" src="img/ic/divine.png"><span class="N ol" style="font-size:14px">2,450</span><span class="L" style="font-size:9px;color:var(--n5)">points</span>', '', 'gap:6px')
# limited unit card
e += img(f'ui/{pnl("ev_card_270x316", 270, 316, fill=("3d4a90", "2a3470"))}.png', 16, 214)
tile('tile_perseus_96', 96, 3, portrait='img/p/perseus.png')                # event unit: real head-and-shoulders portrait
e += img('ui/tile_perseus_96.png', 103, 230)
e += chip(78, 334, 146, 24, 'Earnable free', 'var(--leaf2)', 'L ol', 'font-size:11px')
e += ctxt(16, 368, 270, 'Perseus', 'L ol', 'font-size:18px;color:var(--g4)') + ctxt(16, 392, 270, 'Demigod · Striker · limited', 'L', 'font-size:10px;color:var(--n5);text-transform:none')
e += f'<div class="t" style="left:36px;top:414px;width:230px;height:2px;background:var(--g1)"></div>'
e += ctxt(16, 424, 270, 'Evolves into <b>Perseus, Gorgon-Slayer</b> (God)<br>with Event Relics from this event', 'L', 'font-size:10px;color:var(--n6);text-transform:none;line-height:15px')
e += btn('btn_navy_200x44', 51, 470, 200, 44, 'View details')
# milestone track
e += img(f'ui/{pnl("ev_track_650x316", 650, 316)}.png', 294, 214)
e += txt(310, 228, 'Milestones', 'L ol', 'font-size:14px;color:var(--g3)') + txt(700, 230, 'points from event stages and event quests', 'L', 'font-size:9px;color:var(--n5);text-transform:none')
ms = [(500, 'rw_silver', 'orb', '3', 'Event Relics'), (1000, 'rw_gold', 'cur_off', '20,000', 'Offerings'), (2000, 'rw_prism', 'thread', '3', 'Fate Threads'),
      (3500, 'rw_silver', 'orb', '6', 'Event Relics'), (5000, 'rw_gold', 'perseus32', '1', 'Perseus'), (7500, 'rw_silver', 'orb', '10', 'Event Relics'), (10000, 'rw_gold', 'perseus32', '1', 'Perseus copy')]
e += '<div class="t" style="left:330px;top:356px;width:580px;height:10px;background:var(--ink);border:1px solid var(--g1)"><div style="width:30%;height:100%;background:var(--g3)"></div></div>'
for i, (pt, frm, ic, n, nm) in enumerate(ms):
    x = 316 + i * 88; got = pt <= 2000
    e += rtile(x + 8, 262, frm, ic, n, None, dim=not got)
    if got: e += img('ic/check.png', x + 46, 256)
    e += dot(x + 30, 353, 'var(--g3)' if got else 'var(--n2)', 12)
    e += ctxt(x - 4, 376, 80, f'{pt:,}', 'N ol', 'font-size:11px;color:' + ('var(--g3)' if got else 'var(--n5)'))
    e += ctxt(x - 4, 394, 80, nm, 'L', 'font-size:9px;text-transform:none;color:' + ('var(--g4)' if 'Perseus' in nm else 'var(--n5)'))
e += f'<div class="t" style="left:314px;top:422px;width:610px;height:2px;background:var(--g1)"></div>'
e += txt(314, 438, 'Next: 3,500 points · 1,050 to go', 'L ol', 'font-size:12px;color:var(--n6);text-transform:none')
e += txt(314, 458, 'Perseus at 5,000 points · an engaged player reaches it in about 8 days', 'L', 'font-size:10px;color:var(--n5);text-transform:none')
e += btn('btn_gold_200x48', 728, 468, 200, 48, 'Play event', None, dark=True)
write('17-event.html', HEAD.format(t='17 Event') + e + TAIL.format(tag='17 Event · Milestones tab, example "Trials of Olympus" (UI spec 6.7; GDD 9.5) · point values are placeholders'))

# ================================================================ 18 Social (full, Friends tab)
s = img('bg_page.png', 0, 0) + header('Social', STD_CURS)
s += tabs(16, 72, ['Friends', 'Requests', 'Recommended', 'Support unit', 'Friendship shop'], 152, 0)
s += dot(304, 68)
s += img(f'ui/{pnl("soc_left_270x416", 270, 416)}.png', 16, 112)
s += txt(32, 126, 'Your friend code', 'L ol', 'font-size:12px;color:var(--g3)')
s += ctr(32, 148, 238, 40, '<span class="N ol" style="font-size:16px;color:var(--white)">PL-7K2Q-9MXA</span>', '', 'background:var(--ink);border:2px solid var(--g1)')
s += btn('btn_navy_116x40', 32, 196, 116, 40, 'Copy') + btn('btn_violet_116x40', 154, 196, 116, 40, 'Invite')
s += txt(32, 250, 'Invite: both get 30,000 Offerings when your friend clears Othrys', 'L', 'font-size:9px;color:var(--n5);text-transform:none;width:238px;line-height:13px')
s += f'<div class="t" style="left:32px;top:286px;width:238px;height:2px;background:var(--g1)"></div>'
for i, (k, v) in enumerate([('Friends', '12 / 50'), ('Friendship Points', '180'), ('Helpers lent today', '7'), ('Your Support', 'Zeus Lv 32')]):
    y = 300 + i * 34
    s += img(f'ui/{pnl("stat_238x28", 238, 28, studs=False)}.png', 32, y) + txt(42, y + 9, k, 'L ol', 'font-size:10px;text-transform:none') + txt(150, y + 8, numfix(v), 'L ol', 'font-size:11px;width:110px;text-align:right;text-transform:none;color:var(--g3)')
s += btn('btn_gold_238x44', 32, 462, 238, 44, 'Friendship shop', None, dark=True)
s += img(f'ui/{pnl("soc_list_650x416", 650, 416)}.png', 294, 112)
s += txt(310, 126, 'Friends · 12', 'L ol', 'font-size:12px;color:var(--g3)') + txt(760, 128, 'sorted by last online', 'L', 'font-size:9px;color:var(--n5);text-transform:none')
fr = [('Nyx_Wanderer', 48, '61.4K', True, 'zeus', 'Zeus 44'), ('Thalassa', 41, '52.0K', True, 'hop', 'Hoplite 45'), ('IronHoplite', 39, '47.7K', False, 'sil1', 'Valkyrie 38'),
      ('Sekhmet88', 36, '40.9K', False, 'sil2', 'Sphinx 35'), ('Lugalbanda', 30, '33.1K', False, 'sil3', 'Enkidu 30')]
rim = {'zeus': (GOLD, 'img/p/zeus.png'), 'hop': (STONE, 'img/p/hoplite.png'), 'sil1': (SILVER, 'img/p/valkyrie.png'), 'sil2': (SILVER, 'img/p/sphinx.png'), 'sil3': (BRONZE, 'img/p/enkidu.png')}
for i, (nm, lv, pw, on, av, sup) in enumerate(fr):
    y = 150 + i * 74
    s += img(f'ui/{pnl("frow_618x66", 618, 66, studs=False)}.png', 310, y)
    s += img(f'ui/{avatar(av, 50, *rim[av])}.png', 320, y + 8)
    if on: s += dot(358, y + 44, 'var(--leaf2)')
    s += ctr(382, y, 160, 66, f'<span class="L ol" style="font-size:13px;text-transform:none">{nm}</span><span class="L" style="font-size:9px;text-transform:none;color:{"var(--leaf3)" if on else "var(--n5)"}">{numfix(f"Lv {lv} · " + ("online" if on else "last online 3h ago"))}</span>', 'col', 'align-items:flex-start;gap:8px')
    s += ctr(548, y + 16, 104, 34, f'<img class="cur" src="img/ic/swords.png"><span class="N ol" style="font-size:13px">{pw}</span>', '', 'gap:6px')
    s += ctr(660, y + 13, 130, 40, f'<span class="L" style="font-size:8px;color:var(--n5)">Support</span><span class="L ol" style="font-size:11px;text-transform:none">{sup}</span>', 'col', 'gap:3px;background:var(--ink);border:2px solid var(--g1)')
    s += btn('btn_navy_56x40', 800, y + 13, 56, 40, '<img src="img/ic/chat.png" style="width:20px;height:20px;image-rendering:pixelated">')
    s += btn('btn_red_56x40', 862, y + 13, 56, 40, '<span style="font-size:16px">✕</span>')
write('18-social.html', HEAD.format(t='18 Social') + s + TAIL.format(tag='18 Social · Friends tab (UI spec 6.12; GDD 9.6; economy 9) · player names are examples · placeholder art'))

# ================================================================ 19 Chat (side panel, left)
c = img(f'ui/{pnl("side_420x540", 420, 540)}.png', 0, 0)
c += txt(20, 20, 'Chat', 'L ol', 'font-size:20px;color:var(--g3)') + chip(316, 22, 88, 24, 'English', 'var(--n1)', 'L ol', 'font-size:10px')
c += tabs(20, 50, ['World', 'DMs'], 188, 0, 4) + dot(390, 46)
msgs = [('Thalassa', 41, 'hop', 'anyone got Medusa down with no God?', '2m'), ('IronHoplite', 39, 'sil1', 'yes, tank in front, Medusa petrifies the front row only', '2m'),
        ('Nyx_Wanderer', 48, 'zeus', 'Greek x4 Glory + chain Zeus first, easy', '1m'), ('Sekhmet88', 36, 'sil2', 'thx! trying now', 'now')]
for i, (nm, lv, av, t, tm) in enumerate(msgs):
    y = 92 + i * 78
    sel = i == 1
    c += img(f'ui/{pnl("crow_380x70_on" if sel else "crow_380x70", 380, 70, studs=False, **({"fill": ("3d4a90", "2a3470")} if sel else {"fill": ("151a3c", "121633")}))}.png', 20, y)
    c += img(f'ui/{avatar(av, 40, *rim[av])}.png', 30, y + 15)
    head = (f'<div style="display:flex;align-items:center;gap:8px;width:308px"><span class="L ol" style="font-size:11px;text-transform:none;color:var(--g3)">{nm}</span>'
            f'<span class="ctr" style="position:relative;left:0;top:0;width:46px;height:18px;gap:2px;background:var(--n1);border:2px solid var(--ink)"><span class="L" style="font-size:9px">Lv</span><span class="N" style="font-size:9px">{lv}</span></span>'
            f'<span class="L" style="font-size:9px;color:var(--n5);text-transform:none;margin-left:auto">{tm}</span></div>')
    c += ctr(80, y - (2 if len(t) > 34 else 0), 308, 70, head + f'<span class="L" style="font-size:10px;color:var(--n6);text-transform:none;width:308px;line-height:14px;white-space:normal">{numfix(t)}</span>', 'col', 'align-items:flex-start;gap:8px')
# long-press menu on the selected message
c += img(f'ui/{pnl("menu_150x132", 150, 132)}.png', 250, 180)
for i, (lbl, k) in enumerate([('Report', 'red'), ('Block', 'navy'), ('Mute', 'navy')]):
    c += btn(f'btn_{k}_126x36', 262, 192 + i * 40, 126, 36, lbl)
c += img(f'ui/{pnl("input_280x44", 280, 44, studs=False, fill=("0d0b14", "0d0b14"))}.png', 20, 474) + txt(34, 488, 'Say something…', 'L', 'font-size:11px;color:var(--n4);text-transform:none')
c += btn('btn_gold_92x44', 308, 474, 92, 44, 'Send', None, dark=True)
c += txt(20, 452, '1 message per 5 s · filtered · posting from Othrys Act 5', 'L', 'font-size:9px;color:var(--n5);text-transform:none')
side(c, True, '19 Chat side panel, World tab, long-press menu open (UI spec 6.13; GDD 9.6) · player names are examples', '19-chat', '19 Chat')
print('batch 2b built')
