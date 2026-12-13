# 32 Summon reveal, one by one (no Summon Skip). Dark stage, one tier-framed card per pull; tap for the next.
# python3 build_reveal.py  -> 32-summon-reveal.html (+ _rv_*.html states for the animated preview)
from make_ui import frame, hx
from build_screens import HEAD, TAIL, img, txt, ctxt, ctr, write, stars

GREY = [hx(c) for c in ('1f1a2e', '3a3350', '5c5470', '847c96', 'b3abc0')]
BRONZE = [hx(c) for c in ('3d2219', '8f5527', 'c4823e', 'e8b58c', 'f7dcc0')]
SILVER = [hx(c) for c in ('3a3350', '847c96', 'b3abc0', 'dcd6e4', 'ffffff')]
GOLD = [hx(c) for c in ('5e3d0f', '9a6a1c', 'd4a02a', 'f2d065', 'fff2b3')]
TIER = {1: ('Mortal', GREY, '#847c96'), 2: ('Hero', BRONZE, '#c4823e'), 3: ('Demigod', SILVER, '#dcd6e4'), 4: ('God', GOLD, '#f2d065')}
FW, FH, FX, FY = 300, 372, 330, 74
for t, (_, rim, _) in TIER.items():
    frame(f'rv_frame_t{t}', FW, FH, fill=('1a1630', '120f22'), rim=rim)
frame('rv_plate', 260, 74, fill=('2a2238', '211a2e'), rim=BRONZE, studs=False)

def screen(unit, name, t, idx, total, new=False, shiny=False, pass_owned=False, outcome=None, ess=0):
    """outcome: None (kept), 'fed' (copy fed to Ascension) or 'rel' (copy released to Essence).
    A consumed copy's card turns grey; released copies also crack and shed Essence shards; a stamp says what happened."""
    tier, rim, glow = TIER[t]
    used = outcome in ('fed', 'rel')
    s = ('<div class="t" style="left:0;top:0;width:960px;height:540px;background:'
         f'radial-gradient(ellipse 360px 300px at 480px 250px,{"#5c547022" if used else glow + "33"},#0d0b14 70%)"></div>')
    s += img('ui/plq_120x24.png', 420, 30) + ctr(420, 30, 120, 24, f'{idx} / {total}', 'N ol', 'font-size:15px;color:var(--g4)')
    c = img(f'ui/rv_frame_t{t}.png', FX, FY)
    c += (f'<div class="t" style="left:{FX + 4}px;top:{FY + 4}px;width:{FW - 8}px;height:{FH - 8}px;'
          f'background:radial-gradient(circle at 50% 38%,{glow}55,{glow}00 62%)"></div>')
    c += img(f'u/{unit}.png', FX + (FW - 256) // 2, FY + 2, 'width:256px')
    if shiny:
        for (dx, dy, k) in ((40, 60, 10), (250, 90, 8), (70, 190, 7), (232, 200, 10), (150, 40, 6)):
            c += f'<div class="t" style="left:{FX + dx}px;top:{FY + dy}px;width:{k}px;height:{k}px;background:#fff;transform:rotate(45deg);box-shadow:0 0 6px #bfe8ff"></div>'
    px, py = FX + 20, FY + FH - 74 - 20
    c += img('ui/rv_plate.png', px, py)
    c += ctr(px, py + 8, 260, 30, name, 'L ol', 'font-size:20px;color:var(--white)')
    c += ctr(px, py + 40, 260, 24, f'<span style="color:{glow}">{tier}{" · Shiny" if shiny else ""}</span>', 'L ol', 'font-size:14px')
    sx = FX + FW // 2 - (5 * 20 - 4) // 2
    c += ''.join(img(f'ui/star_{"on" if i < t else "off"}.png', sx + i * 20, py - 26, 'width:16px') for i in range(5))
    if used:   # the consumed copy goes grey
        s += f'<div class="t" style="left:0;top:0;width:960px;height:540px;filter:grayscale(1) brightness(.62)">{c}</div>'
    else:
        s += c
    if outcome == 'rel':
        s += img('ui/crack_card.png', FX, FY)
        for dx, dy, k in ((60, 40, 8), (230, 70, 10), (196, 20, 6), (92, 110, 7), (262, 150, 6), (36, 170, 9)):
            s += f'<div class="t" style="left:{FX + dx}px;top:{FY + dy - 30}px;width:{k}px;height:{k}px;background:#bfe8ff;border:2px solid #3a6f9e;transform:rotate(45deg);opacity:.9"></div>'
    if used:   # stamp across the card
        col, edge, ink = ('#6fb2e0', '#bfe8ff', '#0d0b14') if outcome == 'rel' else ('#d4a02a', '#fff2b3', '#0d0b14')
        icon = 'it/cur_divine_essence' if outcome == 'rel' else 'ic/star'
        head = 'Released' if outcome == 'rel' else 'Fed to Ascension'
        sub = f'+<span class="N" style="font-size:16px;line-height:0">{ess}</span> Essence' if outcome == 'rel' else f'{name} ★ up'
        s += (f'<div class="t" style="left:{FX + 10}px;top:{FY + 128}px;width:{FW - 20}px;height:70px;transform:rotate(-8deg);'
              f'background:{col}e6;border:3px solid {ink};box-shadow:inset 0 0 0 2px {edge};display:flex;flex-direction:column;align-items:center;justify-content:center;gap:4px">'
              f'<div class="L ol" style="font-size:22px;display:flex;align-items:center;gap:8px"><img src="img/{icon}.png" style="width:20px">{head}</div>'
              f'<div class="L ol" style="font-size:15px;text-transform:none">{sub}</div></div>')
    if shiny:   # shiny mark on the card frame's top-left corner
        s += img('ui/shiny_mark_35.png', FX - 12, FY - 12)
    if new:
        s += '<div class="badge3" style="left:574px;top:62px;width:52px;height:24px;background:var(--f2)"><span class="L" style="font-size:14px;color:var(--white)">NEW</span></div>'
    s += ctxt(330, 470, 300, 'Tap for next', 'L ol', 'font-size:15px;color:var(--n5)')
    if not pass_owned:   # Summon Skip is a season pass perk: shown, locked
        s += img('ui/btn_stone_150x46.png', 790, 20) + ctr(790, 20, 150, 43, '<img src="img/ic/lock.png" style="width:14px;margin-right:6px">Skip · Pass', 'L ol', 'font-size:14px;color:var(--n6)')
    return s

if __name__ == '__main__':
    write('32-summon-reveal.html', HEAD.format(t='32 Summon reveal') + screen('sigurd', 'Sigurd', 2, 4, 10, new=True)
          + TAIL.format(tag='32 Summon reveal, one by one (no Summon Skip) · placeholder art'))
    states = [('hoplite', 'Spartan Hoplite', 1, 1, False, False, 'fed', 0), ('odysseus', 'Odysseus', 2, 2, True, False, None, 0),
              ('medjay', 'Medjay Archer', 1, 3, False, False, 'rel', 1), ('heracles', 'Heracles', 3, 5, True, False, None, 0),
              ('shieldmaiden', 'Shieldmaiden', 1, 6, False, True, None, 0)]
    for unit, name, t, i, new, sh, oc, e in states:
        write(f'_rv_{i:02d}.html', HEAD.format(t='rv') + screen(unit, name, t, i, 10, new=new, shiny=sh, outcome=oc, ess=e) + '</div></body></html>')
    print('ok')
