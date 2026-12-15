"""Preview an attack against a full enemy wave (front and back row), playing the hit on every target.
python3 art/tools/vfx_pro/preview_group.py proj_tiamat_serpent"""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from PIL import Image
from preview import FX, W, A, BG, FA, CROP, PAD, pf, white, shot, bbox
from sheets import split
from disperse import padded
# enemy wave: front row nearer the heroes, back row further right (feet positions)
WAVE = [('satyr_piper', (430, 286)), ('minotaur', (530, 246)), ('harpy', (620, 292))]
TARGETS = {'proj_tiamat_serpent': [0, 2]}          # random_n with n = 2 (data/units.json)
SPR = {n: Image.open(A('assets/enemies', 'enemy_%s.png' % n)).convert('RGBA') for n, _ in WAVE}
def body(i):
    n, (x, y) = WAVE[i]; return (x, y - SPR[n].height // 2)
def scene(u, flash=()):
    c = BG.copy(); pf(c, u, FA)
    for i in sorted(range(len(WAVE)), key=lambda i: WAVE[i][1][1]):
        n, f = WAVE[i]; pf(c, white(SPR[n]) if i in flash else SPR[n], f)
    return c
def build(eid):
    unit, kind, cand = FX[eid]; tg = TARGETS[eid]
    frames, _, _ = split(os.path.join(W, 'sheets', eid + '.png'), 4)
    CW = max(f.width for f in frames) + 20; cells = []
    for f in frames:
        c = Image.new('RGBA', (CW, f.height)); c.alpha_composite(f, ((CW - f.width) // 2, 0)); cells.append(c)
    bs = [bbox(c) for c in cells if bbox(c)]
    ax = (min(b[0] for b in bs) + max(b[2] for b in bs)) / 2; ay = (min(b[1] for b in bs) + max(b[3] for b in bs)) / 2
    seq, durs, added = [padded(c, PAD) for c in cells], [70, 110, 130, 150], 0   # generated frames only (owner: no added scatter)
    shake = [1, 4, 2, 0] + [0] * added
    u = Image.open(A('assets/units', 'unit_%s.png' % unit)).convert('RGBA')
    p = Image.open(os.path.join(W, 'proj', 'cand_%02d.png' % cand)).convert('RGBA')
    hand = (FA[0] + 30, FA[1] - 70); STAG = 1   # second target is hit one frame later
    fr = [shot(scene(u), 0, 0)]; du = [250]
    for j in range(6 + STAG):
        c = scene(u)
        for k, t in enumerate(tg):
            jj = j - k * STAG
            if 0 <= jj < 6:
                s = (jj + 1) / 6; B = body(t)
                c.alpha_composite(p, (int(hand[0] + (B[0] - hand[0]) * s - 40), int(hand[1] + (B[1] - hand[1]) * s - 32)))
        fr.append(shot(c, 0, 0)); du.append(40)
    n = len(seq) + STAG * (len(tg) - 1)
    for i in range(n):
        flash = tuple(t for k, t in enumerate(tg) if i - k * STAG == 1)
        c = scene(u, flash); sh = 0
        for k, t in enumerate(tg):
            ii = i - k * STAG
            if 0 <= ii < len(seq):
                B = body(t); c.alpha_composite(seq[ii], (round(B[0] - ax) - PAD, round(B[1] - ay) - PAD)); sh = max(sh, shake[ii])
        fr.append(shot(c, sh, i)); du.append(durs[min(i, len(durs) - 1)])
    fr.append(shot(scene(u), 0, 0)); du.append(450)
    q = [f.resize((f.width * 2, f.height * 2), Image.NEAREST).convert('RGB').quantize(255, method=Image.MEDIANCUT) for f in fr]
    q[0].save(os.path.join(W, 'gif', eid + '_group.gif'), save_all=True, append_images=q[1:], duration=du, loop=0)
    return fr
if __name__ == '__main__':
    for e in sys.argv[1:]:
        fr = build(e)
        S = Image.new('RGB', (4 * 544, 300))
        for i, k in enumerate((4, 8, 9, 11)): S.paste(fr[k].convert('RGB'), (i * 544, 0))
        S.save(os.path.join(W, e + '_group_keys.png')); print(e, len(fr), 'frames')
