"""Export the pro effect set (owner-approved 2026-12-15) into assets/vfx/<id>/pack/ in the game's pack format
(app/lib/battle/vfx.dart: frame_ms, clips 'whole' and 'part-projectile', offset = frame top-left from the anchor).

  python3 art/tools/vfx_pro/export_pro.py            # all
  python3 art/tools/vfx_pro/export_pro.py melee_thor  # some

Frames are the generated ones only (no scripted scatter), exactly as in art/wip/vfx_pro2/ingame_gifs/.
Anchors: the game plays a pack at the target's feet (battle_runner _play(pack, t.x, t.y)).
  ground  -> the art's bottom sits on the feet
  body    -> the art's centre sits BODY_UP px above the feet (the hit point)
  line    -> ultimate area effect, centred on the enemy line, bottom LINE_DOWN px below the lowest feet
"""
import sys, os, json, shutil
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from PIL import Image
from sheets import split
import preview6, preview_ult

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '../../..')); A = lambda *p: os.path.join(ROOT, *p)
W = A('art/wip/vfx_pro2'); OUT = A('assets/vfx'); OLD = A('art/wip/vfx_old_v3')
BODY_UP = 60; LINE_DOWN = 6; FRAME_MS = 110; IMPACT_MS = 100
FX4 = {'melee_apep': ('ground', None), 'melee_athena': ('body', None), 'melee_marduk': ('ground', None),
       'melee_hoplite': ('body', None),
       'proj_loki_dagger': ('body', 'cand_01.png'), 'proj_anubis_claw': ('body', 'cand_03.png'),
       'proj_tiamat_serpent': ('body', 'cand_04.png'), 'proj_ishtar_star': ('body', 'cand_05.png'),
       'proj_arrow': ('body', 'cand_07.png'), 'proj_priestess_drop': ('body', 'cand_14.png')}
SPEC6 = json.load(open(A('art/prompts/vfx_pro/basic_attacks_6f.json')))['effects']
FLIGHT_TURN = {'proj_zeus_bolt': -42}   # the game rotates flights from +x (facing right); this one is drawn pointing up-right
FLIGHT = json.load(open(os.path.join(W, 'proj', 'flight.json')))

def bbox(f): return f.getchannel('A').point(lambda v: 255 if v > 20 else 0).getbbox()

def tight(cells, m=2):
    """Crop every frame to the union of their boxes (+m px), keeping their relative placement."""
    bs = [bbox(c) for c in cells if bbox(c)]
    x0, y0 = max(0, min(b[0] for b in bs) - m), max(0, min(b[1] for b in bs) - m)
    x1, y1 = min(cells[0].width, max(b[2] for b in bs) + m), min(cells[0].height, max(b[3] for b in bs) + m)
    return [c.crop((x0, y0, x1, y1)) for c in cells]

def anchor(cells, kind):
    w, h = cells[0].size
    bs = [bbox(c) for c in cells if bbox(c)]
    cx = (min(b[0] for b in bs) + max(b[2] for b in bs)) / 2; cy = (min(b[1] for b in bs) + max(b[3] for b in bs)) / 2
    bottom = max(b[3] for b in bs)
    if kind == 'ground': return 'feet', round(cx), bottom - 2
    if kind == 'line': return 'enemy_line_feet', round(cx), bottom - LINE_DOWN
    return 'feet', round(cx), round(cy + BODY_UP)   # body / row: centre at the hit point

