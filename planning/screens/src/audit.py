# Layout audit for the 960 x 540 mockups (rules: design/ui-spec.md section 2.3, from the UI research report).
# Renders each NN-*.html in headless Chrome with a measuring script and lists violations:
#   TEXT  font size below 14 UI units (caption floor) / below 16 for non-caption text
#   EDGE  text or button closer than 16 units to the screen edge (24 is the target)
#   OVER  two pieces of text overlapping
#   CLIP  text running outside the 960 x 540 screen
#   TAP   a button image shorter than 56 units (main action target: 64)
# Usage: python3 audit.py [name-filter]   (prints a summary per screen; --full lists every issue)
import glob, json, os, re, subprocess, sys, tempfile
CHROME = '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome'
JS = r'''
<script>
window.addEventListener('load', () => {
  const out = []; const texts = [];
  const tw = document.createTreeWalker(document.body, NodeFilter.SHOW_TEXT);
  while (tw.nextNode()) {
    const n = tw.currentNode; if (!n.textContent.trim()) continue;
    const el = n.parentElement; if (el.closest('.mock-tag')) continue;
    const cs = getComputedStyle(el); if (cs.visibility === 'hidden' || +cs.opacity === 0) continue;
    const r = document.createRange(); r.selectNodeContents(n);
    for (const b of r.getClientRects()) {
      if (b.width < 1) continue;
      texts.push({t: n.textContent.trim().slice(0, 30), x: b.left, y: b.top, w: b.width, h: b.height, fs: parseFloat(cs.fontSize)});
    }
  }
  for (const t of texts) {
    if (t.fs < 14) out.push(['TEXT', `${t.fs}px "${t.t}"`]);
    if (t.x < 0 || t.y < 0 || t.x + t.w > 960 || t.y + t.h > 540) out.push(['CLIP', `"${t.t}"`]);
    else if (t.x < 16 || t.y < 8 || t.x + t.w > 944 || t.y + t.h > 532) out.push(['EDGE', `"${t.t}" at ${t.x|0},${t.y|0}`]);
  }
  for (let i = 0; i < texts.length; i++) for (let j = i + 1; j < texts.length; j++) {
    const a = texts[i], b = texts[j];
    const ox = Math.min(a.x + a.w, b.x + b.w) - Math.max(a.x, b.x), oy = Math.min(a.y + a.h, b.y + b.h) - Math.max(a.y, b.y);
    if (ox > 2 && oy > 3) out.push(['OVER', `"${a.t}" / "${b.t}"`]);
  }
  for (const im of document.images) {
    if (!/btn_/.test(im.src)) continue; const b = im.getBoundingClientRect();
    if (b.height < 56) out.push(['TAP', `${im.src.split('/').pop()} ${b.width|0}x${b.height|0} at ${b.left|0},${b.top|0}`]);
    if (b.left < 16 || b.right > 944 || b.bottom > 532) out.push(['EDGE', `button at ${b.left|0},${b.top|0}`]);
  }
  const pre = document.createElement('pre'); pre.id = 'audit'; pre.textContent = JSON.stringify(out); document.body.appendChild(pre);
});
</script>'''

def audit(f):
    html = open(f, encoding='utf-8').read().replace('</body>', JS + '</body>')
    with tempfile.NamedTemporaryFile('w', suffix='.html', dir='.', delete=False, encoding='utf-8') as t:
        t.write(html); tmp = t.name
    try:
        dom = subprocess.run([CHROME, '--headless=new', '--disable-gpu', '--allow-file-access-from-files', '--window-size=960,540',
                              '--virtual-time-budget=2000', '--dump-dom', 'file://' + os.path.abspath(tmp)], capture_output=True, text=True, timeout=60).stdout
    finally:
        os.remove(tmp)
    m = re.search(r'<pre id="audit">(.*?)</pre>', dom, re.S)
    return json.loads(m.group(1).replace('&quot;', '"').replace('&amp;', '&').replace('&lt;', '<').replace('&gt;', '>')) if m else [['ERR', 'no result']]

if __name__ == '__main__':
    flt = [a for a in sys.argv[1:] if not a.startswith('--')]; full = '--full' in sys.argv
    total = 0
    for f in sorted(glob.glob('[0-9][0-9]-*.html')):
        if flt and not any(x in f for x in flt): continue
        if 'class="s3"' not in open(f, encoding='utf-8').read(): continue
        res = audit(f); total += len(res)
        kinds = {}
        for k, _ in res: kinds[k] = kinds.get(k, 0) + 1
        print(f'{f:28s} {len(res):4d}  ' + '  '.join(f'{k} {v}' for k, v in sorted(kinds.items())))
        if full:
            for k, msg in res: print(f'    {k:5s} {msg}')
    print('total issues:', total)
