# Centering audit for the 960 x 540 mockups.
# For every small box (plaque, button, chip, tab, tile, badge) that holds text, it measures the real
# text pixels (outline included) and compares the gap on the left vs right and on top vs bottom.
# How: renders each screen twice in headless Chrome (normal, and with all text made transparent);
# the difference between the two images is exactly the text ink.
# Usage: python3 center_audit.py [name-filter] [--full]   -> lists boxes whose text is off-centre by more than 1 unit
import glob, json, os, re, subprocess, sys, tempfile
from PIL import Image, ImageChops
CHROME = '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome'
TOL = 1.0          # allowed difference between opposite gaps, in UI units (1 unit = 2 px on the 2x render)
JS = r'''
<script>
window.addEventListener('load', () => {
  const root = document.querySelector('.s3'); const R = root.getBoundingClientRect();
  // dim layers: full-screen, painted, later in the document than what they cover
  const dims = [...root.querySelectorAll('div')].filter(d => { const q = d.getBoundingClientRect(); const cs = getComputedStyle(d);
    return q.width >= 500 && q.height >= 400 && !d.closest('.world') && (!/rgba\(0, 0, 0, 0\)|transparent/.test(cs.backgroundColor) || cs.backgroundImage !== 'none'); });
  // opaque panels / images painted later over the element's centre hide it too (side panels over Home, popups)
  const painted = [...root.querySelectorAll('img, div')].filter(d => { if (d.closest('.world')) return false; const q = d.getBoundingClientRect(); if (q.width < 200 || q.height < 150) return false;
    const cs = getComputedStyle(d); return d.tagName === 'IMG' || (!/rgba\(0, 0, 0, 0\)|transparent/.test(cs.backgroundColor) && !/rgba\([^)]*, 0\.[0-7]/.test(cs.backgroundColor)); });
  const underPanel = el => { const r = el.getBoundingClientRect(); const cx = r.left + r.width / 2, cy = r.top + r.height / 2;
    return painted.some(d => d !== el && !d.contains(el) && !el.contains(d) && (d.compareDocumentPosition(el) & Node.DOCUMENT_POSITION_PRECEDING)
      && (() => { const q = d.getBoundingClientRect(); return cx >= q.left && cx <= q.right && cy >= q.top && cy <= q.bottom && q.width * q.height > r.width * r.height; })()); };
  const isCovered = el => underPanel(el) || dims.some(d => !d.contains(el) && ((d.compareDocumentPosition(el) & Node.DOCUMENT_POSITION_PRECEDING) || +getComputedStyle(d).zIndex > 0) && (() => {
    const q = d.getBoundingClientRect(), r = el.getBoundingClientRect(); const cx = r.left + r.width / 2, cy = r.top + r.height / 2;
    const bi = getComputedStyle(d).backgroundImage;
    if (/radial-gradient\(circle at (\d+)px (\d+)px, rgba\(13, 11, 20, 0\) 0px, rgba\(13, 11, 20, 0\) (\d+)px/.test(bi)) {   // spotlight hole
      const m = bi.match(/circle at (\d+)px (\d+)px, rgba\(13, 11, 20, 0\) 0px, rgba\(13, 11, 20, 0\) (\d+)px/); if (Math.hypot(cx - m[1], cy - m[2]) < +m[3]) return false; }
    return cx >= q.left && cx <= q.right && cy >= q.top && cy <= q.bottom; })());
  const boxes = [];
  for (const el of root.querySelectorAll('*')) {
    if (el.closest('.world') || el.closest('.mock-tag')) continue;
    const r = el.getBoundingClientRect(); if (r.width < 12 || r.height < 10 || r.width > 420 || r.height > 96) continue;
    const cs = getComputedStyle(el); let boxed = false, kind = '';
    if (el.tagName === 'IMG') { const s = el.src.split('/').pop(); if (/^(p_|zeus|hoplite|minotaur|bg_|sil)/.test(s) || el.closest('.ic')) continue; boxed = /\/ui\//.test(el.src); kind = s; }
    else {
      const bg = cs.backgroundColor, bi = cs.backgroundImage, bw = parseFloat(cs.borderTopWidth);
      boxed = (bg && !/rgba\(0, 0, 0, 0\)|transparent/.test(bg)) || (bi && bi !== 'none') || bw > 0; kind = el.className || el.tagName;
    }
    if (!boxed) continue;
    if (isCovered(el)) continue;   // under a popup's dim layer: checked on the screen where it is on top
    boxes.push({x: r.left - R.left, y: r.top - R.top, w: r.width, h: r.height, kind: String(kind).slice(0, 40), btn: /btn_/.test(kind)});
  }
  // non-text content that sits inside a box (icons, HP bars, pips, stars) counts as part of what must be centred
  const parts = [];
  for (const el of root.querySelectorAll('img, .hpbar, .pips, .hpb')) {
    if (el.closest('.world') || el.closest('.mock-tag') || isCovered(el)) continue;
    const r = el.getBoundingClientRect(); if (r.width < 2 || r.height < 2) continue;
    parts.push({x: r.left - R.left, y: r.top - R.top, w: r.width, h: r.height});
  }
  const texts = [];
  const tw = document.createTreeWalker(root, NodeFilter.SHOW_TEXT);
  while (tw.nextNode()) {
    const n = tw.currentNode; if (!n.textContent.trim()) continue;
    const el = n.parentElement; if (el.closest('.mock-tag') || el.closest('.world') || isCovered(el)) continue;
    const cs = getComputedStyle(el); if (cs.visibility === 'hidden' || +cs.opacity === 0) continue;
    const rg = document.createRange(); rg.selectNodeContents(n);
    for (const b of rg.getClientRects()) if (b.width >= 1) texts.push({t: n.textContent.trim().slice(0, 24), x: b.left - R.left, y: b.top - R.top, w: b.width, h: b.height});
  }
  const pre = document.createElement('pre'); pre.id = 'cdump'; pre.style.display = 'none';
  pre.textContent = JSON.stringify({boxes, texts, parts}); document.body.appendChild(pre);
});
</script>'''
HIDE = '<style>*{color:transparent!important;text-shadow:none!important;-webkit-text-stroke:0!important}</style>'

