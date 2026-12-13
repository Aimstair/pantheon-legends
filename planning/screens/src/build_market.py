# Marketplace mockups (v1.2): GDD 9.11, UI spec 6.18, economy 11.9.
# Writes 36-market-browse, 37-market-item, 38-market-sell, 39-market-sell-confirm, 40-market-listings.
# Prices are in Offerings and follow the number rule (1,000+ as 1.0K with one decimal). Every label sits in a centring box.
import os
from make_ui import frame
from make_ui2 import tile
from items import rtile_a
from build_batch2c import pnl, btn, tabs, chip, seg, toggle, closex, over
from build_screens import write, ctr as _ctr, HEAD, TAIL, img, txt, ctxt, header, numfix, stars
def ctr(x, y, w, h, html, cls='', style=''):
    # plain text stays one flex item, so '1.4K' or '7h ago' never splits around the digits
    if '<' not in html: html = f'<span>{html}</span>'
    return _ctr(x, y, w, h, html, cls, style)

OFF = '<img class="cur" src="img/it/cur_offerings.png" style="width:14px;height:14px;margin-right:3px">'
OFF_BIG = '<img class="cur" src="img/it/cur_offerings.png" style="width:20px;height:20px;margin-right:4px">'
def cur(ic, v):
    return f'<span style="display:inline-flex;align-items:center;gap:3px"><img class="cur" src="img/ic/{ic}.png"><span class="N ol" style="font-size:13px">{v}</span></span>'
MCURS = cur('cur_off', '1.2M') + '<span style="width:10px"></span>' + cur('cur_gold', '86.1K')
TIERC = {4: 'var(--g3)', 5: '#c98ce8', 3: '#dcd6e4'}

# ---- art: shiny unit tiles, skin tiles
def utile(uid, tier, size=72):
    name = f'tile_{uid}_shiny_{size}'
    if not os.path.exists(f'img/ui/{name}.png'): tile(name, size, tier, portrait=f'img/p/{uid}_shiny.png')
    return name
def stile(skin, base_face, tier=4, size=72):
    name = f'tile_{skin}_{size}'
    if not os.path.exists(f'img/ui/{name}.png'):
        fx, fy = base_face; w = 56; x0 = fx - w // 2; y0 = fy - int(w * .42)
        tile(name, size, tier, sprite=f'../../assets/units/{skin}.png', crop=(x0, y0, x0 + w, y0 + w))
    return name
def shiny(x, y, size):
    m = 27 if size >= 72 else 19
    return img(f'ui/shiny_mark_{m}.png', x - 6, y - 6)
def unit_tile(x, y, uid, tier, size=72):
    return img(f'ui/{utile(uid, tier, size)}.png', x, y) + shiny(x, y, size)

def page(title, active):
    v = img('bg_page.png', 0, 0) + header(title, MCURS)
    v += tabs(16, 72, ['Units', 'Gear', 'Materials', 'Cosmetics'], 120, active)
    v += btn('btn_navy_132x30', 676, 72, 132, 30, 'My listings') + btn('btn_green_132x30', 812, 72, 132, 30, '+ Sell')
    return v

def search_row(y, labels):
    v = img(f'ui/{pnl("msearch_220x28", 220, 28, studs=False, fill=("151a3c", "121633"))}.png', 32, y)
    v += ctr(42, y, 200, 28, 'Search…', 'L', 'font-size:11px;color:var(--n4);text-transform:none;justify-content:flex-start')
    x = 262
    for lb, w in labels:
        v += btn(f'btn_navy_{w}x28', x, y, w, 28, '') + ctr(x, y + 1, w, 25, lb, 'L ol', 'font-size:10px;text-transform:none'); x += w + 6
    return v

# ================================================================ 36 Browse (Units tab)
LIST = [('zeus', 4, 'Zeus', 'storm', '1.1M', '41h'), ('thor', 4, 'Thor', 'storm', '985.0K', '6h'), ('anubis', 4, 'Anubis', 'abyss', '1.0M', '22h'),
        ('ra', 4, 'Ra', 'flame', '1.3M', '2d'), ('ishtar', 4, 'Ishtar', 'divine', '960.0K', '13h'), ('loki', 4, 'Loki', 'flame', '889.0K', '35h'),
        ('athena', 4, 'Athena', 'divine', '1.2M', '9h'), ('marduk', 4, 'Marduk', 'storm', '1.0M', '27h'), ('kronos', 5, 'Kronos', 'abyss', '22.0M', '44h'),
        ('ymir', 5, 'Ymir', 'tide', '19.6M', '3h'), ('volva', 3, 'Völva', 'divine', '52.0K', '18h'), ('apep', 5, 'Apep', 'abyss', '26.0M', '30h')]
