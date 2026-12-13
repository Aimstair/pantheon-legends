# Padding audit for the 960 x 540 mockups: finds text that touches or crosses the frame of the panel it sits in.
# For each piece of text it takes the smallest framed panel (kit panel, card box, plaque, button) whose area holds
# the text's centre, and measures the real text ink against that panel's inner edge (outer edge + frame width).
# Text closer than MIN_PAD units to the inner edge (or past it) is reported.
# Usage: python3 pad_audit.py [name-filter] [--full]
import glob, re, sys
import center_audit as ca

ca.JS = r'''
<script>
window.addEventListener('load', () => {
  const root = document.querySelector('.s3'); const R = root.getBoundingClientRect();
  const all = [...root.querySelectorAll('*')];
  const order = new Map(all.map((e, i) => [e, i]));
  const boxes = [];
  for (const el of root.querySelectorAll('img')) {
    if (el.closest('.world') || el.closest('.mock-tag') || !/\/ui\//.test(el.src)) continue;
    const r = el.getBoundingClientRect(); if (r.width < 14 || r.height < 12) continue;
    boxes.push({x: r.left - R.left, y: r.top - R.top, w: r.width, h: r.height, kind: el.src.split('/').pop(), o: order.get(el)});
  }
  const texts = [];
  const tw = document.createTreeWalker(root, NodeFilter.SHOW_TEXT);
  while (tw.nextNode()) {
    const n = tw.currentNode; if (!n.textContent.trim()) continue;
    const el = n.parentElement; if (el.closest('.mock-tag') || el.closest('.world')) continue;
    const cs = getComputedStyle(el); if (cs.visibility === 'hidden' || +cs.opacity === 0) continue;
    const rg = document.createRange(); rg.selectNodeContents(n);
    for (const b of rg.getClientRects()) if (b.width >= 1) texts.push({t: n.textContent.trim().slice(0, 26), x: b.left - R.left, y: b.top - R.top, w: b.width, h: b.height, o: order.get(el)});
  }
  const pre = document.createElement('pre'); pre.id = 'cdump'; pre.style.display = 'none';
  pre.textContent = JSON.stringify({boxes, texts, parts: []}); document.body.appendChild(pre);
});
</script>'''
MIN_PAD = 3.0
FRAME = [  # (name pattern, frame width in UI units, padding wanted inside it)
    (r'^(pnl|mod|side|det|fgt|unl|help|prof|inv|age|col)_', 12, 8),
    (r'^hdr_', 10, 2),
    (r'^(box_|frow_|qrow_|mrow_|crow_|hcard_)', 6, 4),
    (r'^(scroll|soc_|set_|pets_|pet_|pass_|ev_|src_|menu|chv|card|row_|srow|pskill|pstat|stat|step|bonus|mopen|plink|hstage|tip|bubble|chc|day|act|prog|pen|ttl|input)', 4, 4),
    (r'^(plq_|btn_|tab_|tablet)', 3, 1),
]

def frame_of(kind):
    for pat, w, p in FRAME:
        if re.match(pat, kind): return w, p
    return None

def check(f):
    data, mask = ca.measure(f); out = []
    panels = [b for b in data['boxes'] if frame_of(b['kind']) is not None]
    for t in data['texts']:
        cx, cy = t['x'] + t['w'] / 2, t['y'] + t['h'] / 2
        inside = [b for b in panels if b['o'] < t['o'] and b['x'] <= cx <= b['x'] + b['w'] and b['y'] <= cy <= b['y'] + b['h']]
        covering = [b for b in data['boxes'] if b['o'] > t['o'] and b['w'] * b['h'] > 60000 and b['x'] <= cx <= b['x'] + b['w'] and b['y'] <= cy <= b['y'] + b['h']]
        if covering: continue   # under a later popup or side panel
        if not inside: continue
        b = max(inside, key=lambda q: q['o'])   # the frame painted last before the text is the one it sits on
        e = ca.ink(mask, t['x'], t['y'], t['w'], t['h'], pad=1)
        if not e: continue
        fw, need = frame_of(b['kind'])
        L = e[0] - (b['x'] + fw); R = (b['x'] + b['w'] - fw) - e[2]; T = e[1] - (b['y'] + fw); B = (b['y'] + b['h'] - fw) - e[3]
        if b['kind'].startswith('btn_'): B -= 3
        worst = min(L, R, T, B)
        if worst < need:
            side = ['left', 'right', 'top', 'bottom'][[L, R, T, B].index(worst)]
            out.append((t['t'], b['kind'], round(worst, 1), side, (round(b['x']), round(b['y']), round(b['w']), round(b['h']))))
    return out

