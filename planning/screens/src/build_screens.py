# Builds mockups 02-08 in the approved Home style (960 x 540 UI grid over the 640 x 360 world).
# Run make_ui.py and make_ui2.py first, then this, then render.sh.
from make_ui import frame
from make_ui2 import button

HEAD = ('<!DOCTYPE html><html><head><meta charset="utf-8"><title>{t}</title><link rel="stylesheet" href="kit3.css">'
        '<style>.ui{{position:absolute;image-rendering:pixelated}}.t{{position:absolute}}.c{{text-align:center}}'
        '.dash{{position:absolute;border:2px dashed var(--n4);display:flex;align-items:center;justify-content:center}}</style>'
        '</head><body><div class="s3">')
TAIL = '<div class="mock-tag" style="font-size:8px">{tag}</div></div></body></html>'

def floor_fonts(html, floor=14):
    """Phone-readable floor (UI spec 2.3): no text below 14 UI units; 13 becomes 15."""
    return re.sub(r'font-size:\s*(\d+)px', lambda m: f"font-size:{max(int(m.group(1)), floor) if int(m.group(1)) < 13 else (15 if int(m.group(1)) == 13 else int(m.group(1)))}px", html)
import re as _re
def abbr(n):
    """Owner rule (2026-12-13): any number of 1,000 or more shows abbreviated with exactly one decimal: 1.0K, 10.2K, 100.6K, 10.0M."""
    for d, u in ((1e9, 'B'), (1e6, 'M'), (1e3, 'K')):
        if n >= d * 0.99995 or (u != 'B' and n >= d):
            v = round(n / d, 1)
            if v >= 1000 and u != 'B':                       # 999,960 -> 1.0M, not 1000.0K
                continue
            return f'{v:.1f}{u}'
    return str(int(n))
_UNIT = {'K': 1e3, 'M': 1e6, 'B': 1e9}
def _abbr_text(html):
    def fix_node(m):
        t = _re.sub(r'(?<![\w.,])\d{1,3}(?:,\d{3})+(?![\w])', lambda k: abbr(int(k.group(0).replace(',', ''))), m.group(0))
        # already-abbreviated values (300K, 1.21M) are re-written to the one-decimal form
        def norm(k):
            if _re.search(r'\d[HhDd]\s*$', k.string[:k.start()]): return k.group(0)   # a duration like 2H 10M, not 10 million
            return abbr(float(k.group(1)) * _UNIT[k.group(2)])
        return _re.sub(r'(?<![\w.])(\d+(?:\.\d+)?)([KMB])(?![\w])', norm, t)
    parts = _re.split(r'(<style.*?</style>)', html, flags=_re.S)
    return ''.join(p if p.startswith('<style') else _re.sub(r'>[^<]+<', fix_node, p) for p in parts)
def write(name, html):
    open(name, 'w', encoding='utf-8').write(_abbr_text(html))

def img(src, x, y, extra=''):
    return f'<img class="ui" src="img/{src}" style="left:{x}px;top:{y}px;{extra}">'
import re
def numfix(html):
    # every number in a Pixelify label is set in Silkscreen (Pixelify digits misread)
    # text already inside a <span class="N"> (codes, IDs, versions) is left whole
    out, inN = [], False
    for p in re.split(r'(<[^>]+>)', html):
        if p.startswith('<'):
            if p.startswith('<span class="N'): inN = True
            elif p == '</span>': inN = False
            out.append(p)
        else:
            out.append(p if inN else re.sub(r'(\d[\d,.%]*)', r'<span class="N" style="font-size:inherit;color:inherit;line-height:0">\1</span>', p))
    return ''.join(out)
def txt(x, y, html, cls='L ol', style=''):
    if cls.startswith('L'): html = numfix(html)
    return f'<div class="t {cls}" style="left:{x}px;top:{y}px;{style}">{html}</div>'
def ctxt(x, y, w, html, cls='L ol', style=''):
    return txt(x, y, html, cls, f'width:{w}px;text-align:center;{style}')
def btn(src, x, y, w, h, label, sub=None, dark=False):
    col = 'var(--ink)' if dark else 'var(--white)'
    sh = '' if dark else 'ol'
    m = re.search(r'_(\d+)x(\d+)', src)
    if m: w, h = int(m.group(1)), int(m.group(2))
    out = img(f'ui/{src}.png', x, y)
    # label centred on the button face (the bottom 3 px are the lip), equal gaps on all sides
    face = h - 3 if src.startswith('btn_') else h
    if sub:
        inner = (f'<div class="L {sh}" style="font-size:15px;color:{col};font-weight:700">{numfix(label)}</div>'
                 f'<div class="N {sh}" style="font-size:14px;color:{col};position:relative;top:-1px">{sub}</div>')
        out += ctr(x, y, w, face, inner, 'col', 'gap:3px')
    else:
        out += ctr(x, y, w, face, numfix(label), f'L {sh}', f'font-size:15px;color:{col};font-weight:700')
    return out