def card(x, y, uid, tier, nm, el, price, left, w=218, h=96, sel=False):
    v = img(f'ui/{pnl(f"lcard_{w}x{h}" + ("_on" if sel else ""), w, h, studs=False, fill=(("3d4a90", "2a3470") if sel else ("1f2858", "182048")))}.png', x, y)
    v += unit_tile(x + 12, y + 12, uid, tier)
    tl = {3: 'Season unit', 4: 'Shiny God', 5: 'Shiny Primordial'}[tier]
    v += ctr(x + 94, y + 10, w - 104, 22, f'<img class="cur" src="img/ic/{el}.png" style="width:14px;height:14px;margin-right:4px">{nm}', 'L ol', f'font-size:13px;justify-content:flex-start;text-transform:none;color:{TIERC[tier]}')
    v += ctr(x + 94, y + 32, w - 104, 14, tl, 'L', 'font-size:9px;color:var(--n5);text-transform:none;justify-content:flex-start')
    v += img(f'ui/{pnl("price_112x26", 112, 26, studs=False, fill=("151a3c", "121633"))}.png', x + 94, y + 56)
    v += ctr(x + 94, y + 56, 112, 26, OFF + f'<span class="N ol" style="font-size:12px">{price}</span>', '', '')
    v += ctr(x + w - 50, y + 10, 40, 14, f'<span class="L" style="font-size:9px;color:var(--n4)">⧗ {left}</span>', '', 'justify-content:flex-end')
    return v
