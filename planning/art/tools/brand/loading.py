"""Splash, boot loading screen and between-area loading: stills, animated previews and the Android splash icon.

Run from anywhere:  python3 art/tools/brand/loading.py
Outputs
  assets/brand/splash_icon_1152.png   Android 12+ system splash icon (transparent, monogram inside the 768 px circle)
  assets/brand/splash_bg.txt           the splash background colour
  screens/27-boot.png                  boot loading screen still (960 x 540 UI grid)
  screens/28-area-loading.png          between-area loading still
  art/wip/brand/boot_preview.gif       system splash -> boot screen -> loaded (real timing, 12 fps)
  art/wip/brand/area_loading_preview.gif
"""
import os, sys, math, random
from PIL import Image, ImageDraw, ImageFont
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from logo import stacked, monogram, H, OUT

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..') + '/'
A = ROOT + 'assets/'
UW, UH = 960, 540                       # UI grid
NAVY = H('#1f1a2e'); INK = H('#0d0b14')
GOLD = [H(c) for c in ['#fff2b3', '#f2d065', '#d4a02a', '#9a6a1c']]
ICE = [H(c) for c in ['#ffffff', '#bfe8ff', '#6fb2e0', '#5c86e8', '#2a4fb8', '#142a6b']]
FPS = 12
TIP_FONT = ImageFont.truetype(A + 'fonts/PixelifySans.ttf', 16)
SMALL = ImageFont.truetype(A + 'fonts/Silkscreen-Regular.ttf', 8)
random.seed(7)


def up(im, k):
    return im.resize((im.width * k, im.height * k), Image.NEAREST)


# ---------- pieces ----------
MONO = monogram()                         # 26 x 26 art px
MONO_K = 4                                # 104 UI px, same size the system splash shows it
LOGO = stacked()                          # 131 x 39 art px
LOGO_K = 3


def ring_pixels(m):
    """Gold ring pixels of the monogram, ordered by angle (for the glint that runs around it)."""
    px = m.load(); c = (m.width - 1) / 2; out = []
    for y in range(m.height):
        for x in range(m.width):
            if px[x, y][:3] in (GOLD[1][:3], GOLD[2][:3]):
                out.append((math.atan2(y - c, x - c), x, y))
    return [(x, y) for _, x, y in sorted(out)]


RING = ring_pixels(MONO)


def mono_frame(glint=None, flash=0):
    """glint: index along the ring (a 5-pixel bright run); flash: 0 none, 1 white bolt, 2 ice bolt."""
    m = MONO.copy(); px = m.load()
    if glint is not None:
        n = len(RING)
        for k in range(-2, 3):
            x, y = RING[(glint + k) % n]
            px[x, y] = GOLD[0] if abs(k) < 2 else GOLD[1]
    if flash:
        col = H('#ffffff') if flash == 1 else ICE[1]
        for y in range(m.height):
            for x in range(m.width):
                if px[x, y][:3] == H('#fff2b3')[:3] and math.hypot(x - 12.5, y - 12.5) < 8:
                    px[x, y] = col
        if flash == 1:                       # the whole ring lights up on the strike frame
            for x, y in RING:
                px[x, y] = GOLD[0]
    return m


def logo_frame(glint_x=None):
    """Diagonal light band across the logo (art px); None = no glint."""
    lg = LOGO.copy()
    if glint_x is not None:
        px = lg.load()
        for y in range(lg.height):
            for x in range(lg.width):
                r, g, b, a = px[x, y]
                if a == 0 or (r, g, b) == OUT[:3]:
                    continue
                d = (x - glint_x) + (y * 0.6)
                if 0 <= d < 2:
                    px[x, y] = H('#ffffff')
                elif 2 <= d < 4 or -2 <= d < 0:
                    px[x, y] = GOLD[0]
    return lg