def ctr(x, y, w, h, html, cls='', style=''):
    """Centre html (text, icons, bars) in the x, y, w, h box: equal gaps left/right and top/bottom."""
    html = numfix(html)                      # every digit in Silkscreen, also inside nested spans
    if 'white-space:normal' in style: html = f'<span>{html}</span>'   # wrapped text stays one flex item
    return f'<div class="ctr {cls}" style="left:{x}px;top:{y}px;width:{w}px;height:{h}px;{style}">{html}</div>'
def cur(icon, val, gap=8):
    return f'<img class="cur" src="img/ic/{icon}.png" style="margin-left:{gap}px"><span class="N ol">{val}</span>'
CUR_FIRST = 'style="margin-left:8px"'   # header() strips the first icon's margin so the row centres exactly
def header(title, curs):
    h = img('ui/hdr_960x64.png', 0, 0) + img('ui/coin_back.png', 12, 10)
    h += txt(66, 20, title, 'L ol', 'font-size:22px;color:var(--g3)')
    h += img('ui/tablet_282x32.png', 668, 16)
    h += ctr(668, 16, 282, 32, curs.replace(CUR_FIRST, 'style="margin-left:0"', 1), '', 'gap:6px')
    return h
def stars(x, y, n, total=5):
    return ''.join(img(f'ui/star_{"on" if i < n else "off"}.png', x + i * 11, y, 'width:9px') for i in range(total))
def world_strip(x, y, w, h, op=.55):
    return (f'<div class="t" style="left:{x}px;top:{y}px;width:{w}px;height:{h}px;overflow:hidden">'
            f'<img src="img/bg_othrys_960.png" style="position:absolute;left:{-x}px;top:{-y - 60}px;image-rendering:pixelated">'
            f'<div style="position:absolute;inset:0;background:rgba(13,11,20,{op})"></div></div>')

# ---------------------------------------------------------------- extra frames
for n, w, h, kw in [('pnl_540x300', 540, 300, {}), ('pnl_380x300', 380, 300, {}), ('pnl_662x420', 662, 420, {}),
                    ('pnl_270x420', 270, 420, {}), ('pnl_560x456', 560, 456, {}), ('row_246x60', 246, 60, {}), ('row_246x60_on', 246, 60, {'fill': ('3d4a90', '2a3470')}),
                    ('plq_120x24', 120, 24, {}), ('plq_88x22', 88, 22, {}), ('plq_ribbon_260x34', 260, 34, {'fill': ('e0502a', 'a3261e')}),
                    ('card_200x230', 200, 230, {}), ('card_200x230_on', 200, 230, {'fill': ('52206e', '2a1240')}),
                    ('pnl_900x112', 900, 112, {}), ('row_360x30', 360, 30, {'studs': False}), ('row_230x60', 230, 60, {}), ('row_230x60_on', 230, 60, {'fill': ('3d4a90', '2a3470')})]:
    frame(n, w, h, key=n.startswith('pnl') or n.startswith('card'), **kw)
button('btn_gold_160x50', 160, 50, 'gold'); button('btn_navy_160x50', 160, 50, 'navy'); button('btn_violet_130x50', 130, 50, 'violet')
button('btn_navy_44x44', 44, 44, 'navy'); button('btn_violet_96x50', 96, 50, 'violet'); button('btn_violet_92x50', 92, 50, 'violet'); button('btn_gold_140x44', 140, 44, 'gold'); button('btn_navy_140x44', 140, 44, 'navy')
button('btn_stone_200x44', 200, 44, 'stone')

STD_CURS = cur('cur_off', '12.4K', 0) + cur('cur_gold', '86.1K') + cur('cur_ich', '120')

