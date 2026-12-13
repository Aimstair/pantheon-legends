"""Animated previews of the two summon flows (art/wip/summon/):
  one_by_one.gif  - no Summon Skip: each pull in its tier frame, tap for next; a God pull plays its cutscene in its turn; then results.
  with_skip.gif   - Summon Skip (season pass): only the rarest pull's cutscene, then results.
Uses the states from build_reveal.py, rendered at 960 x 540 to _rv_*.png with headless Chrome (same flags as render.sh, scale 1), the God cutscene from art/tools/cutscenes.py and screens/04-summon-results.png."""
import os, sys
from PIL import Image, ImageDraw
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.join(HERE, '..', '..') + '/'
sys.path.insert(0, ROOT + 'art/tools'); import cutscenes as CS
W, H, FPS = 480, 270, 20
INK = (13, 11, 20)
TIERC = {1: (132, 124, 150), 2: (196, 130, 62), 3: (220, 214, 228), 4: (242, 208, 101)}

def small(im): return im.convert('RGB').resize((W, H), Image.LANCZOS)

def pop(state, tier, n_in=6, hold=22):
    out = []; st = small(state)
    for k in range(n_in):                     # tier flash + card pops in from 85%
        p = (k + 1) / n_in; sc = 0.85 + 0.15 * (1 - (1 - p) ** 3)
        bg = Image.new('RGB', (W, H), INK)
        im = st.resize((int(W * sc), int(H * sc)), Image.LANCZOS)
        bg.paste(im, ((W - im.width) // 2, (H - im.height) // 2))
        bg = Image.blend(Image.new('RGB', (W, H), INK), bg, p)
        fl = Image.new('RGB', (W, H), TIERC[tier]); a = max(0.0, 0.55 * (1 - p * 1.6))
        out.append(Image.blend(bg, fl, a))
    for k in range(hold):                     # hold; a tap ripple at the end
        f = st.copy()
        if k >= hold - 4:
            d = ImageDraw.Draw(f); r = 6 + (k - (hold - 4)) * 6
            d.ellipse((W // 2 - r, 230 - r, W // 2 + r, 230 + r), outline=(255, 255, 255), width=2)
        out.append(f)
    return out

def fade(a, b, n=5): return [Image.blend(a, b, (k + 1) / n) for k in range(n)]

def main():
    rv = {i: Image.open(f'_rv_{i:02d}.png') for i in (1, 2, 3, 5, 6)}
    god = [small(f) for f in CS.god('zeus')]
    res = small(Image.open('../04-summon-results.png'))
    black = Image.new('RGB', (W, H), INK)
    seq = [black] * 4
    seq += pop(rv[1], 1) + pop(rv[2], 2) + pop(rv[3], 1)
    seq += fade(seq[-1], black, 4) + god[::1] + [god[-1]] * 10 + fade(god[-1], black, 4)   # pull 4: the God plays its cutscene in its turn
    seq += pop(rv[5], 3) + pop(rv[6], 1)
    seq += fade(seq[-1], res, 6) + [res] * 40
    out = ROOT + 'art/wip/summon/one_by_one.gif'
    seq[0].save(out, save_all=True, append_images=seq[1:], duration=1000 // FPS, loop=0, optimize=True)
    print(out, len(seq) / FPS, 's')
    sk = [black] * 4 + god + [god[-1]] * 10 + fade(god[-1], res, 6) + [res] * 40
    out2 = ROOT + 'art/wip/summon/with_skip.gif'
    sk[0].save(out2, save_all=True, append_images=sk[1:], duration=1000 // FPS, loop=0, optimize=True)
    print(out2, len(sk) / FPS, 's')

if __name__ == '__main__':
    main()