def bar(progress, t):
    """Loading bar in art px (180 x 9), drawn x2. Fill is a crackling lightning line."""
    w, h = 180, 9
    b = Image.new('RGBA', (w + 8, h + 8)); d = ImageDraw.Draw(b)
    ox, oy = 4, 4
    d.rectangle((ox - 2, oy - 2, ox + w + 1, oy + h + 1), fill=INK)
    d.rectangle((ox - 1, oy - 1, ox + w, oy + h), fill=GOLD[2])
    d.line((ox - 1, oy - 1, ox + w, oy - 1), fill=GOLD[1])
    d.line((ox - 1, oy + h, ox + w, oy + h), fill=GOLD[3])
    d.rectangle((ox, oy, ox + w - 1, oy + h - 1), fill=NAVY)
    fw = int(w * progress)
    if fw > 0:
        d.rectangle((ox, oy, ox + fw - 1, oy + h - 1), fill=ICE[4])
        d.line((ox, oy, ox + fw - 1, oy), fill=ICE[3])
        d.line((ox, oy + h - 1, ox + fw - 1, oy + h - 1), fill=ICE[5])
        rnd = random.Random(t * 31 + 5)
        y = oy + h // 2; pts = []
        for x in range(ox, ox + fw, 3):
            pts.append((x, y)); y = max(oy + 1, min(oy + h - 2, y + rnd.choice((-2, -1, 1, 2))))
        pts.append((ox + fw - 1, y))
        if len(pts) > 1:
            d.line(pts, fill=ICE[1])
            for (x0, y0), (x1, y1) in zip(pts[::4], pts[1::4]):
                d.point((x0, y0), fill=H('#ffffff'))
        ex = ox + fw - 1                     # sparks at the leading edge
        for _ in range(5):
            sx = ex + rnd.randint(-2, 4); sy = oy + rnd.randint(-3, h + 2)
            d.point((sx, sy), fill=rnd.choice((GOLD[0], ICE[0], ICE[1])))
        d.line((ex, oy, ex, oy + h - 1), fill=H('#ffffff'))
    return b


def text_center(canvas, text, font, cy, fill=(220, 214, 228, 255)):
    d = ImageDraw.Draw(canvas)
    l, t, r, b = d.textbbox((0, 0), text, font=font)
    x = round((UW - (r - l)) / 2 - l); y = round(cy - (b - t) / 2 - t)
    for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, 1), (1, 1)):
        d.text((x + dx, y + dy), text, font=font, fill=INK)
    d.text((x, y), text, font=font, fill=fill)


def world_bg(name, ox):
    """640 x 360 world window of an 800 x 360 background, shown at 1.5x on the UI grid."""
    bg = Image.open(A + f'backgrounds/{name}.png').convert('RGBA')
    return bg.crop((ox, 0, ox + 640, 360)).resize((UW, UH), Image.NEAREST)


def dim(img, alpha):
    o = Image.new('RGBA', img.size, NAVY[:3] + (alpha,)); img = img.copy(); img.alpha_composite(o); return img


def blend(a, b, t):
    return Image.blend(a.convert('RGBA'), b.convert('RGBA'), t)