# ---------------------------------------------------------------- 02 tutorial hint
home = open('01-home.html', encoding='utf-8').read()
body = home.split('<div class="s3">', 1)[1].rsplit('<div class="mock-tag"', 1)[0]
body = body.replace('2,481', '').replace('>2.5K<', '><').replace('>612<', '><')
hint = (
  # 50% dim everywhere except a hole round Zeus's medallion
  '<div class="t" style="left:0;top:0;width:960px;height:540px;z-index:50;background:radial-gradient(circle at 195px 466px, rgba(13,11,20,0) 0 52px, rgba(13,11,20,.62) 53px)"></div>'
  + '<div class="t" style="left:143px;top:414px;width:104px;height:104px;z-index:51;border-radius:50%;box-shadow:0 0 0 3px var(--g4),0 0 18px 6px rgba(255,242,179,.6)"></div>'
  + img('ic/finger.png', 226, 452, 'width:48px;height:48px;z-index:52;transform:rotate(-20deg)')
  + img('ui/med_helper.png', 236, 292, 'z-index:52;width:72px')
  + img('ui/plq_88x22.png', 228, 364, 'z-index:52') + ctr(228, 364, 88, 22, 'Pythia', 'L ol', 'font-size:11px;z-index:53;color:var(--g3)')
  + img('ui/bubble_330x70.png', 314, 300, 'z-index:52')
  + ctr(314, 300, 330, 70, "Zeus's power is ready!<br>Tap him to call down the storm.", 'L', 'font-size:14px;color:var(--ink);line-height:20px;text-transform:none;text-align:center;z-index:53')
  + txt(570, 350, 'T2a', 'n8', 'z-index:53;color:var(--g0)')
  + '<div class="t" style="left:644px;top:56px;z-index:53;background:var(--ink);border:2px solid var(--g2);padding:2px 6px"><span class="N" style="color:var(--g3);font-size:14px">0.3x</span></div>'
)
write('02-tutorial-hint.html', HEAD.format(t='02 Tutorial hint') + body + hint
    + TAIL.format(tag='02 Tutorial hint (FTUE T2a) · battle slowed to 0.3x, only Zeus accepts taps · placeholder art'))

# ---------------------------------------------------------------- 03 summon
s = img('bg_page.png', 0, 0) + header('Summon', cur('cur_off', '1.2M', 0) + cur('divine', '3,250') + cur('cur_ich', '120'))
# panel content inset: 20 units from every panel edge
s += img('ui/pnl_270x420.png', 8, 76) + txt(28, 96, 'Banners', 'L ol', 'font-size:13px;color:var(--g3)')
# locked banners stay listed but greyed, with the unlock condition in place of the subtitle (owner 2026-12-13)
rows = [('Standard Temple', 'Every God · always open', True, 'orb', None), ('Featured Shrine', 'Thor · 50% of God pulls · 9d 4h', False, 'storm', 'Lv 42'),
        ('Altar of Creation', 'Craft a God with Essence', False, 'divine', 'Lv 8')]
for i, (a, b, on, ic, lock) in enumerate(rows):
    y = 118 + i * 68
    g = 'filter:grayscale(1) brightness(.6);' if lock else ''
    s += img(f'ui/row_230x60{"_on" if on else ""}.png', 28, y, g) + ctr(36, y + 4, 40, 52, f'<img src="img/ic/{ic}.png" style="width:32px;height:32px;image-rendering:pixelated;{g}">', '')
    sub = (f'<span style="display:flex;align-items:center;gap:4px;color:var(--f3)"><img src="img/ic/lock.png" style="width:12px;height:12px;image-rendering:pixelated">Unlocks at {lock}</span>'
           if lock else f'<span>{b}</span>')
    s += ctr(82, y + 4, 168, 52, f'<span class="L ol" style="font-size:13px;color:{"var(--g3)" if on else "var(--n4)" if lock else "var(--white)"}">{a}</span>' + sub,
             'col L', 'font-size:10px;color:var(--n5);text-transform:none;align-items:flex-start;gap:6px')
s += img('ui/pnl_662x420.png', 290, 76) + world_strip(302, 88, 638, 290, .25)
s += img('ui/pedestal.png', 520, 330, 'width:220px;height:40px')
s += img('zeus.png', 534, 150, 'width:192px;height:192px') + img('hoplite.png', 380, 214, 'width:128px;opacity:.75') + img('minotaur.png', 770, 222, 'width:120px;opacity:0;')
s += img('u/heracles.png', 756, 214, 'width:128px;opacity:.75')
s += img('ui/plq_ribbon_260x34.png', 492, 100) + ctr(492, 100, 260, 34, 'Standard Temple', 'L ol', 'font-size:16px;color:var(--g4)')
s += img('ui/coin_info.png', 896, 98) + txt(840, 106, 'Odds', 'L ol', 'font-size:11px')
s += img('ui/pity_bar_360x22.png', 442, 342) + '<div class="t" style="left:446px;top:346px;width:206px;height:14px;background:var(--g2);box-shadow:inset 0 3px var(--g3)"></div>'
s += ctr(442, 342, 360, 22, 'GOD GUARANTEED IN <span class="N" style="font-size:14px;color:var(--g4);position:relative;top:-1px">412</span>', 'L ol', 'font-size:12px')
s += ctxt(302, 384, 638, 'God 0.1% · Demigod 1% · Primordial 0.001% · shiny 0.01% · rate incl. pity 0.158%', 'L', 'font-size:10px;color:var(--n5);text-transform:none')
s += btn('btn_navy_160x50', 310, 412, 160, 50, 'Summon x1', '<img class="cur" src="img/ic/cur_off.png" style="width:14px;height:14px;margin-right:3px">100') + btn('btn_navy_160x50', 480, 412, 160, 50, 'Summon x10', '<img class="cur" src="img/ic/cur_off.png" style="width:14px;height:14px;margin-right:3px">1,000')
s += btn('btn_gold_180x52', 650, 411, 180, 52, 'Summon x100', '<img class="cur" src="img/ic/cur_off.png" style="width:14px;height:14px;margin-right:3px">10,000', dark=True) + btn('btn_violet_92x50', 840, 412, 92, 50, 'Auto')
write('03-summon.html', HEAD.format(t='03 Summon') + s + TAIL.format(tag='03 Summon · Standard Temple · placeholder art'))

