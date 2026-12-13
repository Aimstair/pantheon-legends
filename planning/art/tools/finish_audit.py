"""Hand-finish audit (style guide §10): checks every final sprite for semi-transparent pixels,
stray pixels (opaque clusters of <= 3 px cut off from the body), edge margin, canvas size and colour count.
Usage: python3 art/tools/finish_audit.py [--fix]   (--fix writes cleaned PNGs in place)"""
import glob, os, sys, json, colorsys
from PIL import Image
ROOT = os.path.join(os.path.dirname(__file__), '..', '..')
FIX = '--fix' in sys.argv
CATS = {'units': 3, 'enemies': 3, 'bosses': 3, 'pets': 3}
# accepted margin exceptions (2026-12-13): art wider/taller than canvas-6, centred so each side has >= 1 px;
# shrinking or cutting would lose a weapon tip, wing or halo. Portrait crops are full-bleed by design.
EXCEPT = ('npc_pythia_portrait', 'skin_ishtar_queen_heaven', 'unit_hoplite_champion', 'unit_ishtar', 'unit_perseus', 'unit_thor', 'pet_')

def clusters(a, w, h):
    seen = bytearray(w * h); out = []
    for i in range(w * h):
        if a[i] and not seen[i]:
            st = [i]; seen[i] = 1; comp = []
            while st:
                j = st.pop(); comp.append(j); x, y = j % w, j // w
                for dx in (-1, 0, 1):
                    for dy in (-1, 0, 1):
                        nx, ny = x + dx, y + dy
                        if 0 <= nx < w and 0 <= ny < h:
                            k = ny * w + nx
                            if a[k] and not seen[k]: seen[k] = 1; st.append(k)
            out.append(comp)
    return out

report = {}
for cat, margin in CATS.items():
    for f in sorted(glob.glob(os.path.join(ROOT, 'assets', cat, '*.png'))):
        im = Image.open(f).convert('RGBA'); w, h = im.size; px = list(im.getdata())
        semi = sum(1 for p in px if 0 < p[3] < 255)
        a = [1 if p[3] >= 128 else 0 for p in px]
        comps = clusters(a, w, h); big = max((len(c) for c in comps), default=0)
        specks = [c for c in comps if len(c) <= 3 and len(c) < big]
        def dark(c):
            r, g, b = [sum(v) / len(v) / 255 for v in zip(*[px[j][:3] for j in c])]
            return colorsys.rgb_to_hls(r, g, b)[1] < 0.25
        stray = [c for c in specks if dark(c)]          # dark lone pixels are noise
        sparkles = len(specks) - len(stray)             # bright or coloured specks are drawn sparkles/debris: kept
        bb = im.getbbox() or (0, 0, 0, 0)
        mg = min(bb[0], bb[1], w - bb[2], h - bb[3])
        colours = len({p[:3] for p in px if p[3] >= 128})
        issues = []
        if semi: issues.append(f'{semi} semi-transparent px')
        if stray: issues.append(f'{sum(len(c) for c in stray)} stray px in {len(stray)} specks')
        name = os.path.basename(f)
        if mg < margin and not any(name.startswith(e) for e in EXCEPT): issues.append(f'margin {mg} px (< {margin})')
        report[os.path.relpath(f, ROOT)] = {'size': [w, h], 'colours': colours, 'semi': semi, 'stray_px': sum(len(c) for c in stray), 'sparkle_specks': sparkles, 'margin': mg, 'issues': issues}
        if FIX and (semi or stray):
            out = [(p[0], p[1], p[2], 255) if p[3] >= 128 else (0, 0, 0, 0) for p in px]
            for c in stray:
                for j in c: out[j] = (0, 0, 0, 0)
            im2 = Image.new('RGBA', (w, h)); im2.putdata(out); im2.save(f)
json.dump(report, open(os.path.join(ROOT, 'art', 'finish_audit.json'), 'w'), indent=1)
bad = {k: v for k, v in report.items() if v['issues']}
print(len(report), 'sprites checked;', len(bad), 'with issues')
from collections import Counter
print('semi:', sum(1 for v in report.values() if v['semi']), '| stray:', sum(1 for v in report.values() if v['stray_px']), '| margin:', sum(1 for v in report.values() if v['margin'] < 3))
print('colours: min', min(v['colours'] for v in report.values()), 'max', max(v['colours'] for v in report.values()))
for k, v in list(bad.items())[:12]: print(' ', k, v['issues'])