def sheet(cells, path, cols=None):
    n = len(cells); cols = cols or min(n, 6); rows = (n + cols - 1) // cols; w, h = cells[0].size
    S = Image.new('RGBA', (w * cols, h * rows))
    for i, c in enumerate(cells): S.alpha_composite(c, ((i % cols) * w, (i // cols) * h))
    S.save(path, optimize=True); return cols, rows

def clip(name, cells, file, offset, cols, rows, **extra):
    w, h = cells[0].size
    return dict(name=name, depth='front', loop=False, start_frame=0, frames=len(cells), frame={'w': w, 'h': h},
                sheets=[{'file': file, 'first_frame': 0, 'frames': len(cells), 'columns': cols, 'rows': rows}],
                offset=offset, **extra)

def write(pid, cells, kind, frame_ms, flight=None, note=''):
    cells = tight(cells)
    ak, ax, ay = anchor(cells, kind)
    d = os.path.join(OUT, pid)
    if os.path.isdir(d):                                   # keep the replaced pack for reference, out of the game files
        os.makedirs(OLD, exist_ok=True); dst = os.path.join(OLD, pid)
        if os.path.exists(dst): shutil.rmtree(dst)
        shutil.move(d, dst)
    os.makedirs(os.path.join(d, 'pack'))
    cols, rows = sheet(cells, os.path.join(d, 'pack', 'whole.png'))
    clips = [clip('whole', cells, 'whole.png', {'x': -ax, 'y': -ay}, cols, rows, title='the whole effect, no sprite')]
    if flight:                                             # the flying object (2 frames: the game cycles them in flight)
        p = Image.open(flight).convert('RGBA'); p = p.crop(bbox(p))
        if pid in FLIGHT_TURN: p = p.rotate(FLIGHT_TURN[pid], resample=Image.NEAREST, expand=True); p = p.crop(bbox(p))
        f2 = Image.new('RGBA', (p.width, p.height + 1)); f1 = f2.copy()
        f1.alpha_composite(p, (0, 0)); f2.alpha_composite(p, (0, 1))
        pc, pr = sheet([f1, f2], os.path.join(d, 'pack', 'part-projectile.png'), cols=2)
        clips.append(clip('part-projectile', [f1, f2], 'part-projectile.png', {'x': -(f1.width // 2), 'y': -(f1.height // 2)},
                          pc, pr, role='projectile', title='the flying object, drawn rotated toward the target'))
    w, h = cells[0].size
    m = {'app': 'PL pro VFX (PixelLab pro, generated frames only)', 'name': pid, 'kind': kind, 'note': note,
         'frame_ms': frame_ms, 'frames': len(cells), 'loop': False, 'canvas': {'w': w, 'h': h},
         'anchor': {'kind': ak, 'x': ax, 'y': ay}, 'speed_note': 'frame_ms is at 1x battle speed; divide by 2 or 3 at 2x/3x',
         'clips': clips}
    json.dump(m, open(os.path.join(d, 'pack', 'manifest.json'), 'w'), indent=1)
    return pid, len(cells), (w, h)

def four(eid):
    frames, _, _ = split(os.path.join(W, 'sheets', eid + '.png'), 4)
    CW = max(f.width for f in frames) + 20; CH = frames[0].height; cells = []
    for f in frames:
        c = Image.new('RGBA', (CW, CH)); c.alpha_composite(f, ((CW - f.width) // 2, 0)); cells.append(c)
    return [c for c in cells if preview6.usable(c)]

def thor():
    th = Image.open(os.path.join(W, 'thor_sheet.png')).convert('RGBA'); px = th.load()
    for x in range(th.width):
        r, g, b, a = px[x, 195]
        if a and r < 30 and g < 30 and b < 60: px[x, 195] = (0, 0, 0, 0)   # the AI's ground line
    return [th.crop((i * 88, 0, i * 88 + 88, 224)) for i in range(6)]

def ra():
    src = open(os.path.join(W, 'build_ra_split.py')).read(); src = src[:src.index('br=disperse')]
    g = {'__name__': 'ra_frames'}; cwd = os.getcwd(); os.chdir(ROOT)
    try: exec(compile(src, 'build_ra_split.py', 'exec'), g)
    finally: os.chdir(cwd)
    return g['C']

def run(ids=None):
    done = []
    todo = ids or (list(SPEC6) + list(FX4) + ['melee_thor', 'proj_ra_chakram'] + list(preview_ult.SPEC))
    for pid in todo:
        if pid in SPEC6:
            k = SPEC6[pid]['kind']; fl = FLIGHT.get(pid)
            done.append(write(pid, preview6.frames6(pid), 'body' if k == 'row' else k, FRAME_MS,
                              os.path.join(W, 'proj', fl) if fl else None,
                              'hits the whole front row: play once, centred on the front row' if k == 'row' else ''))
        elif pid in FX4:
            k, fl = FX4[pid]
            done.append(write(pid, four(pid), k, FRAME_MS, os.path.join(W, 'proj', fl) if fl else None))
        elif pid == 'melee_thor':
            done.append(write(pid, thor(), 'ground', FRAME_MS))
        elif pid == 'proj_ra_chakram':
            done.append(write(pid, ra(), 'body', FRAME_MS, os.path.join(W, 'ra_proj_3.png')))
        elif pid in preview_ult.SPEC:
            F, I = preview_ult.ult_frames(pid)
            done.append(write(pid, F, 'line', FRAME_MS, note='area effect: play once on the enemy line (centre x, lowest feet y)'))
            done.append(write(pid + '_hit', I, 'body', IMPACT_MS,
                              note='per-target impact of %s: play on each enemy hit, one frame apart, from the field\'s 3rd frame' % pid))
        else: print('unknown', pid)
    for d in done: print(*d)
    return done

if __name__ == '__main__':
    run(sys.argv[1:] or None)
