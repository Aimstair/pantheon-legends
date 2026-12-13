# 35 Shop (redesign) and 08 Newcomer's Offer popup over it. Reward tiles use the item frame style ITEM_STYLE (items.py).
import sys
from make_ui import frame, GOLD
from build_screens import HEAD, TAIL, img, txt, ctxt, ctr, btn, write, header, STD_CURS
from items import item
ITEM_STYLE = sys.argv[1] if len(sys.argv) > 1 else 'A'
VIOLET = [(42, 18, 64, 255), (82, 32, 110, 255), (138, 63, 176, 255), (201, 140, 232, 255), (242, 217, 255, 255)]
frame('shop_feat', 580, 400, fill=('2a1a44', '1b1230'), key=True)
frame('shop_card', 332, 124, fill=('1f2550', '171b3d'))
frame('offer_modal', 620, 420, fill=('231a3e', '17112b'), key=True)
OFFER = [('it/cur_xp_scroll.png', '500', 'XP Scrolls', 'bronze'), ('it/cur_gold.png', '300K', 'Gold', 'gold'),
         ('it/cur_ore.png', '3,000', 'Ore', 'silver'), ('ic/next32.png', '3d', '3x speed', 'gold'), ('ic/laurel32.png', 'x1', 'Laurel frame', 'prism')]

