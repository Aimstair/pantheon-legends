# 34 Item frame samples (A plinth, B medallion, C niche) with the same six rewards each.
from build_screens import HEAD, TAIL, img, txt, ctxt, ctr, write
from items import item
REW = [('it/cur_xp_scroll.png', '500', 'XP Scrolls', 'bronze'), ('it/cur_gold.png', '300K', 'Gold', 'gold'),
       ('it/cur_ore.png', '3,000', 'Ore', 'silver'), ('it/cur_divine_essence.png', '2,000', 'Essence', 'common'),
       ('ic/next32.png', '3d', '3x speed', 'gold'), ('ic/laurel32.png', '', 'Frame', 'prism')]
NAMES = {'A': 'A · Plinth: square frame, glowing niche, pedestal, amount plate',
         'B': 'B · Medallion: round notched coin, laurels, amount tab',
         'C': 'C · Temple niche: arched card, light rays, pilasters, amount base'}
s = '<div class="t" style="left:0;top:0;width:960px;height:540px;background:radial-gradient(ellipse at 50% 40%,#2a2450,#0d0b14 75%)"></div>'
s += ctxt(0, 14, 960, 'Reward item frames: pick one', 'L ol', 'font-size:20px;color:var(--g3)')
for j, st in enumerate('ABC'):
    y0 = 58 + j * 160
    s += txt(40, y0, NAMES[st], 'L ol', 'font-size:14px;color:var(--g4);text-transform:none')
    for i, (ic, n, nm, r) in enumerate(REW):
        x = 60 + i * 140; w = 60 if st == 'C' else 64
        s += item(st, x + (64 - w) // 2, y0 + 26, ic, n, nm, r)
write('34-item-frame-samples.html', HEAD.format(t='34 Item frame samples') + s + TAIL.format(tag='34 Item frame samples A / B / C · rarity: common, bronze, silver, gold, prismatic'))
print('ok')
