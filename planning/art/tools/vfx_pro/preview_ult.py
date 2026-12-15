"""Battlefield previews for area ultimates: focus dim + caster flash, the field effect across the whole
enemy side, then the impact on every enemy hit, one after another. Generated frames only.
python3 art/tools/vfx_pro/preview_ult.py ult_solar_flare ult_star_rain"""
import sys, os, json
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from PIL import Image, ImageEnhance
from sheets import split
from preview6 import usable, strip_white_blobs
ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '../../..')); A = lambda *p: os.path.join(ROOT, *p)
W = A('art/wip/vfx_pro2'); U = os.path.join(W, 'ult')
SPEC = json.load(open(A('art/prompts/vfx_pro/ultimates.json')))['ults']
BG = Image.open(A('assets/backgrounds/bg_othrys_a.png')).convert('RGBA')
WAVE = [('satyr_piper', (432, 290)), ('minotaur', (476, 238)), ('cyclops', (566, 292)), ('harpy', (618, 244))]
SPR = {n: Image.open(A('assets/enemies', 'enemy_%s.png' % n)).convert('RGBA') for n, _ in WAVE}
FA = (255, 258); CROP = (150, 14, 690, 310)
def pf(c, sp, f): c.alpha_composite(sp, (f[0] - sp.width // 2, f[1] - sp.height))
def white(m):
    w = Image.new('RGBA', m.size, (255, 255, 255, 255)); w.putalpha(m.getchannel('A')); return w
def scene(u, flash=(), dim=0.0, caster_flash=False):
    c = ImageEnhance.Brightness(BG).enhance(1 - dim) if dim else BG.copy()
    pf(c, white(u) if caster_flash else u, FA)
    for i in sorted(range(len(WAVE)), key=lambda i: WAVE[i][1][1]):
        n, f = WAVE[i]; pf(c, white(SPR[n]) if i in flash else SPR[n], f)
    return c
def shot(c, sh, i):
    dx = sh if i % 2 else -sh; return c.crop((CROP[0] + dx, CROP[1] + sh // 2, CROP[2] + dx, CROP[3] + sh // 2))
def bbox(f): return f.getchannel('A').point(lambda v: 255 if v > 20 else 0).getbbox()
def cells(paths, n):
    fr = []
    for k, p in enumerate(paths):
        f, _, _ = split(p, n)
        if k == len(paths) - 1: f = f[:-1] + [strip_white_blobs(f[-1])]   # last frame: drop the AI's solid white disc
        fr += [x for x in f if usable(x)]
    return pad_cells(fr)
def pad_cells(fr):
    CW = max(f.width for f in fr); CH = max(f.height for f in fr); out = []
    for f in fr:
        c = Image.new('RGBA', (CW, CH)); c.alpha_composite(f, ((CW - f.width) // 2, CH - f.height)); out.append(c)
    return out
def ult_frames(uid):
    """(field frames, per-target impact frames), generated frames only, as the previews and the export use them."""
    two = [p for p in (os.path.join(U, '%s_f2%s.png' % (uid, k)) for k in 'abc') if os.path.exists(p) and os.path.getsize(p)]
    if len(two) >= 2: F = cells(two, 2)      # a rejected last sheet may be missing: the impacts then carry the break-up
    else: F = cells([os.path.join(U, uid + '_field_a.png'), os.path.join(U, uid + '_field_b.png')], 3)
    b0, b1 = bbox(F[0]), bbox(F[1])
    if b0 and b1 and b0[1] > b1[1]:                      # opening frame starts where the next one's top is (sun in the sky)
        c = Image.new('RGBA', F[0].size); c.alpha_composite(F[0].crop((0, b0[1] - b1[1], F[0].width, F[0].height)), (0, 0)); F[0] = c
    I = cells([os.path.join(U, uid + '_impact.png')], 4)
    return F, I
def build(uid):
    u = Image.open(A('assets/units', 'unit_%s.png' % SPEC[uid]['unit'])).convert('RGBA')
    F, I = ult_frames(uid)
    fb = [bbox(c) for c in F if bbox(c)]; fx0, fy1 = min(b[0] for b in fb), max(b[3] for b in fb); fx1 = max(b[2] for b in fb)
    ex = (min(p[0] for _, p in WAVE) + max(p[0] for _, p in WAVE)) / 2; gy = max(p[1] for _, p in WAVE) + 6
    fpos = (round(ex - (fx0 + fx1) / 2), round(gy - fy1))
    ib = [bbox(c) for c in I if bbox(c)]; icx = (min(b[0] for b in ib) + max(b[2] for b in ib)) / 2; icy = (min(b[1] for b in ib) + max(b[3] for b in ib)) / 2
    def body(i):
        n, (x, y) = WAVE[i]; return (x, y - SPR[n].height // 2)
    fr = [shot(scene(u), 0, 0)]; du = [250]
    for k, dm in enumerate((0.12, 0.3)):                      # tap: caster flashes, screen dims
        fr.append(shot(scene(u, dim=dm, caster_flash=(k == 0)), 0, 0)); du.append(90)
    START = 2; STAG = 1                                       # impacts start on field frame 3, one enemy per frame
    tg = SPEC[uid].get('targets', 'all')
    hit = {'all': range(len(WAVE)), 'front_row': [0, 2], 'random3': [0, 2, 3]}[tg]   # front row = the two lower enemies
    order = sorted(hit, key=lambda i: WAVE[i][1][0])
    n = max(len(F), START + STAG * (len(WAVE) - 1) + len(I))
    fdur = [90, 100, 120, 120, 110, 140]
    for t in range(n):
        flash = tuple(i for k, i in enumerate(order) if t - START - k * STAG == 0)
        dim = 0.3 if t < len(F) - 1 else 0.15
        c = scene(u, flash=flash, dim=dim)
        if t < len(F): c.alpha_composite(F[t], fpos)
        sh = 4 if t in (2, 3) else (2 if t == 4 else 0)
        for k, i in enumerate(order):
            j = t - START - k * STAG
            if 0 <= j < len(I):
                B = body(i); c.alpha_composite(I[j], (round(B[0] - icx), round(B[1] - icy)))
        fr.append(shot(c, sh, t)); du.append(fdur[t] if t < len(fdur) else 100)
    fr.append(shot(scene(u), 0, 0)); du.append(500)
    os.makedirs(os.path.join(W, 'gif'), exist_ok=True)
    q = [f.resize((f.width * 2, f.height * 2), Image.NEAREST).convert('RGB').quantize(255, method=Image.MEDIANCUT) for f in fr]
    q[0].save(os.path.join(W, 'gif', uid + '.gif'), save_all=True, append_images=q[1:], duration=du, loop=0)
    return fr
if __name__ == '__main__':
    for uid in sys.argv[1:]:
        fr = build(uid); k = [3, 5, 6, 8, 10]
        S = Image.new('RGB', (len(k) * 544, 300))
        for i, x in enumerate(k): S.paste(fr[min(x, len(fr) - 2)].convert('RGB'), (i * 544, 0))
        S.save(os.path.join(W, uid + '_keys.png')); print(uid, len(fr), 'frames', sum(1 for _ in fr))