v = page('Marketplace', 0)
v += img(f'ui/{pnl("mk_928x420", 928, 420)}.png', 16, 108)
v += search_row(124, [('Myth: All ▾', 104), ('Tier: All ▾', 96), ('Element ▾', 92), ('Role ▾', 76), ('Sort: Price ↑ ▾', 128)])
v += ctr(800, 124, 128, 28, '128 listings', 'L', 'font-size:10px;color:var(--n5);text-transform:none;justify-content:flex-end')
GX, GY, GW, GH = 32, 162, 888, 350
grid = ''
for i, it in enumerate(LIST):
    grid += card((i % 4) * 224, (i // 4) * 104, *it, sel=(i == 0))
v += f'<div class="t" style="left:{GX}px;top:{GY}px;width:{GW}px;height:{GH}px;overflow:hidden">{grid}</div>'
v += f'<div class="t" style="left:{GX}px;top:{GY + GH - 26}px;width:{GW}px;height:26px;background:linear-gradient(rgba(26,22,44,0),rgba(26,22,44,.95))"></div>'
v += f'<div class="t" style="left:926px;top:{GY}px;width:6px;height:{GH}px;background:var(--n1)"><div style="height:{int(GH * .55)}px;background:var(--g2)"></div></div>'
write('36-market-browse.html', HEAD.format(t='36 Marketplace browse') + v + TAIL.format(tag='36 Marketplace · Browse, Units tab (UI spec 6.18): shiny Gods, Primordials, evolved forms and the shiny season unit are listed · v1.2 · placeholder art'))

# ================================================================ 37 Item detail (over Browse)
d = img(f'ui/{pnl("mkd_760x440", 760, 440)}.png', 100, 50) + closex(812, 62)
d += img(f'ui/{pnl("mkd_show_280x300", 280, 300, studs=False, fill=("2a1240", "1f1a2e"))}.png', 124, 76)
d += f'<div class="t" style="left:124px;top:76px;width:280px;height:300px;background:radial-gradient(circle at 50% 55%,rgba(242,208,101,.35),rgba(242,208,101,0) 60%)"></div>'
d += img('../../../assets/units/unit_zeus_256_shiny.png', 136, 84, 'width:256px;height:256px;image-rendering:pixelated') if os.path.exists('../../assets/units/unit_zeus_256_shiny.png') else ''
for sx, sy in ((150, 104), (370, 130), (160, 300), (380, 320), (260, 90)): d += img('ui/shiny_mark_19.png', sx, sy)
d += ctr(124, 340, 280, 28, '<img class="cur" src="img/ic/storm.png" style="width:16px;height:16px;margin-right:5px">Shiny Zeus', 'L ol', 'font-size:18px;color:var(--g3);text-transform:none')
d += ctr(124, 382, 280, 16, 'God · Storm · Mystic · Greek', 'L', 'font-size:10px;color:var(--n5);text-transform:none')
RX = 428
d += ctr(RX, 76, 400, 20, 'Arrives as: Lv 1 · 0★ · same form · skills Lv 1', 'L ol', 'font-size:11px;color:var(--g4);text-transform:none;justify-content:flex-start')
STATS = [('cur_ich', 'HP', '1.4K'), ('swords', 'ATK', '262'), ('helmet', 'DEF', '118'), ('star', 'SPD', '104')]
for i, (ic, a, b) in enumerate(STATS):
    xx = RX + (i % 2) * 204; yy = 102 + (i // 2) * 34
    d += img(f'ui/{pnl("mst_196x28", 196, 28, studs=False, fill=("151a3c", "121633"))}.png', xx, yy)
    d += ctr(xx + 6, yy, 22, 28, f'<img class="cur" src="img/ic/{ic}.png">') + ctr(xx + 32, yy, 80, 28, a, 'L ol', 'font-size:11px;justify-content:flex-start')
    d += ctr(xx + 112, yy, 74, 28, b, 'N ol', 'font-size:13px;justify-content:flex-end')
d += ctr(RX, 174, 400, 14, 'Shiny: +20% all stats, kept by the buyer', 'L', 'font-size:9px;color:var(--n5);text-transform:none;justify-content:flex-start')
# price history sparkline with the allowed band
d += txt(RX, 196, 'Last 7 days', 'L ol', 'font-size:11px;color:var(--g3)')
d += ctr(RX + 220, 194, 180, 16, 'Average 1.1M', 'L', 'font-size:10px;color:var(--n5);text-transform:none;justify-content:flex-end')
CX, CY, CW, CH = RX, 216, 400, 96
d += img(f'ui/{pnl("spark_400x96", 400, 96, studs=False, fill=("151a3c", "121633"))}.png', CX, CY)
pts = [120.0, 114.2, 109.0, 111.5, 104.8, 106.9, 108.4, 112.0]
lo, hi = 90, 130
def py(v): return CY + 10 + (hi - v) / (hi - lo) * (CH - 20)
poly = ' '.join(f'{CX + 14 + i * (CW - 28) / (len(pts) - 1):.0f},{py(p):.0f}' for i, p in enumerate(pts))
d += (f'<svg class="t" style="left:0;top:0;width:960px;height:540px;overflow:visible" viewBox="0 0 960 540">'
      f'<line x1="{CX + 10}" y1="{py(108.4):.0f}" x2="{CX + CW - 10}" y2="{py(108.4):.0f}" stroke="#847c96" stroke-dasharray="4 4" stroke-width="1"/>'
      f'<polyline points="{poly}" fill="none" stroke="#f2d065" stroke-width="2"/>'
      + ''.join(f'<rect x="{CX + 14 + i * (CW - 28) / (len(pts) - 1) - 2:.0f}" y="{py(p) - 2:.0f}" width="4" height="4" fill="#fff2b3" stroke="#0d0b14"/>' for i, p in enumerate(pts)) + '</svg>')
d += ctr(RX, 316, 400, 14, 'Allowed price: 880.0K – 1.3M (±20% of the 7-day average)', 'L', 'font-size:9px;color:var(--n5);text-transform:none;justify-content:flex-start')
# price + buy
d += img(f'ui/{pnl("mkprice_400x48", 400, 48, studs=False, fill=("2a1240", "1f1a2e"))}.png', RX, 338)
d += ctr(RX + 12, 338, 120, 48, 'Price', 'L ol', 'font-size:12px;color:var(--n5);justify-content:flex-start')
d += ctr(RX + 140, 338, 248, 48, OFF_BIG + '<span class="N ol" style="font-size:20px;color:var(--g4)">1.1M</span>', '', 'justify-content:flex-end')
d += btn('btn_gold_400x46', RX, 396, 400, 46, 'Buy', None, dark=True)
d += ctr(124, 404, 280, 32, 'Bought items can\'t be relisted for 7 days', 'L', 'font-size:9px;color:var(--n4);text-transform:none;white-space:normal;line-height:13px')
d += ctr(124, 446, 704, 30, 'Listed 7h ago · 41h left · Purchases today 2 / 20', 'L', 'font-size:10px;color:var(--n5);text-transform:none')
over(v, d, '37-market-item', '37 Marketplace item', '37 Marketplace · Item detail over Browse (UI spec 6.18): base-form stats, 7-day price line, allowed band, Buy · v1.2 · placeholder art', .7)

# ================================================================ 38 Sell (pick + price)
s = img('bg_page.png', 0, 0) + header('Sell', MCURS)
s += img(f'ui/{pnl("sl_520x456", 520, 456)}.png', 16, 72)
s += txt(36, 88, 'Pick an item', 'L ol', 'font-size:14px;color:var(--g3)')
s += seg(36, 116, ['Units', 'Gear', 'Materials', 'Cosmetics'], 0, 116)
INV = [('thor', 4, True, 'Thor'), ('zeus', 4, False, 'Zeus'), ('volva', 3, True, 'Völva'), ('loki', 4, True, 'Loki'),
       ('kronos', 5, False, 'Kronos'), ('heracles', 3, False, 'Heracles'), ('sigurd', 2, False, 'Sigurd'), ('hoplite', 1, False, 'Hoplite')]
REASON = {'zeus': 'Not shiny', 'kronos': 'Not shiny', 'heracles': 'Not shiny', 'sigurd': 'Not shiny', 'hoplite': 'Not shiny'}
for i, (uid, t, ok, nm) in enumerate(INV):
    x = 40 + (i % 4) * 122; y = 156 + (i // 4) * 132
    if ok: s += unit_tile(x + 18, y, uid, t)
    else: s += img(f'ui/tile_{uid}_72.png', x + 18, y, 'filter:grayscale(1) brightness(.6)') + img('ic/lock.png', x + 46, y + 26)
    if uid == 'thor': s += f'<div class="t" style="left:{x + 15}px;top:{y - 3}px;width:78px;height:78px;box-shadow:0 0 0 2px var(--g4),0 0 10px 2px rgba(242,208,101,.6)"></div>'
    s += ctr(x, y + 78, 108, 14, ('Shiny ' + nm) if ok else nm, 'L ol' if ok else 'L', f'font-size:10px;text-transform:none;color:{"var(--white)" if ok else "var(--n4)"}')
    s += ctr(x, y + 94, 108, 14, 'Tradable' if ok else REASON[uid], 'L', f'font-size:9px;text-transform:none;color:{"var(--leaf3)" if ok else "var(--n4)"}')
s += ctr(36, 432, 480, 30, 'Only shiny Gods, shiny Primordials and the shiny season unit can be sold', 'L', 'font-size:9px;color:var(--n4);text-transform:none')
s += ctr(36, 468, 480, 40, 'Active listings 3 / 10 · <span style="color:var(--g3)">Pass</span>', 'L ol', 'font-size:11px;color:var(--n5);text-transform:none')
# right: price form for Shiny Thor
RX = 552
s += img(f'ui/{pnl("sr_392x456", 392, 456, fill=("3d4a90", "2a3470"))}.png', RX, 72)
s += unit_tile(RX + 20, 92, 'thor', 4)
s += txt(RX + 108, 98, 'Shiny Thor', 'L ol', 'font-size:16px;color:var(--g3);text-transform:none')
s += txt(RX + 108, 122, 'God · Storm · Striker · Lv 60 · 5★', 'L', 'font-size:10px;color:var(--n5);text-transform:none')
s += ctr(RX + 108, 140, 264, 16, 'Listing resets this unit (see next step)', 'L', 'font-size:9px;color:var(--f3,#ff9a3c);text-transform:none;justify-content:flex-start')
s += txt(RX + 20, 180, 'Your price', 'L ol', 'font-size:11px;color:var(--g3)')
s += img(f'ui/{pnl("pfield_352x40", 352, 40, studs=False, fill=("151a3c", "121633"))}.png', RX + 20, 198)
s += ctr(RX + 30, 198, 332, 40, OFF_BIG + '<span class="N ol" style="font-size:18px">1.1M</span>', '', 'justify-content:flex-start')
s += ctr(RX + 20, 242, 352, 14, 'Allowed: 788.0K – 1.2M · average 985.0K', 'L', 'font-size:9px;color:var(--n5);text-transform:none;justify-content:flex-start')
# band slider
s += f'<div class="t" style="left:{RX + 20}px;top:264px;width:352px;height:8px;background:var(--n1);border:2px solid var(--ink)"><div style="position:absolute;left:0;top:0;width:{int(352 * (110 - 49.3) / (295.5 - 49.3))}px;height:4px;background:var(--g2)"></div></div>'
s += f'<div class="t" style="left:{RX + 20 + int(352 * (110 - 49.3) / (295.5 - 49.3)) - 6}px;top:258px;width:12px;height:18px;background:var(--g3);border:2px solid var(--ink)"></div>'
rows = [('Listing fee 3% · <span style="color:var(--g3)">Pass rate</span>', '−33.0K', 'var(--n6)'), ('Sales tax 20% · <span style="color:var(--g3)">Pass rate</span>', '−220.0K', 'var(--n6)'), ('You receive if it sells', '847.0K', 'var(--g4)')]
for i, (a, b, col) in enumerate(rows):
    yy = 290 + i * 34
    s += img(f'ui/{pnl("frow_352x30", 352, 30, studs=False, fill=("1f2858", "182048") if i < 2 else ("2a1240", "1f1a2e"))}.png', RX + 20, yy)
    s += ctr(RX + 30, yy, 230, 30, a, 'L' + (' ol' if i == 2 else ''), f'font-size:10px;text-transform:none;justify-content:flex-start;color:{col}')
    s += ctr(RX + 262, yy, 100, 30, (OFF if i == 2 else '') + f'<span class="N ol" style="font-size:12px;color:{col}">{b}</span>', '', 'justify-content:flex-end')
s += ctr(RX + 20, 394, 352, 14, 'Runs 48 h · unsold items come back by mail', 'L', 'font-size:9px;color:var(--n5);text-transform:none')
s += btn('btn_green_352x46', RX + 20, 418, 352, 46, 'List for 1.1M')
s += ctr(RX + 20, 476, 352, 30, 'Selling for real money is banned', 'L', 'font-size:9px;color:var(--n4);text-transform:none')
write('38-market-sell.html', HEAD.format(t='38 Marketplace sell') + s + TAIL.format(tag='38 Marketplace · Sell: bound items locked with the reason, price inside the band, fee and tax preview (UI spec 6.18) · v1.2 · placeholder art'))

# ================================================================ 39 Reset warning (second tap)
w = img(f'ui/{pnl("warn_560x400", 560, 400, fill=("5c1414", "3d0f0f"))}.png', 200, 70)
w += ctr(200, 86, 560, 30, '⚠ Listing resets Shiny Thor', 'L ol', 'font-size:18px;color:var(--g4);text-transform:none')
w += ctr(220, 118, 520, 16, 'The buyer gets a fresh copy. You lose everything below; nothing is refunded.', 'L', 'font-size:10px;color:#f7dcc0;text-transform:none')
LOST = [('Level', 'Lv 60 → Lv 1'), ('Ascension', '5★ → 0★'), ('Evolution', 'kept (form never resets)'), ('Skill levels', 'Ult 4 · Passive 3 → 1 · 1'), ('Blessing', 'Bloodthirsty (Epic) → none')]
for i, (a, b) in enumerate(LOST):
    yy = 146 + i * 34
    w += img(f'ui/{pnl("lrow_500x30", 500, 30, studs=False, fill=("3d0f0f", "2b0a0a"))}.png', 230, yy)
    w += ctr(242, yy, 150, 30, a, 'L ol', 'font-size:11px;text-transform:none;justify-content:flex-start;color:#f7dcc0')
    w += ctr(392, yy, 326, 30, b, 'L ol', 'font-size:11px;text-transform:none;justify-content:flex-end;color:#ff9a3c')
w += ctr(230, 322, 500, 18, 'Gear (3 pieces) goes back to your inventory', 'L', 'font-size:10px;color:var(--leaf3);text-transform:none')
w += btn('btn_navy_200x48', 260, 360, 200, 48, 'Cancel') + btn('btn_red_220x48', 480, 360, 220, 48, 'Tap again to list')
w += ctr(200, 420, 560, 30, 'Listing fee 33.0K is charged when you confirm', 'L', 'font-size:9px;color:#f7dcc0;text-transform:none')
over(s, w, '39-market-sell-confirm', '39 Marketplace reset warning', '39 Marketplace · Reset warning: lists every loss, needs a second tap (GDD 9.11) · v1.2 · placeholder art', .72)

# ================================================================ 40 My listings and history
m = img('bg_page.png', 0, 0) + header('My listings', MCURS)
m += tabs(16, 72, ['Active', 'History'], 140, 0)
m += ctr(600, 72, 344, 30, 'Listings 3 / 10 (Pass) · Purchases today 2 / 20', 'L ol', 'font-size:11px;color:var(--n5);text-transform:none;justify-content:flex-end')
m += img(f'ui/{pnl("ml_928x250", 928, 250)}.png', 16, 108)
ACT = [('thor', 4, 'Shiny Thor', '1.1M', '47h left', 'No sale yet'), ('volva', 3, 'Shiny Völva', '52.0K', '20h left', 'No sale yet'),
       ('loki', 4, 'Shiny Loki', '860.0K', '2h left', 'Ending soon')]
for i, (uid, t, nm, pr, left, st) in enumerate(ACT):
    yy = 124 + i * 76
    m += img(f'ui/{pnl("arow_896x70", 896, 70, studs=False, fill=("1f2858", "182048"))}.png', 32, yy)
    m += unit_tile(44, yy + 7, uid, t, 56)
    m += ctr(112, yy, 260, 70, f'<span class="L ol" style="font-size:13px;text-transform:none;color:var(--g3)">{nm}</span><span class="L" style="font-size:9px;color:var(--n5);text-transform:none">{st}</span>', 'col', 'align-items:flex-start;gap:6px')
    m += ctr(384, yy, 180, 70, OFF + f'<span class="N ol" style="font-size:14px">{pr}</span>')
    m += ctr(572, yy, 140, 70, f'<span class="L" style="font-size:10px;color:{"#ff9a3c" if "2h" in left else "var(--n5)"};text-transform:none">⧗ {left}</span>')
    m += btn('btn_navy_180x40', 732, yy + 15, 180, 40, 'Cancel')
m += ctr(16, 360, 300, 18, 'Recent', 'L ol', 'font-size:12px;color:var(--g3);justify-content:flex-start;padding-left:16px') + ctr(600, 360, 344, 18, 'Cancelling keeps the listing fee', 'L', 'font-size:9px;color:var(--n4);text-transform:none;justify-content:flex-end')
m += img(f'ui/{pnl("mh_928x148", 928, 148)}.png', 16, 382)
HIS = [('ra', 4, 'Shiny Ra', 'Sold', '1.2M', 'You got 944.0K by mail', 'Open mail'), ('athena', 4, 'Shiny Athena', 'Expired', '2.4M', 'Returned by mail', 'Open mail'),
       ('anubis', 4, 'Shiny Anubis', 'Bought', '1.0M', 'Relist in 5 days', 'View')]
for i, (uid, t, nm, kind, pr, note, act) in enumerate(HIS):
    yy = 392 + i * 44
    col = {'Sold': 'var(--leaf3)', 'Expired': 'var(--n4)', 'Bought': '#6fb2e0'}[kind]
    m += img(f'ui/{pnl("hrow_896x40", 896, 40, studs=False, fill=("151a3c", "121633"))}.png', 32, yy)
    m += img(f'ui/{utile(uid, t, 56)}.png', 40, yy + 4, 'width:32px;height:32px')
    m += ctr(82, yy, 200, 40, nm, 'L ol', 'font-size:11px;text-transform:none;justify-content:flex-start')
    m += ctr(284, yy, 90, 40, kind, 'L ol', f'font-size:11px;text-transform:none;color:{col}')
    m += ctr(380, yy, 150, 40, OFF + f'<span class="N ol" style="font-size:12px">{pr}</span>')
    m += ctr(536, yy, 240, 40, note, 'L', 'font-size:10px;color:var(--n5);text-transform:none')
    m += btn('btn_navy_120x30', 796, yy + 5, 120, 30, act)
write('40-market-listings.html', HEAD.format(t='40 Marketplace listings') + m + TAIL.format(tag='40 Marketplace · My listings: active with Cancel, recent sold, expired and bought (UI spec 6.18) · v1.2 · placeholder art'))
print('market built')