if __name__ == '__main__' and '--els' not in sys.argv:
    flt = [a for a in sys.argv[1:] if not a.startswith('--')]; full = '--full' in sys.argv; total = 0
    for f in sorted(glob.glob('[0-9][0-9]-*.html')):
        if flt and not any(x in f for x in flt): continue
        iss = check(f); total += len(iss)
        print(f'{f:30s} {len(iss):3d}')
        if full:
            for t, k, w, s, at in iss: print(f'    {t!r:28s} {w:6.1f} from {s:6s} of {k} {at}')
    print('total text-to-frame problems:', total)

# ---- elements (buttons, rows, tabs, inputs, tiles) against the container panel they sit in: python3 pad_audit.py --els
CONTAINER = r'^(pnl|mod|side|det|fgt|unl|help|prof|inv|age|col|set_main|soc_|pets_|pet_det|src_|pass_|ev_card|scroll)'
def check_els(f):
    data, _ = ca.measure(f); out = []
    cons = [b for b in data['boxes'] if re.match(CONTAINER, b['kind'])]
    for e in data['boxes']:
        if re.match(CONTAINER, e['kind']) or e['w'] < 20 or e['h'] < 16: continue
        if re.match(r'^(ttl_|plq_ribbon|coin_back|btn_red_40x36)', e['kind']): continue   # title ribbons and close buttons sit on the frame by design
        cx, cy = e['x'] + e['w'] / 2, e['y'] + e['h'] / 2
        inside = [b for b in cons if b['o'] < e['o'] and b['x'] <= cx <= b['x'] + b['w'] and b['y'] <= cy <= b['y'] + b['h']]
        if not inside: continue
        covering = [b for b in data['boxes'] if b['o'] > e['o'] and b['w'] * b['h'] > 60000 and b is not e and b['x'] <= cx <= b['x'] + b['w'] and b['y'] <= cy <= b['y'] + b['h']]
        if covering: continue
        b = max(inside, key=lambda q: q['o'])
        fw = 12 if not re.match(r'^(soc_|pets_|pet_det|src_|pass_|ev_card|scroll|set_main)', b['kind']) else 4
        L = e['x'] - (b['x'] + fw); R = (b['x'] + b['w'] - fw) - (e['x'] + e['w']); T = e['y'] - (b['y'] + fw); B = (b['y'] + b['h'] - fw) - (e['y'] + e['h'])
        worst = min(L, R, T, B)
        if worst < 8 and not (b['kind'].startswith(('side_', 'hdr_')) and min(T, B) == worst and (e['y'] < 4 or e['y'] + e['h'] > 536)):
            side = ['left', 'right', 'top', 'bottom'][[L, R, T, B].index(worst)]
            out.append((e['kind'], round(worst, 1), side, b['kind'], (round(e['x']), round(e['y']), round(e['w']), round(e['h']))))
    return out

if __name__ == '__main__' and '--els' in sys.argv:
    flt = [a for a in sys.argv[1:] if not a.startswith('--')]; tot = 0
    for f in sorted(glob.glob('[0-9][0-9]-*.html')):
        if flt and not any(x in f for x in flt): continue
        iss = check_els(f); tot += len(iss)
        print(f'{f:30s} {len(iss):3d}')
        for k, w, s_, c, at in iss: print(f'    {k:30s} {w:6.1f} from {s_:6s} of {c} at {at}')
    print('total element-to-frame problems:', tot)