# ---------- layouts ----------
LOGO_POS = ((UW - LOGO.width * LOGO_K) // 2, 96)
BAR_W = (180 + 8) * 2
BAR_POS = ((UW - BAR_W) // 2, 392)
TIPS = ["Tap a glowing medallion to cast an ultimate.", "Infinite pays Offerings every wave.",
        "Element advantage: +25% damage.", "Pantheon bonuses grow with 3 or 4 units from one myth."]


def splash(frame_glint=None, flash=0):
    c = Image.new('RGBA', (UW, UH), NAVY)
    m = up(mono_frame(frame_glint, flash), MONO_K)
    c.alpha_composite(m, ((UW - m.width) // 2, (UH - m.height) // 2))
    return c


def boot(t, progress, tip, glint_x=None, pan=0):
    c = dim(world_bg('bg_othrys_a', pan), 110)
    shade = Image.new('RGBA', (UW, UH)); ds = ImageDraw.Draw(shade)
    for i, y in enumerate(range(330, UH, 6)):           # stepped darker band behind the bar and tip
        ds.rectangle((0, y, UW, y + 6), fill=NAVY[:3] + (min(200, 60 + i * 8),))
    c.alpha_composite(shade)
    c.alpha_composite(up(logo_frame(glint_x), LOGO_K), LOGO_POS)
    c.alpha_composite(up(bar(progress, t), 2), BAR_POS)
    text_center(c, "Loading…" if progress < 1 else "Ready", TIP_FONT, BAR_POS[1] - 14)
    text_center(c, f"Tip: {tip}", TIP_FONT, BAR_POS[1] + 34 + 30, fill=(242, 208, 101, 255))
    d = ImageDraw.Draw(c); d.fontmode = '1'
    d.text((UW - 70, UH - 16), "v1.0.0", font=SMALL, fill=(132, 124, 150, 255))
    return c


def area_loading(bg_name, k, glint=None):
    """k: 0 = full scene, 1 = fully covered by navy."""
    c = world_bg(bg_name, 80)
    c = blend(c, Image.new('RGBA', (UW, UH), NAVY), k)
    if k >= 0.99:
        m = up(mono_frame(glint), 2)
        c.alpha_composite(m, (UW - m.width - 24, UH - m.height - 20))
        d = ImageDraw.Draw(c)
        l, t, r, b = d.textbbox((0, 0), "Loading…", font=TIP_FONT)
        d.text((UW - m.width - 24 - 10 - (r - l) - l, UH - 20 - m.height // 2 - (b - t) // 2 - t), "Loading…", font=TIP_FONT,
               fill=(220, 214, 228, 255))
    return c


# ---------- build ----------
def save_gif(frames, path, holds=None):
    pal = [f.convert('RGB').quantize(colors=255, method=Image.MEDIANCUT, dither=Image.NONE) for f in frames]
    dur = [int(1000 / FPS)] * len(frames)
    for i, ms in (holds or {}).items():
        dur[i] = ms
    pal[0].save(path, save_all=True, append_images=pal[1:], duration=dur, loop=0, optimize=False, disposal=1)


def main():
    os.makedirs(ROOT + 'art/wip/brand', exist_ok=True)
    # Android 12+ splash icon: 1152 px canvas, icon must sit inside the central 768 px circle.
    icon = Image.new('RGBA', (1152, 1152)); m = up(MONO, 24)   # 624 px
    icon.alpha_composite(m, ((1152 - m.width) // 2, (1152 - m.height) // 2)); icon.save(A + 'brand/splash_icon_1152.png')
    open(A + 'brand/splash_bg.txt', 'w').write('#1f1a2e\n')

    frames = []; holds = {}
    # 1) system splash (static, drawn by Android) ~0.5 s
    for _ in range(6):
        frames.append(splash())
    # 2) Flutter takes over on the same picture: bolt flash + glint around the ring (~0.8 s)
    n = len(RING)
    for i in range(10):
        frames.append(splash(frame_glint=int(i * n / 10), flash=1 if i in (1, 2) else (2 if i == 3 else 0)))
    # 3) crossfade to the boot screen (4 frames)
    for i in range(1, 5):
        frames.append(blend(splash(), boot(0, 0.0, TIPS[0]), i / 4))
    # 4) loading 0 -> 100 % over ~3.3 s, glint across the logo twice, tip changes once
    N = 40
    for i in range(N + 1):
        p = (i / N) ** 0.85
        g = None
        for start in (4, 28):
            if start <= i < start + 9:
                g = -6 + (i - start) * (LOGO.width + 12) / 8
        tip = TIPS[0] if i < 24 else TIPS[1]
        frames.append(boot(i, min(1.0, p), tip, g, pan=int(i * 0.5)))
    holds[len(frames) - 1] = 600
    # 5) fade out to the next screen
    last = frames[-1]
    for i in range(1, 4):
        frames.append(blend(last, Image.new('RGBA', (UW, UH), INK), i / 3))
    holds[len(frames) - 1] = 500
    save_gif(frames, ROOT + 'art/wip/brand/boot_preview.gif', holds)
    boot(12, 0.62, TIPS[0], None, 6).convert('RGB').save(ROOT + 'screens/27-boot.png')
    splash().convert('RGB').save(ROOT + 'art/wip/brand/splash_still.png')

    # between-area loading: Othrys -> Ginnungagap
    f2 = []; h2 = {}
    for _ in range(6):
        f2.append(area_loading('bg_othrys_b', 0))
    for i in range(1, 4):
        f2.append(area_loading('bg_othrys_b', i / 3))
    for i in range(12):
        f2.append(area_loading('bg_othrys_b', 1, glint=int(i * n / 12)))
    for i in range(2, -1, -1):
        f2.append(area_loading('bg_ginnungagap_a', i / 3))
    for _ in range(8):
        f2.append(area_loading('bg_ginnungagap_a', 0))
    save_gif(f2, ROOT + 'art/wip/brand/area_loading_preview.gif', h2)
    area_loading('bg_othrys_b', 1, glint=3).convert('RGB').save(ROOT + 'screens/28-area-loading.png')
    print('ok', len(frames), len(f2))


if __name__ == '__main__':
    main()