# ---------------------------------------------------------------- 04 summon results
r = img('bg_page.png', 0, 0) + world_strip(0, 0, 960, 540, .7)
r += img('ui/plq_ribbon_260x34.png', 350, 30) + ctr(350, 30, 260, 34, 'Summon x10', 'L ol', 'font-size:16px;color:var(--g4)')
# kept units first (rarest first), then consumed copies: fed to Ascension, then released (owner rule 2026-12-13)
pulls = [('tile_heracles_72', 'Heracles', 'Demigod', 'NEW', 3), ('tile_sigurd_72', 'Sigurd', 'Hero', 'NEW', 2), ('tile_enkidu_72', 'Enkidu', 'Hero', 'NEW', 2),
         ('tile_odysseus_72', 'Odysseus', 'Hero', '→ ★', 2), ('tile_hoplite_72', 'Hoplite', 'Mortal', '→ ★', 1), ('tile_hoplite_72', 'Hoplite', 'Mortal', '→ ★', 1),
         ('tile_shieldmaiden_72', 'Shieldmaiden', 'Mortal', '+1 ESS', 1), ('tile_medjay_72', 'Medjay', 'Mortal', '+1 ESS', 1),
         ('tile_priestess_72', 'Priestess', 'Mortal', '+1 ESS', 1), ('tile_shieldmaiden_72', 'Shieldmaiden', 'Mortal', '+1 ESS', 1)]
