"""Battlefield preview GIFs for pro attack sheets (4 frames + automatic end scatter).
python3 art/tools/vfx_pro/preview.py [effect ids]"""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from PIL import Image
from sheets import split
from disperse import padded
ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '../../..')); A = lambda *p: os.path.join(ROOT, *p)
W = A('art/wip/vfx_pro2')
# effect: (unit sprite, kind, flight candidate)   kind: ground = sits on the target's feet, body = centred on the body
FX = {'melee_apep': ('apep', 'ground', None), 'melee_athena': ('athena', 'body', None), 'melee_marduk': ('marduk', 'ground', None),
      'melee_hoplite': ('hoplite', 'body', None), 'melee_shieldmaiden': ('shieldmaiden', 'body', None),
      'proj_kronos_sand': ('kronos', 'body', 0), 'proj_loki_dagger': ('loki', 'body', 1), 'proj_zeus_bolt': ('zeus', 'body', 2),
      'proj_anubis_claw': ('anubis', 'body', 3), 'proj_tiamat_serpent': ('tiamat', 'body', 4), 'proj_ishtar_star': ('ishtar', 'body', 5),
      'proj_arrow': ('odysseus', 'body', 7), 'proj_priestess_drop': ('priestess', 'body', 14)}
BG = Image.open(A('assets/backgrounds/bg_othrys_a.png')).convert('RGBA')
MINO = Image.open(A('assets/enemies/enemy_minotaur.png')).convert('RGBA')
FE = (502, 266); FA = (255, 258); CROP = (150, 14, 690, 310); PAD = 90; HIT = (FE[0], FE[1] - 62)
def pf(c, sp, f): c.alpha_composite(sp, (f[0] - sp.width // 2, f[1] - sp.height))
def white(m):
    w = Image.new('RGBA', m.size, (255, 255, 255, 255)); w.putalpha(m.getchannel('A')); return w
def scene(u, flash=False):
    c = BG.copy(); pf(c, u, FA); pf(c, white(MINO) if flash else MINO, FE); return c
def shot(c, sh, i):
    dx = sh if i % 2 else -sh; return c.crop((CROP[0] + dx, CROP[1] + sh // 2, CROP[2] + dx, CROP[3] + sh // 2))
def bbox(f): return f.getchannel('A').point(lambda v: 255 if v > 20 else 0).getbbox()

def build(eid):
    unit, kind, cand = FX[eid]
    frames, _, _ = split(os.path.join(W, 'sheets', eid + '.png'), 4)
    CW = max(f.width for f in frames) + 20; CH = frames[0].height
    cells = []
    for f in frames:   # put every frame on one common cell, keeping each frame's own placement
        c = Image.new('RGBA', (CW, CH)); c.alpha_composite(f, ((CW - f.width) // 2, 0)); cells.append(c)
    boxes = [bbox(c) for c in cells if bbox(c)]
    ux0, uy0 = min(b[0] for b in boxes), min(b[1] for b in boxes); ux1, uy1 = max(b[2] for b in boxes), max(b[3] for b in boxes)
    if kind == 'ground': ax, ay = (ux0 + ux1) / 2, uy1 - 2; target = FE
    else: ax, ay = (ux0 + ux1) / 2, (uy0 + uy1) / 2; target = HIT
    seq, durs, added = [padded(c, PAD) for c in cells], [70, 110, 130, 150], 0   # generated frames only (owner: no added scatter)
    shake = [1, 4, 2, 0] + [0] * added
    u = Image.open(A('assets/units', 'unit_%s.png' % unit)).convert('RGBA')
    fr = [shot(scene(u), 0, 0)]; du = [250]
    if cand is not None:   # fly the projectile from the hand to the target
        p = Image.open(os.path.join(W, 'proj', 'cand_%02d.png' % cand)).convert('RGBA')
        hand = (FA[0] + 30, FA[1] - 70)
        for j in range(6):
            t = (j + 1) / 6; c = scene(u)
            c.alpha_composite(p, (int(hand[0] + (HIT[0] - hand[0]) * t - 40), int(hand[1] + (HIT[1] - hand[1]) * t - 32)))
            fr.append(shot(c, 0, 0)); du.append(40)
    k0 = len(fr)
    for i, (f, d, s) in enumerate(zip(seq, durs, shake)):
        c = scene(u, flash=(i == 1)); c.alpha_composite(f, (round(target[0] - ax) - PAD, round(target[1] - ay) - PAD))
        fr.append(shot(c, s, i)); du.append(d)
    fr.append(shot(scene(u), 0, 0)); du.append(450)
    out = os.path.join(W, 'gif'); os.makedirs(out, exist_ok=True)
    q = [f.resize((f.width * 2, f.height * 2), Image.NEAREST).convert('RGB').quantize(255, method=Image.MEDIANCUT) for f in fr]
    q[0].save(os.path.join(out, eid + '.gif'), save_all=True, append_images=q[1:], duration=du, loop=0)
    return [fr[k0 + i] for i in (0, 1, 2, 4)], sum(durs) + (240 if cand is not None else 0)

if __name__ == '__main__':
    ids = sys.argv[1:] or list(FX)
    rows = []
    for e in ids:
        keys, ms = build(e); rows.append((e, keys)); print(e, ms, 'ms')
    from PIL import ImageDraw
    S = Image.new('RGB', (4 * 274, len(rows) * 164), (20, 18, 30)); d = ImageDraw.Draw(S)
    for r, (e, keys) in enumerate(rows):
        for i, k in enumerate(keys): S.paste(k.convert('RGB').resize((270, 148)), (i * 274, r * 164 + 14))
        d.text((2, r * 164 + 1), e, fill=(242, 208, 101))
    S.save(os.path.join(W, 'batch_keys.png'))
