# 33 Summon results x100, in the x10 results style (04): world background, ribbon, tiles with names, badges.
# 10 per row, tight spacing, the list scrolls. Sort: kept units first (rarest first), then consumed copies (rarest first; fed, then released).
# python3 build_results100.py && zsh render.sh 33
import random
from build_screens import HEAD, TAIL, img, txt, ctxt, ctr, btn, write, world_strip, numfix

random.seed(7)
NAME = {'zeus': 'Zeus', 'heracles': 'Heracles', 'sphinx': 'Sphinx', 'setne': 'Setne', 'odysseus': 'Odysseus', 'sigurd': 'Sigurd',
        'enkidu': 'Enkidu', 'hoplite': 'Hoplite', 'shieldmaiden': 'Shieldmaiden', 'medjay': 'Medjay', 'priestess': 'Priestess'}
TIERN = {4: 'God', 3: 'Demigod', 2: 'Hero', 1: 'Mortal'}
TIERC = {4: 'var(--g3)', 3: 'var(--n6)', 2: 'var(--tf)', 1: 'var(--n4)'}
ESS = {1: 1, 2: 2, 3: 20, 4: 200}
pulls = [('zeus', 4, 'new'), ('heracles', 3, 'new'), ('sphinx', 3, 'fed'), ('setne', 2, 'new'), ('shieldmaiden', 1, 'shiny')]
for u in ['odysseus'] * 6 + ['sigurd'] * 5 + ['setne'] * 3 + ['enkidu'] * 4:
    pulls.append((u, 2, 'fed' if random.random() < .45 else 'rel'))
for u in ['hoplite'] * 20 + ['shieldmaiden'] * 19 + ['medjay'] * 19 + ['priestess'] * 19:
    pulls.append((u, 1, 'fed' if random.random() < .3 else 'rel'))
assert len(pulls) == 100, len(pulls)
GROUP = {'shiny': 0, 'new': 0, 'kept': 0, 'fed': 1, 'rel': 1}          # kept first, consumed after
SUB = {'shiny': 0, 'new': 1, 'kept': 2, 'fed': 0, 'rel': 1}
pulls.sort(key=lambda p: (GROUP[p[2]], -p[1], SUB[p[2]], p[0]))

s = img('bg_page.png', 0, 0) + world_strip(0, 0, 960, 540, .7)
s += img('ui/plq_ribbon_260x34.png', 350, 16) + ctr(350, 16, 260, 34, 'Summon x100', 'L ol', 'font-size:16px;color:var(--g4)')
# scrolling list: 10 per row, 56 px tiles, 92 x 84 cells
LX, LY, LW, LH, CW, CH = 20, 62, 916, 364, 92, 84
inner = ''
for i, (u, t, o) in enumerate(pulls):
    cx = (i % 10) * CW + CW // 2; y = 10 + (i // 10) * CH; x = cx - 28
    used = o in ('fed', 'rel')
    if t >= 3 and not used:
        inner += f'<div class="t" style="left:{cx - 44}px;top:{y - 16}px;width:88px;height:88px;border-radius:50%;background:radial-gradient(circle,rgba(242,208,101,.5),rgba(242,208,101,0) 70%)"></div>'
    inner += img(f'ui/tile_{u}_56.png', x, y, 'filter:grayscale(1) brightness(.55)' if used else '')
    if o == 'rel': inner += img('ui/crack_56.png', x, y)
    if o == 'shiny':
        inner += f'<div class="t" style="left:{x}px;top:{y}px;width:56px;height:56px;box-shadow:inset 0 0 0 2px #fff,0 0 8px #bfe8ff"></div>'
        for dx, dy, k in ((6, 8, 7), (42, 14, 6), (34, 40, 8), (12, 42, 5)):
            inner += f'<div class="t" style="left:{x + dx}px;top:{y + dy}px;width:{k}px;height:{k}px;background:#fff;transform:rotate(45deg)"></div>'
        inner += img('ui/shiny_mark_27.png', x - 11, y - 11)
    inner += ctxt(cx - 46, y + 58, 92, NAME[u], 'L ol', f'font-size:13px;letter-spacing:0;color:{"var(--n4)" if used else "var(--white)"}')
    if o == 'new':
        inner += f'<div class="badge3" style="left:{x + 26}px;top:{y - 6}px;width:36px;height:18px;background:var(--f2)"><span class="L" style="font-size:12px;color:var(--white)">NEW</span></div>'
    elif o == 'fed':
        inner += f'<div class="badge3" style="left:{x + 26}px;top:{y - 6}px;width:36px;height:18px;background:var(--g2)"><span class="L" style="font-size:12px;color:var(--white);display:flex;gap:2px;align-items:center;position:relative;top:1px">→ ★</span></div>'
    elif o == 'rel':
        inner += f'<div class="badge3" style="left:{x + 20}px;top:{y - 6}px;width:42px;height:18px;background:var(--ice2)"><span class="N ol" style="font-size:12px;line-height:12px;letter-spacing:0;display:block">+{ESS[t]}</span><img src="img/it/essence_trim.png" style="width:8px;height:12px;margin-left:4px;display:block"></div>'
s += f'<div class="t" style="left:{LX}px;top:{LY}px;width:{LW}px;height:{LH}px;overflow:hidden">{inner}'
s += f'<div class="t" style="left:0;top:{LH - 40}px;width:{LW}px;height:40px;background:linear-gradient(rgba(13,11,20,0),rgba(13,11,20,.85))"></div></div>'
rows = (len(pulls) + 9) // 10; th = int(LH * (LH / (rows * CH + 10)))      # scrollbar, at the top
s += f'<div class="t" style="left:942px;top:{LY}px;width:6px;height:{LH}px;background:rgba(13,11,20,.6);border:1px solid var(--n2)"></div>'
s += f'<div class="t" style="left:942px;top:{LY}px;width:6px;height:{th}px;background:var(--g3);border:1px solid var(--ink)"></div>'
fed = sum(1 for p in pulls if p[2] == 'fed'); rel = [p for p in pulls if p[2] == 'rel']; ess = sum(ESS[p[1]] for p in rel)
kept = sum(1 for p in pulls if GROUP[p[2]] == 0)
s += img('ui/row_500x34.png', 230, 434) + ctr(230, 434, 500, 34, f'Kept {kept} · Fed to Ascension: {fed} · Released: {len(rel)} → <span class="N" style="font-size:13px;color:var(--ice3)">+{ess}</span> Essence', 'L ol', 'font-size:11px;text-transform:none')
s += btn('btn_gold_200x56', 280, 476, 200, 56, 'Again x100', '10,000', dark=True) + btn('btn_navy_180x52', 500, 478, 180, 52, 'Done')
write('33-summon-results-x100.html', HEAD.format(t='33 Summon results x100') + s + TAIL.format(tag='33 x100 results · kept first · scrolls · placeholder art'))
print('ok kept', kept, 'fed', fed, 'rel', len(rel), 'ess', ess)
