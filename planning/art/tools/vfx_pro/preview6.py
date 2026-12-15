"""Battlefield previews for 6-frame pro sheets (two 3-frame halves in art/wip/vfx_pro2/sheets6/).
Generated frames only, no added scatter. Every preview uses a 3-enemy wave; multi-target attacks hit
every target they hit in the game. python3 art/tools/vfx_pro/preview6.py [ids]"""
import sys, os, json
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from PIL import Image, ImageDraw
from sheets import split
from disperse import padded
ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '../../..')); A = lambda *p: os.path.join(ROOT, *p)
W = A('art/wip/vfx_pro2'); S6 = os.path.join(W, 'sheets6')
SPEC = json.load(open(A('art/prompts/vfx_pro/basic_attacks_6f.json')))['effects']
UNIT = {'proj_kronos_sand': 'kronos', 'proj_zeus_bolt': 'zeus', 'melee_shieldmaiden': 'shieldmaiden', 'melee_heracles': 'heracles',
        'melee_perseus': 'perseus', 'melee_sigurd': 'sigurd', 'melee_valkyrie': 'valkyrie', 'melee_sphinx': 'sphinx', 'melee_enkidu': 'enkidu',
        'melee_gilgamesh': 'gilgamesh', 'evo_spartan_champion': 'hoplite_champion', 'evo_bronze_colossus': 'hoplite_colossus',
        'evo_shield_jarl': 'shieldmaiden_jarl', 'evo_einherjar_warlord': 'shieldmaiden_warlord', 'evo_heracles_ascended': 'heracles_ascended',
        'evo_great_sphinx': 'sphinx_great', 'evo_gilgamesh_king': 'gilgamesh_king', 'evo_gorgon_slayer': 'perseus_slayer',
        'evo_valkyrie_queen': 'valkyrie_queen', 'proj_setne_page': 'setne', 'proj_volva_rune': 'volva', 'proj_medjay_captain': 'medjay_captain',
        'proj_medjay_sun': 'medjay_sunblessed', 'proj_high_priestess': 'priestess_high', 'proj_oracle_orb': 'priestess_oracle', 'fx_ymir_roar': 'ymir'}