def chrome(args, url):
    return subprocess.run([CHROME, '--headless=new', '--disable-gpu', '--hide-scrollbars', '--allow-file-access-from-files',
                           '--window-size=960,540', '--virtual-time-budget=2000'] + args + [url], capture_output=True, text=True, timeout=90).stdout

def tmpfile(html):
    t = tempfile.NamedTemporaryFile('w', suffix='.html', dir='.', delete=False, encoding='utf-8'); t.write(html); t.close(); return t.name

def measure(f):
    src = open(f, encoding='utf-8').read()
    paths = [tmpfile(src.replace('</body>', JS + '</body>')), tmpfile(src), tmpfile(src.replace('</head>', HIDE + '</head>'))]
    shots = []
    try:
        dom = chrome(['--dump-dom'], 'file://' + os.path.abspath(paths[0]))
        for p in paths[1:]:
            out = p + '.png'; chrome(['--force-device-scale-factor=2', f'--screenshot={os.path.abspath(out)}'], 'file://' + os.path.abspath(p)); shots.append(out)
        a, b = Image.open(shots[0]).convert('RGB'), Image.open(shots[1]).convert('RGB')
        mask = ImageChops.difference(a, b).convert('L').point(lambda v: 255 if v > 24 else 0)
    finally:
        for p in paths + shots:
            if os.path.exists(p): os.remove(p)
    m = re.search(r'<pre id="cdump"[^>]*>(.*?)</pre>', dom, re.S)
    data = json.loads(m.group(1).replace('&quot;', '"').replace('&amp;', '&').replace('&lt;', '<').replace('&gt;', '>'))
    return data, mask

