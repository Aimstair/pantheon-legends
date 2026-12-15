"""Lengthen the break-up of a pro effect sheet: split a frame into its separate pieces
and fly each piece outward from the effect centre over extra frames, shrinking it to pixels.
Used by art/tools/vfx_pro/ to give PixelLab pro sheets a longer, wider dissipation."""
import math, random
import numpy as np
from PIL import Image
from scipy import ndimage

def pieces(fr, min_px=6, shard=170, seed=11, keep_small=0.35):
    """Connected pieces of a frame; big pieces are cut into irregular shards (nearest of random
    seed points inside the piece), so they scatter without square cut lines."""
    rng = np.random.default_rng(seed)
    a = np.array(fr.getchannel('A')) > 20
    rgba = np.array(fr)
    lab, n = ndimage.label(a, structure=np.ones((3, 3)))
    out = []
    for i, sl in enumerate(ndimage.find_objects(lab), 1):
        if sl is None: continue
        m = lab[sl] == i; area = int(m.sum())
        if area < min_px: continue
        if area < 20 and rng.random() > keep_small: continue   # thin out the tiny specks
        ys, xs = np.nonzero(m)
        k = max(1, area // shard)
        pick = rng.choice(len(ys), size=min(k, len(ys)), replace=False)
        sy, sx = ys[pick][:, None], xs[pick][:, None]
        # stretch distances along a random direction per piece so shards come out long, not round
        owner = np.argmin((ys[None, :] - sy) ** 2 * 1.0 + (xs[None, :] - sx) ** 2 * 2.2, axis=0)
        for j in range(len(pick)):
            sel = owner == j
            if sel.sum() < min_px * 3: continue
            py, px = ys[sel], xs[sel]
            y0, y1, x0, x1 = py.min(), py.max() + 1, px.min(), px.max() + 1
            arr = np.zeros((y1 - y0, x1 - x0, 4), np.uint8)
            arr[py - y0, px - x0] = rgba[sl][py, px]
            out.append((Image.fromarray(arr), sl[1].start + x0, sl[0].start + y0))
    return out

def disperse(fr, centre, dists, shrinks, gravity=0.0, lift=0.0, jitter=0.35, seed=1, pad=80):
    """Return len(dists) frames (each padded by pad px on every side) with fr's pieces flown out."""
    rng = random.Random(seed); cx, cy = centre
    W, H = fr.size; ps = pieces(fr)
    vel = []
    for im, x, y in ps:
        px, py = x + im.width / 2, y + im.height / 2
        ang = math.atan2(py - cy, px - cx) + rng.uniform(-jitter, jitter)
        far = math.hypot(px - cx, py - cy) / max(W, H)
        vel.append((math.cos(ang) * (0.7 + far + rng.random() * 0.6), math.sin(ang) * (0.7 + far + rng.random() * 0.6)))
    out = []
    for k, (d, s) in enumerate(zip(dists, shrinks)):
        c = Image.new('RGBA', (W + 2 * pad, H + 2 * pad), (0, 0, 0, 0))
        for (im, x, y), (vx, vy) in zip(ps, vel):
            w, h = max(1, round(im.width * s)), max(1, round(im.height * s))
            if s <= 0.12 and rng.random() < 0.5: continue
            piece = im.resize((w, h), Image.NEAREST)
            ox = x + im.width / 2 + vx * d - w / 2
            oy = y + im.height / 2 + vy * d - h / 2 + gravity * (k + 1) ** 2 - lift * (k + 1)
            c.alpha_composite(piece, (round(ox) + pad, round(oy) + pad))
        out.append(c)
    return out

def padded(fr, pad=80):
    c = Image.new('RGBA', (fr.width + 2 * pad, fr.height + 2 * pad), (0, 0, 0, 0)); c.alpha_composite(fr, (pad, pad)); return c

def over(a, b):
    c = a.copy(); c.alpha_composite(b); return c

# ---------------------------------------------------------------------------
# NOT USED (owner, 2026-12-15): the scatter must come from the generated animation itself, never
# from this tool. Kept only for reference; preview.py and the exporter play generated frames only.
MAX_MS = 1200          # at 1x: units attack every 1.3-1.6 s, so an effect must be over by ~1.2 s
MIN_AREA = 900         # px of solid pieces a frame needs before a scatter is worth adding
MASS_SHARE = 0.4       # scatter the last frame still holding at least this share of the peak frame's mass

def solid_area(fr):
    return int((np.array(fr.getchannel('A')) > 20).sum())

def auto_tail(frames, durs, centre, pad=90, lift=1.5, gravity=0.0, seed=1):
    """frames/durs: the generated sheet. Finds the last frame that still has solid pieces and
    flies them outward over extra frames, overlapping the sheet's own last frames, while keeping
    the whole effect within MAX_MS. Returns (padded frames, durations, n_added). Not applicable
    (nothing solid left, or no time left) -> the sheet is returned unchanged."""
    out = [padded(f, pad) for f in frames]; d = list(durs)
    areas = [solid_area(f) for f in frames]; need = max(MIN_AREA, MASS_SHARE * max(areas))
    src = next((i for i in range(len(frames) - 1, 0, -1) if areas[i] >= need), None)
    room = MAX_MS - sum(durs)
    if src is None or room < 160: return out, d, 0
    steps = max(2, min(5, (room + (len(frames) - 1 - src) * 80) // 80))
    dists = [10 + 16 * k + 2 * k * k for k in range(steps)]
    shr = [max(0.2, 1 - 0.16 * (k + 1)) for k in range(steps)]
    tail = disperse(frames[src], centre, dists, shr, lift=lift, gravity=gravity, seed=seed, pad=pad)
    for k, t in enumerate(tail):
        i = src + 1 + k
        if i < len(out): out[i] = over(out[i], t)          # overlap the sheet's own fade
        else: out.append(t); d.append(80 + 10 * k)
    while sum(d) > MAX_MS and len(d) > len(durs): out.pop(); d.pop()
    return out, d, len(out) - len(frames)