for i, (tl, name, tier, tagx, t) in enumerate(pulls):
    # one tile size for every tier: the tile's tier frame (grey, bronze, silver, gold) shows the rarity (owner, 2026-12-13)
    cx = 160 + (i % 5) * 160; y = 112 + (i // 5) * 150
    sz = 72; x = cx - sz // 2; yy = y
    used = tagx != 'NEW'
    r += img(f'ui/{tl}.png', x, yy, 'filter:grayscale(1) brightness(.55)' if used else '')
    if 'ESS' in tagx: r += img('ui/crack_72.png', x, yy)
    r += ctr(cx - 70, yy + sz + 6, 140, 16, name, 'L ol', 'font-size:13px' + (';color:var(--n4)' if used else ''))
    col = 'var(--f2)' if tagx == 'NEW' else 'var(--ice2)' if 'ESS' in tagx else 'var(--g2)'
    tw = {'NEW': 36, '→ ★': 36}.get(tagx, 40); nudge = ';position:relative;top:1px' if '★' in tagx else ''   # the star glyph sits high
    nud2 = '' if 'ESS' in tagx else nudge
    lab = ('<span class="N ol" style="font-size:12px;line-height:12px;letter-spacing:0;display:block">+{n}</span><img src="img/it/essence_trim.png" style="width:8px;height:12px;margin-left:4px;display:block">'.replace('{n}', tagx.split()[0].lstrip('+'))) if 'ESS' in tagx else numfix(tagx)
    r += f'<div class="badge3" style="left:{cx + sz // 2 - 30}px;top:{yy - 8}px;width:{tw}px;height:20px;background:{col}"><span class="L" style="font-size:10px;color:var(--white);display:flex;gap:2px;align-items:center;white-space:nowrap{nud2}">{lab}</span></div>'
r += img('ui/row_500x34.png', 230, 412) + ctr(230, 412, 500, 34, 'Kept 3 · Fed to Ascension: 3 · Released: 4 → <span class="N" style="font-size:13px;color:var(--ice3)">+4</span> Essence', 'L ol', 'font-size:11px;text-transform:none')
r += btn('btn_gold_200x56', 280, 462, 200, 56, 'Again x10', '1,000', dark=True) + btn('btn_navy_180x52', 500, 464, 180, 52, 'Done')
r += txt(700, 484, 'Auto-release: Mortal & Hero copies → Ascension, then Essence', 'L', 'font-size:10px;color:var(--n4);text-transform:none')
write('04-summon-results.html', HEAD.format(t='04 Summon results') + r + TAIL.format(tag='04 x10 results · placeholder art'))

# ---------------------------------------------------------------- 05 squad
q = img('bg_page.png', 0, 0) + header('Squad', STD_CURS)
q += img('ui/pnl_540x300.png', 8, 74) + world_strip(16, 82, 524, 284, .3)
q += txt(26, 92, 'Formation', 'L ol', 'font-size:13px;color:var(--g3)')
for lbl, x in (('1', 300), ('2', 340), ('3', 380)):
    q += img(f'ui/tab_{"on" if lbl == "1" else "off"}_96x28.png', 0, 0, 'display:none')
for i, lbl in enumerate(['Preset 1', 'Preset 2', 'Preset 3']):
    q += img(f'ui/tab_{"on" if i == 0 else "off"}_96x28.png', 210 + i * 100, 86) + ctr(210 + i * 100, 86, 96, 28, lbl, 'L' + ('' if i == 0 else ' ol'), 'font-size:11px;' + ('color:var(--ink)' if i == 0 else ''))
slots = [('Back L', 70, 150, 'zeus.png', 'Zeus 32'), ('Back R', 200, 150, 'u/odysseus.png', 'Odysseus 28'), ('Front L', 150, 210, 'u/heracles.png', 'Heracles 30'), ('Front R', 290, 210, 'hoplite.png', 'Hoplite 35')]
for lab, x, y, sp, nm in slots:
    q += f'<div class="gshadow" style="left:{x + 24}px;top:{y + 128}px;width:96px;height:10px"></div>'
    if sp: q += img(sp, x, y, 'width:144px;height:144px')
    else: q += f'<div class="t" style="left:{x}px;top:{y}px;width:144px;height:144px"><div class="sil" style="left:56px;top:46px;transform:scale(2)"></div></div>'
    q += img('ui/plq_120x24.png', x + 12, y + 142) + ctr(x + 12, y + 142, 120, 24, nm, 'L ol', 'font-size:11px')
q += img('ui/btm_pet.png', 470, 270) + img('ui/plq_56x18.png', 465, 318) + ctr(465, 318, 56, 18, 'Pet', 'L', 'font-size:10px;color:var(--n5)')
q += img('ui/med_helper.png', 462, 120, 'width:60px;opacity:.9') + ctxt(452, 184, 80, 'Helper', 'L', 'font-size:10px;color:var(--n5)')
q += img('ui/pnl_380x300.png', 572, 74) + txt(590, 92, 'Synergies', 'L ol', 'font-size:13px;color:var(--g3)')
syn = [('divine', 'Greek ×4', 'Glory: first ultimate each wave +30%', 'var(--g3)'), ('plus', 'Balanced Court', 'All 4 roles: +10% all stats', 'var(--leaf3)'),
       ('storm', 'Elements', 'Storm 1 · Divine 1 · Tide 1 · Flame 1', 'var(--n6)')]
for i, (ic, a, b, c) in enumerate(syn):
    y = 118 + i * 46
    q += img('ui/row_360x30.png', 582, y) + img(f'ic/{ic}.png', 590, y + 7) + txt(612, y + 7, a, 'L ol', f'font-size:12px;color:{c}') + txt(612, y + 32, b, 'L', 'font-size:10px;color:var(--n5);text-transform:none')
q += txt(590, 262, 'Squad Power', 'L', 'font-size:11px;color:var(--n5)') + txt(590, 278, '<img class="cur" src="img/ic/swords.png"> 48.2K <span style="color:var(--leaf3)">→ 51.6K</span>', 'N ol', 'font-size:18px')
q += btn('btn_gold_160x50', 772, 300, 160, 50, 'Equip Best', None, dark=True)
q += img('ui/pnl_900x112.png', 30, 410)
for i, lbl in enumerate(['All', 'Striker', 'Guardian', 'Mystic', 'Support']):
    q += img(f'ui/tab_{"on" if i == 0 else "off"}_96x28.png', 44 + i * 98, 386) + ctr(44 + i * 98, 386, 96, 28, lbl, 'L' + ('' if i == 0 else ' ol'), 'font-size:11px;' + ('color:var(--ink)' if i == 0 else ''))
q += txt(780, 392, 'Sort: Power ▾', 'L ol', 'font-size:11px')
lst = ['tile_zeus_72_sel', 'tile_heracles_72', 'tile_odysseus_72', 'tile_hoplite_72', 'tile_athena_72', 'tile_valkyrie_72', 'tile_sigurd_72', 'tile_enkidu_72', 'tile_shieldmaiden_72', 'tile_medjay_72', 'tile_priestess_72']
for i, tl in enumerate(lst):
    x = 46 + i * 80; q += img(f'ui/{tl}.png', x, 428)
    if i in (0, 1, 2, 3): q += f'<div class="t" style="left:{x}px;top:486px;width:72px;background:var(--lap);border-top:2px solid var(--ink)"><div class="c n8">IN SQUAD</div></div>'
    q += txt(x + 6, 432, str([32, 30, 28, 35, 41, 22, 19, 17, 40, 33, 12][i]), 'N ol', 'font-size:12px')
# 05 Squad is now built by build_loadouts.py (owner chose design B); the old layout above is not written.

# ---------------------------------------------------------------- 06 unit detail
u = img('bg_page.png', 0, 0) + header('Unit', STD_CURS)
u += img('ui/pnl_380x456.png', 8, 76) + world_strip(16, 84, 364, 260, .35)
u += img('ui/pedestal.png', 105, 300, 'width:180px;height:36px') + img('zeus.png', 99, 118, 'width:192px;height:192px')
u += img('ui/btn_navy_44x44.png', 22, 190) + ctr(22, 190, 44, 41, '‹', 'N ol', 'font-size:22px') + img('ui/btn_navy_44x44.png', 322, 190) + ctr(322, 190, 44, 41, '›', 'N ol', 'font-size:22px')
u += img('ic/lock.png', 340, 96, 'width:24px') + img('ui/el_storm.png', 26, 96, 'width:28px')
u += ctxt(8, 352, 380, 'Zeus', 'L ol', 'font-size:24px;color:var(--g3)')
u += ctxt(8, 384, 380, 'God · Storm · Mystic', 'L', 'font-size:12px;color:var(--n5)')
u += stars(162, 406, 2) + ctxt(8, 424, 380, '<img class="cur" src="img/ic/swords.png"> 18,420', 'N ol', 'font-size:16px')
u += ctxt(8, 452, 380, 'Blessing: Hawk-Eyed (Rare)', 'L', 'font-size:11px;color:var(--ice3);text-transform:none')
u += img('ui/pnl_560x456.png', 396, 76)
for i, lbl in enumerate(['Stats', 'Gear', 'Skills', 'Blessing', 'Evolve']):
    u += img(f'ui/tab_{"on" if i == 0 else "off"}_110x30.png', 408 + i * 108, 88) + ctr(408 + i * 108, 88, 110, 30, lbl, 'L' + ('' if i == 0 else ' ol'), 'font-size:12px;' + ('color:var(--ink)' if i == 0 else ''))
u += txt(420, 132, 'Level <span class="N" style="font-size:16px;color:var(--g3)">32</span> / 40', 'L ol', 'font-size:13px')
u += '<div class="t" style="left:540px;top:136px;width:390px;height:10px;background:var(--ink);border:1px solid var(--g1)"><div style="width:62%;height:100%;background:var(--ab2);box-shadow:inset 0 2px var(--ab3)"></div></div>'
stats = [('HP', '12,480', '+1,200'), ('ATK', '2,310', '+460'), ('DEF', '860', ''), ('SPD', '118', ''), ('CRIT', '15%', '+8%'), ('CRIT DMG', '150%', '+10%'), ('Energy gain', '+10%', '')]
for i, (a, b, c) in enumerate(stats):
    y = 160 + i * 34
    u += img('ui/row_500x34.png', 426, y) + txt(442, y + 9, a, 'L ol', 'font-size:12px') + txt(780, y + 8, b, 'N ol', 'font-size:15px') + txt(866, y + 9, c, 'N', 'font-size:12px;color:var(--leaf3)')
u += txt(426, 404, 'Bonus from gear, Blessing and synergies shown in green · tap a stat for the breakdown', 'L', 'font-size:10px;color:var(--n4);text-transform:none')
u += btn('btn_gold_140x44', 426, 428, 140, 44, 'Level up', None, dark=True) + btn('btn_navy_96x36', 574, 432, 96, 36, 'x10') + btn('btn_navy_96x36', 678, 432, 96, 36, 'Max')
u += btn('btn_violet_130x50', 790, 425, 140, 50, 'Ascend')
u += txt(430, 480, '<img class="cur" src="img/ic/scroll.png"> 4,200 XP Scrolls &nbsp; <img class="cur" src="img/ic/cur_gold.png"> 12.6K', 'N ol', 'font-size:12px')
u += txt(796, 480, '2 copies ready', 'L', 'font-size:10px;color:var(--g3);text-transform:none')
# 06 Unit detail is now built by build_unitdetail.py (owner chose the Shrine layout); the old tabbed layout above is not written.

# ---------------------------------------------------------------- 07 modes
m = img('bg_page.png', 0, 0) + header('Modes', cur('cur_off', '12.4K', 0) + cur('star', '6') + cur('cur_ich', '120'))
for i, lbl in enumerate(['Story', 'Raids', 'Events']):
    m += img(f'ui/tab_{"on" if i == 0 else "off"}_110x30.png', 16 + i * 114, 74) + ctr(16 + i * 114, 74, 110, 30, lbl + (' 🔒' if i else ''), 'L' + ('' if i == 0 else ' ol'), 'font-size:12px;' + ('color:var(--ink)' if i == 0 else 'color:var(--n4)'))
m += img('ui/pnl_270x420.png', 8, 108) + txt(24, 126, 'Chapters', 'L ol', 'font-size:13px;color:var(--g3)')
ch = [('Greek I', 'Othrys', 'Throne of the Titans', True, '3/10'), ('Norse I', 'Ginnungagap', 'Clear Othrys', False, ''),
      ('Egyptian I', 'Amduat', 'Clear Ginnungagap', False, ''), ('Mesopotamian I', 'Apsû', 'Clear Amduat', False, '')]
for i, (a, b, c, on, pr) in enumerate(ch):
    y = 150 + i * 66
    m += img(f'ui/row_246x60{"_on" if on else ""}.png', 20, y)
    m += txt(34, y + 8, a, 'L', 'font-size:10px;color:var(--n4)') + txt(34, y + 22, b, 'L ol', 'font-size:14px' + (';color:var(--g3)' if on else ';color:var(--n4)'))
    m += txt(34, y + 40, c, 'L', 'font-size:10px;text-transform:none;color:' + ('var(--n5)' if on else 'var(--n4)'))
    if on: m += f'<div class="t" style="left:206px;top:{y + 12}px;width:36px;height:36px;border-radius:50%;background:conic-gradient(var(--g3) 0 30%,var(--n1) 30% 100%);box-shadow:0 0 0 2px var(--ink)"><div class="c N" style="font-size:10px;line-height:36px">{pr}</div></div>'
    else: m += img('ic/lock.png', 214, y + 20)
m += img('ui/pnl_662x420.png', 290, 108) + world_strip(298, 116, 646, 404, .2)
m += img('ui/plq_ribbon_260x34.png', 492, 124) + ctr(492, 124, 260, 34, 'Greek I · Othrys', 'L ol', 'font-size:15px;color:var(--g4)')
pts = [(340, 440), (400, 380), (470, 420), (540, 370), (600, 300), (660, 350), (730, 300), (790, 240), (850, 300), (880, 200)]
path = ' '.join(f'{x},{y}' for x, y in pts)
m += f'<svg class="t" style="left:0;top:0" width="960" height="540"><polyline points="{path}" fill="none" stroke="#0d0b14" stroke-width="6"/><polyline points="{path}" fill="none" stroke="#f2d065" stroke-width="2" stroke-dasharray="6 6"/></svg>'
names = ['Shepherd\'s Pass', 'Harpy Cliffs', 'The Satyr Grove', 'Broken Aqueduct', 'Gorgon\'s Garden', 'Cyclops Forge', 'Labyrinth Gate', 'Stair of Storms', 'The Titan Wall', 'Throne of Othrys']
for i, (x, y) in enumerate(pts):
    boss = i in (4, 9); n = 'node_boss' if boss and i == 4 else 'node_done' if i < 2 else 'node_now' if i == 2 else 'node_lock'
    if i == 9: n = 'node_lock'
    d = 56 if (boss and i == 4) else 40
    if i == 2: m += f'<div class="t" style="left:{x - 30}px;top:{y - 30}px;width:60px;height:60px;border-radius:50%;box-shadow:0 0 16px 6px rgba(111,178,224,.8)"></div>'
    m += img(f'ui/{n}.png', x - d // 2, y - d // 2) + ctxt(x - 30, y - 9, 60, str(i + 1), 'N ol', 'font-size:14px' + (';color:var(--n4)' if n == 'node_lock' else ''))
    if i < 2: m += stars(x - 16, y + 22, 3, 3)
    if i == 4: m += img('medusa.png', x - 36, y - 104, 'width:72px;opacity:.9')
    if i == 9: m += f'<div class="t" style="left:{x - 40}px;top:{y - 104}px;width:80px;height:80px;opacity:.7"><div class="sil" style="left:24px;top:14px;transform:scale(1.4)"></div></div>'
m += img('ui/plq_200x30.png', 760, 424) + txt(770, 430, 'Act 3 · The Satyr Grove', 'L ol', 'font-size:11px;color:var(--ice3)')
m += txt(760, 456 - 0, '', 'L') + txt(812, 456, 'RP <span class="N" style="font-size:13px;color:var(--leaf3)">✓ 41.0K</span>', 'L ol', 'font-size:11px')
m += btn('btn_stone_200x44', 306, 472, 200, 44, 'Infinite 🔒', None) + btn('btn_stone_200x44', 514, 472, 200, 44, 'Legends 🔒', None)
m += btn('btn_gold_140x44', 790, 472, 140, 44, 'Fight', None, dark=True)
# 07 Modes is now built by build_modes.py (owner chose the Temple Steps layout); the old map layout above is not written.

# ---------------------------------------------------------------- 08 shop + offer
p = img('bg_page.png', 0, 0) + header('Shop', STD_CURS)
for i, lbl in enumerate(['Offers', 'Passes', 'Skins', 'Ichor']):
    p += img(f'ui/tab_{"on" if i == 0 else "off"}_110x30.png', 16 + i * 114, 74) + ctr(16 + i * 114, 74, 110, 30, lbl, 'L' + ('' if i == 0 else ' ol'), 'font-size:12px;' + ('color:var(--ink)' if i == 0 else ''))
cards = [("Newcomer's Offer", 'Once per account', '71:58 left', True, 'star'), ('Supporter Pack', 'Frame + Ichor', '', False, 'crown'),
         ('Ad-Free Pass', 'Rewards without ads', '', False, 'gem'), ('Pilgrimage Pass', 'Season 1 · paid track', '38d left', False, 'scroll')]
for i, (a, b, c, on, ic) in enumerate(cards):
    x = 24 + i * 232
    p += img(f'ui/card_200x230{"_on" if on else ""}.png', x, 120) + img(f'ic/{ic}.png', x + 68, 160, 'width:64px;height:64px')
    p += ctxt(x, 246, 200, a, 'L ol', 'font-size:14px;color:var(--g3)') + ctxt(x, 268, 200, b, 'L', 'font-size:10px;color:var(--n5);text-transform:none')
    if c: p += ctxt(x, 288, 200, c, 'N ol', 'font-size:12px;color:var(--f3)')
    p += btn('btn_gold_140x44', x + 30, 304, 140, 40, '$1.99' if on else '$ local', None, dark=True)
p += '<div class="t" style="left:0;top:0;width:960px;height:540px;background:rgba(13,11,20,.66)"></div>'
p += img('ui/pnl_520x380.png', 220, 92) + img('ui/plq_ribbon_260x34.png', 350, 78) + ctr(350, 78, 260, 34, "Newcomer's Offer", 'L ol', 'font-size:16px;color:var(--g4)')
p += img('ui/coin_back.png', 700, 100, 'width:32px') + ctxt(220, 128, 520, 'Ends in <span class="N" style="color:var(--f3)">71:58</span> · once per account · never returns', 'L ol', 'font-size:12px;text-transform:none')
# God of choice: big tile on the left, then the boosts in a row
p += img('ui/tile_sil_t4_72.png', 254, 168, 'width:96px;height:96px') + img('ic/crown32.png', 286, 184)
p += ctr(238, 268, 128, 16, 'God of your choice', 'L ol', 'font-size:10px;color:var(--g3);text-transform:none')
p += ctr(238, 284, 128, 14, 'pick 1 of 8', 'L', 'font-size:9px;color:var(--n5);text-transform:none')
items = [('rw_bronze', 'scroll', '500', 'XP Scrolls'), ('rw_gold', 'cur_gold', '300K', 'Gold'), ('rw_silver', 'gem', '3,000', 'Ore'),
         ('rw_gold', 'next', '3d', '<span class="N">3x</span> speed'), ('rw_prism', 'laurel', '', 'Frame')]
for i, (frm, ic, n, nm) in enumerate(items):
    x = 380 + (i % 3) * 112; y = 160 + (i // 3) * 74
    p += img(f'ui/{frm}_56.png', x + 28, y) + img(f'ic/{ic}.png', x + 40, y + 8, 'width:32px;height:32px')
    if n: p += f'<div class="t N ol" style="left:{x + 28}px;top:{y + 38}px;width:52px;text-align:right;font-size:11px">{n}</div>'
    p += ctr(x, y + 58, 112, 14, nm, 'L', 'font-size:9px;color:var(--n5);text-transform:none')
p += btn('btn_gold_200x56', 380, 318, 200, 56, 'Buy', '$1.99', dark=True)
p += ctxt(220, 392, 520, 'Later', 'L ol', 'font-size:13px;color:var(--n5)')
p += ctxt(220, 420, 520, 'Summons are earned through play. This offer has no Offerings or Fate Threads.', 'L', 'font-size:10px;color:var(--n4);text-transform:none')
# 08 Shop + Newcomer's Offer is now built by build_shop.py (redesign 2026-12-13); the old layout above is not written.
print('built')