def ink(mask, x, y, w, h, pad=3):
    box = (max(0, int((x - pad) * 2)), max(0, int((y - pad) * 2)), min(1920, int((x + w + pad) * 2)), min(1080, int((y + h + pad) * 2)))
    bb = mask.crop(box).getbbox()
    return None if not bb else ((box[0] + bb[0]) / 2, (box[1] + bb[1]) / 2, (box[0] + bb[2]) / 2, (box[1] + bb[3]) / 2)

def check(f):
    data, mask = measure(f); issues = []
    boxes = data['boxes']
    groups = {}
    for t in data['texts']:
        cx, cy = t['x'] + t['w'] / 2, t['y'] + t['h'] / 2
        inside = [i for i, b in enumerate(boxes) if b['x'] - 1 <= t['x'] and t['x'] + t['w'] <= b['x'] + b['w'] + 1
                  and b['x'] <= cx <= b['x'] + b['w'] and b['y'] <= cy <= b['y'] + b['h']]
        if not inside: continue
        i = min(inside, key=lambda k: boxes[k]['w'] * boxes[k]['h'])
        e = ink(mask, t['x'], t['y'], t['w'], t['h'])
        if e: groups.setdefault(i, []).append((t['t'], e))
    for i, items in groups.items():
        b = dict(boxes[i])
        if 'pediment' in b['kind']: continue                              # gable title and panel line are separate boxes (own .ctr each)
        if 'ribbon3' in b['kind']: b['w'] -= 8                           # swallowtail notch on the right
        x0 = min(e[0] for _, e in items); y0 = min(e[1] for _, e in items); x1 = max(e[2] for _, e in items); y1 = max(e[3] for _, e in items)
        for p in data['parts']:
            if p['w'] * p['h'] >= .7 * b['w'] * b['h']: continue
            if b['x'] <= p['x'] and p['x'] + p['w'] <= b['x'] + b['w'] + .5 and b['y'] <= p['y'] and p['y'] + p['h'] <= b['y'] + b['h'] + .5:
                x0, y0, x1, y1 = min(x0, p['x']), min(y0, p['y']), max(x1, p['x'] + p['w']), max(y1, p['y'] + p['h'])
        bh = b['h'] - (3 if b['btn'] else 0)            # buttons: centre on the face above the 3-px lip
        L, Rr, T, B = x0 - b['x'], b['x'] + b['w'] - x1, y0 - b['y'], b['y'] + bh - y1
        label = ' / '.join(t for t, _ in items)[:40]
        dx, dy = L - Rr, T - B
        if re.match(r'(rw_|tile_)', b['kind']) or (b['kind'] == 'DIV' and b['w'] > 300): continue   # item tiles keep their count in the corner; picture strips carry a corner caption
        if re.match(r'(row_|card_|pnl_|step_|stat_|chv_|qrow_|bonus_|mrow_|crow_|frow_|input_|mopen_|pass_|ev_|soc_|pskill_|srow_|set_row_|hcard_|pstat_|plink_|hstage_|plq_130x28)', b['kind']): dx = 0   # list rows, cards and the search field are left-aligned by design: only vertical centring applies
        if abs(dy) > TOL or abs(dx) > TOL:
            issues.append({'box': b['kind'], 'at': (round(b['x']), round(b['y']), round(b['w']), round(b['h'])), 'text': label,
                           'L': round(L, 1), 'R': round(Rr, 1), 'T': round(T, 1), 'B': round(B, 1), 'dx': round(dx, 1), 'dy': round(dy, 1)})
    return issues

if __name__ == '__main__':
    flt = [a for a in sys.argv[1:] if not a.startswith('--')]; full = '--full' in sys.argv; total = 0
    for f in sorted(glob.glob('[0-9][0-9]-*.html')):
        if flt and not any(x in f for x in flt): continue
        if 'class="s3"' not in open(f, encoding='utf-8').read(): continue
        iss = check(f); total += len(iss)
        print(f'{f:30s} {len(iss):3d}')
        if full:
            for k in iss: print(f"    {k['text']!r:42s} box {k['at']} L{k['L']} R{k['R']} T{k['T']} B{k['B']}  ({k['box']})")
    print('total off-centre boxes:', total)