def god_fan(cx, top, big=96):
    s = f'<div class="t" style="left:{cx - 110}px;top:{top - 30}px;width:220px;height:200px;background:radial-gradient(circle,rgba(242,208,101,.45),rgba(242,208,101,0) 65%)"></div>'
    s += img('ui/tile_ra_72.png', cx - 104, top + 26, 'transform:rotate(-10deg);filter:brightness(.8)')
    s += img('ui/tile_thor_72.png', cx + 32, top + 26, 'transform:rotate(10deg);filter:brightness(.8)')
    s += img('ui/tile_zeus_72.png', cx - big // 2, top, f'width:{big}px;height:{big}px')
    s += f'<div class="badge3" style="left:{cx + big // 2 - 22}px;top:{top - 8}px;width:30px;height:24px;background:var(--g2)"><span class="L ol" style="font-size:16px">?</span></div>'
    return s

TABS = ['Offers', 'Offerings', 'Passes', 'Skins', 'Ichor']

def tabs(on):
    p = img('bg_page.png', 0, 0) + header('Shop', STD_CURS)
    for i, lbl in enumerate(TABS):
        p += img(f'ui/tab_{"on" if i == on else "off"}_110x30.png', 16 + i * 114, 74) + ctr(16 + i * 114, 74, 110, 30, lbl, 'L' + ('' if i == on else ' ol'), 'font-size:12px;' + ('color:var(--ink)' if i == on else ''))
    return p

frame('pack_card', 456, 180, fill=('1f2550', '171b3d'))
PACKS = [('20,000', '200', None, '$0.99'), ('110,000', '1,100', '+10%', '$4.99'), ('240,000', '2,400', '+20%', '$9.99'), ('500,000', '5,000', '+25%', '$19.99')]

def offerings_tab():
    p = tabs(1)
    for i, (n, summ, bonus, price) in enumerate(PACKS):
        cx, cy = 16 + (i % 2) * 472, 116 + (i // 2) * 192
        p += img('ui/pack_card.png', cx, cy)
        glow = 70 + i * 14
        p += f'<div class="t" style="left:{cx + 16}px;top:{cy + 16}px;width:150px;height:140px;background:radial-gradient(circle,rgba(242,208,101,.{30 + i * 8}),rgba(242,208,101,0) 68%)"></div>'
        for k in range(min(i + 1, 4)):
            p += img('it/cur_offerings.png', cx + 54 + (k % 2) * 30 - (12 if i else 0), cy + 40 + (k // 2) * 26 - (k % 2) * 8, f'width:{glow // 2 + 16}px;height:{glow // 2 + 16}px')
        p += ctr(cx + 176, cy + 34, 260, 30, f'<img class="cur" src="img/it/cur_offerings.png"> {n}', 'N', 'font-size:26px;color:var(--g4);justify-content:flex-start')
        p += ctr(cx + 176, cy + 68, 260, 18, f'Offerings · {summ} summons', 'L', 'font-size:13px;color:var(--n5);text-transform:none;justify-content:flex-start')
        if bonus:
            p += img('ui/ttl_380x46_e0502a.png', cx + 352, cy - 8, 'width:96px;height:30px') + ctr(cx + 352, cy - 8, 96, 28, f'{bonus} bonus', 'L ol', 'font-size:12px;color:var(--g4)')
        p += btn('btn_gold_160x50', cx + 276, cy + 114, 160, 50, price, None, dark=True)
    p += ctr(16, 500, 928, 18, 'Summon rates are shown on the Summon screen · bought Offerings don\'t count toward the daily farming cap', 'L', 'font-size:12px;color:var(--n5);text-transform:none')
    return p

def shop():
    p = tabs(0)
    # featured: Newcomer's Offer with its real contents
    X, Y = 16, 116
    p += img('ui/shop_feat.png', X, Y)
    p += img('ui/ttl_380x46_e0502a.png', X + 100, Y - 10) + ctr(X + 100, Y - 10, 380, 43, "Newcomer's Offer", 'L ol', 'font-size:18px;color:var(--g4)')
    p += ctr(X, Y + 44, 580, 20, 'Ends in <span class="N" style="font-size:14px;color:var(--f3);margin:0 4px">71:58</span> · once per account', 'L ol', 'font-size:13px;text-transform:none')
    p += god_fan(X + 140, Y + 96)
    p += ctr(X + 40, Y + 214, 200, 18, 'God of your choice', 'L ol', 'font-size:14px;color:var(--g3);text-transform:none')
    p += ctr(X + 40, Y + 234, 200, 16, 'pick 1 of 8', 'L', 'font-size:12px;color:var(--n5);text-transform:none')
    for i, (ic, n, nm, r) in enumerate(OFFER):
        col, row = i % 3, i // 3
        p += item(ITEM_STYLE, X + 268 + col * 100 + (2 if ITEM_STYLE == 'C' else 0), Y + 84 + row * 110, ic, n, nm, r)
    p += btn('btn_gold_220x60', X + 180, Y + 306, 220, 60, 'Buy', '$1.99', dark=True)
    # right column
    cards = [('Supporter Pack', 'Founder frame · title · Ichor', '', '$2.99', 'ic/laurel32.png', 'prism'),
             ('Ad-Free Pass', 'Ad rewards claimed for you', '', '$4.99', 'ic/chest.png', 'gold'),
             ('Pilgrimage Pass', '3x speed · Summon Skip · shiny unit', '38d left', '$4.99', 'it/ui_pass.png', 'gold')]
    for i, (t, sub, tm, price, ic, r) in enumerate(cards):
        cx, cy = 612, 116 + i * 132
        p += img('ui/shop_card.png', cx, cy)
        p += item(ITEM_STYLE, cx + 14, cy + (30 if ITEM_STYLE == 'C' else 30) - (6 if ITEM_STYLE == 'C' else 0), ic, '', '', r) if ITEM_STYLE != 'B' else item('B', cx + 14, cy + 30, ic, '', '', r)
        p += txt(cx + 92, cy + 22, t, 'L ol', 'font-size:16px;color:var(--g3)')
        p += txt(cx + 92, cy + 46, sub, 'L', 'font-size:12px;color:var(--n5);text-transform:none;width:226px')
        if tm: p += txt(cx + 92, cy + 66, f'<span class="N" style="font-size:13px;color:var(--f3)">{tm.split("d")[0]}</span>d left', 'L ol', 'font-size:12px;color:var(--f3)')
        p += btn('btn_gold_120x40', cx + 196, cy + 74, 120, 40, price, None, dark=True)
    return p

def offer_popup():
    p = shop() + '<div class="t" style="left:0;top:0;width:960px;height:540px;background:rgba(13,11,20,.72)"></div>'
    X, Y = 170, 86
    p += img('ui/offer_modal.png', X, Y)
    p += img('ui/ttl_380x46_e0502a.png', X + 120, Y - 14) + ctr(X + 120, Y - 14, 380, 43, "Newcomer's Offer", 'L ol', 'font-size:18px;color:var(--g4)')
    p += img('ui/coin_back.png', X + 572, Y + 14, 'width:32px')
    p += ctr(X, Y + 42, 620, 20, 'Ends in <span class="N" style="font-size:15px;color:var(--f3);margin:0 4px">71:58</span> · once per account · never returns', 'L ol', 'font-size:13px;text-transform:none')
    p += god_fan(X + 150, Y + 110, 104)
    p += ctr(X + 50, Y + 236, 200, 18, 'God of your choice', 'L ol', 'font-size:15px;color:var(--g3);text-transform:none')
    p += ctr(X + 50, Y + 256, 200, 16, 'pick 1 of 8 · never shiny', 'L', 'font-size:12px;color:var(--n5);text-transform:none')
    for i, (ic, n, nm, r) in enumerate(OFFER):
        col, row = i % 3, i // 3
        p += item(ITEM_STYLE, X + 296 + col * 104, Y + 92 + row * 112, ic, n, nm, r)
    p += btn('btn_gold_220x60', X + 200, Y + 312, 220, 60, 'Buy', '$1.99', dark=True)
    p += ctr(X, Y + 378, 620, 18, 'Later', 'L ol', 'font-size:14px;color:var(--n5)')
    return p

write('35-shop.html', HEAD.format(t='35 Shop') + shop() + TAIL.format(tag=f'35 Shop · Offers tab · item style {ITEM_STYLE} · placeholder art'))
write('08-shop-offer.html', HEAD.format(t='08 Shop and offer') + offer_popup() + TAIL.format(tag=f"08 Newcomer's Offer popup ($1.99, GDD §10) · item style {ITEM_STYLE} · placeholder art"))
write('41-shop-offerings.html', HEAD.format(t='41 Shop Offerings') + offerings_tab() + TAIL.format(tag='41 Shop · Offerings tab · 4 cash packs (GDD §10) · placeholder art'))
print('ok', ITEM_STYLE)
