"""Pro-sheet helpers: download, split into frames at the emptiest gaps, and flag cut-off frames."""
import urllib.request, json, os
import numpy as np
from PIL import Image
JOBS = {  # effect id -> PixelLab job id of its 4-frame sheet
 'proj_kronos_sand':'9ffbcc9e-6adf-47fd-9451-95e75372474f', 'melee_apep':'94946af1-4e53-4d9d-9095-93f98d2eb6f8',
 'proj_tiamat_serpent':'42d368e7-ae11-487e-96a8-cd98a5621df7', 'melee_athena':'c8b095be-1034-434e-b04d-45fa3511673c',
 'proj_zeus_bolt':'b6ccf97f-627f-434a-ab8c-9bd5cff26fc4', 'proj_loki_dagger':'3f72ebba-1ca4-4fe2-a2f6-c3b093da4787',
 'proj_anubis_claw':'100288b2-c859-4c25-ba71-12422b4ba377', 'proj_ishtar_star':'8b8bb123-8b73-47ee-b456-0ef4ea5fd8ec',
 'melee_marduk':'1a385deb-86a4-440c-917a-cc1053d67918', 'melee_hoplite':'57826751-8701-41ae-8b87-5e410dccd0ef',
 'melee_shieldmaiden':'13621883-88de-4399-b2d7-c6b0874185be', 'proj_arrow':'cb525fa8-f236-4fcb-bc05-19fefb040805',
 'proj_priestess_drop':'353acc87-f280-4e5b-8bcc-56f98fc8be22'}

def fetch(eid, out_dir):
    p = os.path.join(out_dir, eid + '.png')
    if not os.path.exists(p):
        try: urllib.request.urlretrieve('https://api.pixellab.ai/mcp/images/%s/download' % JOBS[eid], p)
        except Exception as e: return None
    return p

def split(path, n):
    im = Image.open(path).convert('RGBA'); a = np.array(im)[..., 3] > 20; W = im.width
    col = a.sum(0); cuts = [0]
    for k in range(1, n):
        c = round(k * W / n); lo, hi = max(1, c - 40), min(W - 1, c + 40)
        cuts.append(lo + int(np.argmin(col[lo:hi])))
    cuts.append(W)
    return [im.crop((cuts[i], 0, cuts[i + 1], im.height)) for i in range(n)], cuts, col

def cut_report(path, n=4, run_limit=12):
    """A frame is cut if a column at its slot edge (or the canvas edge) holds a long straight
    vertical run of solid pixels, or if a split had to go through solid pixels."""
    frames, cuts, col = split(path, n); bad = []
    for i, f in enumerate(frames):
        a = np.array(f)[..., 3] > 20
        for side, x in (('left', 0), ('right', a.shape[1] - 1)):
            run = best = 0
            for v in a[:, x]:
                run = run + 1 if v else 0; best = max(best, run)
            if best >= run_limit: bad.append((i + 1, side, int(best)))
    through = [int(col[c]) for c in cuts[1:-1]]
    return bad, through