FLIGHT = {}   # effect -> flight sprite png (art/wip/vfx_pro2/proj/); filled from flight.json when present
fj = os.path.join(W, 'proj', 'flight.json')
if os.path.exists(fj): FLIGHT = json.load(open(fj))
TARGETS = {'fx_ymir_roar': [0, 1]}      # front row (the two nearer enemies); others hit one
BG = Image.open(A('assets/backgrounds/bg_othrys_a.png')).convert('RGBA')
WAVE = [('satyr_piper', (430, 286)), ('minotaur', (470, 236)), ('harpy', (610, 270))]
SPR = {n: Image.open(A('assets/enemies', 'enemy_%s.png' % n)).convert('RGBA') for n, _ in WAVE}
FA = (255, 258); CROP = (150, 14, 690, 310); PAD = 120
def pf(c, sp, f): c.alpha_composite(sp, (f[0] - sp.width // 2, f[1] - sp.height))
def white(m):
    w = Image.new('RGBA', m.size, (255, 255, 255, 255)); w.putalpha(m.getchannel('A')); return w
def scene(u, flash=()):
    c = BG.copy(); pf(c, u, FA)
    for i in sorted(range(len(WAVE)), key=lambda i: WAVE[i][1][1]):
        n, f = WAVE[i]; pf(c, white(SPR[n]) if i in flash else SPR[n], f)
    return c
def shot(c, sh, i):
    dx = sh if i % 2 else -sh; return c.crop((CROP[0] + dx, CROP[1] + sh // 2, CROP[2] + dx, CROP[3] + sh // 2))
def bbox(f): return f.getchannel('A').point(lambda v: 255 if v > 20 else 0).getbbox()
import numpy as np
def usable(f):
    """Drop empty frames and the AI's stray solid white blobs (a frame mostly made of pure white)."""
    a = np.array(f); op = a[..., 3] > 20; n = int(op.sum())
    if n < 60: return False
    wh = op & (a[..., 0] > 235) & (a[..., 1] > 235) & (a[..., 2] > 235)
    return not (wh.sum() > 0.45 * n and n > 2500)
def strip_white_blobs(f, min_area=300):
    """Remove the AI's solid pure-white discs (an artifact, not art) from break-up frames."""
    from scipy import ndimage
    a = np.array(f); wh = (a[..., 3] > 20) & (a[..., 0] > 240) & (a[..., 1] > 240) & (a[..., 2] > 240)
    lab, n = ndimage.label(wh)
    for i in range(1, n + 1):
        m = lab == i
        if m.sum() >= min_area: a[m] = 0
    return Image.fromarray(a)
def frames6(eid):
    fr = []
    three = os.path.exists(os.path.join(S6, '%s_c.png' % eid))
    for h in ('abc' if three else 'ab'):
        f, _, _ = split(os.path.join(S6, '%s_%s.png' % (eid, h)), 2 if three else 3)
        if h == ('c' if three else 'b'): f = ([] if three else [f[0]]) + [strip_white_blobs(x) for x in (f if three else f[1:])]   # scatter frames
        fr += [x for x in f if usable(x)]
    CW = max(f.width for f in fr) + 20; CH = max(f.height for f in fr)
    cells = []
    for f in fr:
        c = Image.new('RGBA', (CW, CH)); c.alpha_composite(f, ((CW - f.width) // 2, CH - f.height)); cells.append(c)
    return cells
def build(eid):
    kind = SPEC[eid]['kind']; cells = frames6(eid)
    bs = [bbox(c) for c in cells if bbox(c)]
    ux0, uy0, ux1, uy1 = min(b[0] for b in bs), min(b[1] for b in bs), max(b[2] for b in bs), max(b[3] for b in bs)
    tg = TARGETS.get(eid, [0])
    if kind == 'ground': ax, ay = (ux0 + ux1) / 2, uy1 - 2
    elif kind == 'row': ax, ay = ux0 + (ux1 - ux0) * 0.35, (uy0 + uy1) / 2
    else: ax, ay = (ux0 + ux1) / 2, (uy0 + uy1) / 2
    def anchor_pt(t):
        n, (x, y) = WAVE[t]
        if kind == 'ground': return (x, y)
        if kind == 'row': return ((WAVE[0][1][0] + WAVE[1][1][0]) / 2, (WAVE[0][1][1] + WAVE[1][1][1]) / 2 - 60)
        return (x, y - SPR[n].height // 2)
    pts = [anchor_pt(t) for t in (tg if kind != 'row' else tg[:1])]
    seq = [padded(c, PAD) for c in cells]; durs = [70, 100, 120, 110, 110, 140][:len(seq)]; shake = [1, 4, 2, 1, 0, 0][:len(seq)]
    u = Image.open(A('assets/units', 'unit_%s.png' % UNIT[eid])).convert('RGBA')
    fr = [shot(scene(u), 0, 0)]; du = [250]
    if eid.startswith('proj_') and eid in FLIGHT:
        p = Image.open(os.path.join(W, 'proj', FLIGHT[eid])).convert('RGBA'); hand = (FA[0] + 30, FA[1] - 70)
        for j in range(6):
            t = (j + 1) / 6; c = scene(u)
            for B in pts: c.alpha_composite(p, (int(hand[0] + (B[0] - hand[0]) * t - 40), int(hand[1] + (B[1] - hand[1]) * t - 32)))
            fr.append(shot(c, 0, 0)); du.append(40)
    k0 = len(fr)
    for i, (f, d, s) in enumerate(zip(seq, durs, shake)):
        c = scene(u, flash=tuple(tg) if i == 1 else ())
        for B in pts: c.alpha_composite(f, (round(B[0] - ax) - PAD, round(B[1] - ay) - PAD))
        fr.append(shot(c, s, i)); du.append(d)
    fr.append(shot(scene(u), 0, 0)); du.append(450)
    os.makedirs(os.path.join(W, 'gif'), exist_ok=True)
    q = [f.resize((f.width * 2, f.height * 2), Image.NEAREST).convert('RGB').quantize(255, method=Image.MEDIANCUT) for f in fr]
    q[0].save(os.path.join(W, 'gif', eid + '.gif'), save_all=True, append_images=q[1:], duration=du, loop=0)
    ks = fr[k0:k0 + len(seq)]; return ks + [ks[-1]] * (6 - len(ks))
if __name__ == '__main__':
    ids = sys.argv[1:] or [e for e in SPEC if os.path.exists(os.path.join(S6, e + '_b.png'))]
    rows = []
    for e in ids:
        rows.append((e, build(e))); print('built', e)
    S = Image.new('RGB', (6 * 184, len(rows) * 116), (20, 18, 30)); d = ImageDraw.Draw(S)
    for r, (e, ks) in enumerate(rows):
        for i, k in enumerate(ks): S.paste(k.convert('RGB').resize((180, 100)), (i * 184, r * 116 + 14))
        d.text((2, r * 116 + 1), e, fill=(242, 208, 101))
    S.save(os.path.join(W, 'batch6_keys.png'))
