"""Three candidate transitions from the system splash into the boot loading screen (for the owner to pick).

Run:  python3 art/tools/brand/launch_transitions.py
Writes art/wip/brand/launch_A_ring.gif, launch_B_strike.gif, launch_C_split.gif and launch_transitions_sheet.png
"""
import os, sys, math, random
from PIL import Image, ImageDraw
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import loading as L

UW, UH = L.UW, L.UH
CX, CY = UW // 2, UH // 2
OUTDIR = L.ROOT + 'art/wip/brand/'
WHITE = (255, 255, 255, 255)


def scene(t=0, progress=0.0, logo_y=None, bar_alpha=1.0, glint=None, shake=(0, 0), label="Loading…", tip=None):
    """Boot layout with the logo at logo_y (None = resting) and the bar/tip faded by bar_alpha."""
    c = L.dim(L.world_bg('bg_othrys_a', int(t * 0.5)), 110)
    shade = Image.new('RGBA', (UW, UH)); ds = ImageDraw.Draw(shade)
    for i, y in enumerate(range(330, UH, 6)):
        ds.rectangle((0, y, UW, y + 6), fill=L.NAVY[:3] + (min(200, 60 + i * 8),))
    c.alpha_composite(shade)
    ui = Image.new('RGBA', (UW, UH))
    if bar_alpha > 0:
        ui.alpha_composite(L.up(L.bar(progress, t), 2), L.BAR_POS)
        L.text_center(ui, label, L.TIP_FONT, L.BAR_POS[1] - 14)
        L.text_center(ui, f"Tip: {tip or L.TIPS[0]}", L.TIP_FONT, L.BAR_POS[1] + 64, fill=(242, 208, 101, 255))
        if bar_alpha < 1:
            a = ui.split()[3].point(lambda v: int(v * bar_alpha)); ui.putalpha(a)
    c.alpha_composite(ui)
    if logo_y is not False:
        y = L.LOGO_POS[1] if logo_y is None else logo_y
        c.alpha_composite(L.up(L.logo_frame(glint), L.LOGO_K), (L.LOGO_POS[0], int(y)))
    if shake != (0, 0):
        s = Image.new('RGBA', (UW, UH), L.INK); s.alpha_composite(c, shake); c = s
    return c


def strike_frames():
    """Shared opening: system splash hold, then the bolt strike on the monogram."""
    n = len(L.RING); f = [L.splash() for _ in range(6)]
    for i in range(6):
        f.append(L.splash(frame_glint=int(i * n / 6), flash=1 if i in (2, 3) else (2 if i == 4 else 0)))
    return f


def logo_entrance(t0):
    """Logo drops in with an overshoot and a 2-frame shake, then the bar and tip fade up, then loading runs."""
    f = []
    ys = [-140, -40, 60, L.LOGO_POS[1] + 10, L.LOGO_POS[1] - 4, L.LOGO_POS[1]]
    for i, y in enumerate(ys):
        f.append(scene(t0 + i, 0, y, 0))
    f.append(scene(t0 + 6, 0, None, 0, shake=(0, 4)))
    f.append(scene(t0 + 7, 0, None, 0, shake=(0, -2)))
    for i, a in enumerate((0.33, 0.66, 1.0)):
        f.append(scene(t0 + 8 + i, 0, None, a))
    for i in range(14):
        g = -6 + (i - 2) * (L.LOGO.width + 12) / 8 if 2 <= i < 11 else None
        f.append(scene(t0 + 11 + i, (i / 13) * 0.55, None, 1, glint=g))
    return f


def jag(rnd, x0, y0, x1, y1, step=14, amp=18):
    pts = [(x0, y0)]; n = max(2, int(math.hypot(x1 - x0, y1 - y0) / step))
    for k in range(1, n):
        u = k / n
        pts.append((x0 + (x1 - x0) * u + rnd.randint(-amp, amp) * (1 if y1 != y0 else 0),
                    y0 + (y1 - y0) * u + rnd.randint(-amp, amp) * (1 if x1 != x0 else 0)))
    pts.append((x1, y1)); return pts


def bolt_line(img, pts, core=WHITE, glow=L.ICE[1], edge=L.ICE[3]):
    d = ImageDraw.Draw(img)
    d.line(pts, fill=edge, width=10); d.line(pts, fill=glow, width=6); d.line(pts, fill=core, width=2)


# ---------------- A: the monogram's gold ring opens like an iris ----------------
def option_A():
    f = strike_frames(); bg = scene(0, 0, False, 0)
    radii = [52, 62, 84, 120, 170, 240, 330, 440, 570]
    for i, r in enumerate(radii):
        c = Image.new('RGBA', (UW, UH), L.NAVY)
        mask = Image.new('L', (UW, UH), 0); ImageDraw.Draw(mask).ellipse((CX - r, CY - r, CX + r, CY + r), fill=255)
        c.paste(bg, (0, 0), mask)
        d = ImageDraw.Draw(c)
        d.ellipse((CX - r - 6, CY - r - 6, CX + r + 6, CY + r + 6), outline=L.INK, width=2)
        d.ellipse((CX - r - 4, CY - r - 4, CX + r + 4, CY + r + 4), outline=L.GOLD[2], width=4)
        d.ellipse((CX - r - 4, CY - r - 4, CX + r + 4, CY + r + 4), outline=L.GOLD[0], width=1)
        if i < 2:                                   # the bolt stays for the first two frames, then is swallowed
            m = L.up(L.mono_frame(flash=2), L.MONO_K); c.alpha_composite(m, (CX - m.width // 2, CY - m.height // 2))
        f.append(c)
    return f + logo_entrance(len(radii))


# ---------------- B: a lightning bolt strikes the monogram, white flash, scene revealed ----------------
def option_B():
    f = strike_frames(); rnd = random.Random(3); bg = scene(0, 0, False, 0)
    for k in range(2):                              # bolt comes down from the top to the monogram
        c = L.splash(flash=1)
        bolt_line(c, jag(rnd, CX + rnd.randint(-40, 40), -10, CX, CY - 40, amp=22))
        f.append(c)
    f.append(Image.new('RGBA', (UW, UH), WHITE))
    f.append(Image.new('RGBA', (UW, UH), WHITE))
    for a in (0.75, 0.5, 0.25, 0.1):
        c = bg.copy(); c.alpha_composite(Image.new('RGBA', (UW, UH), (255, 255, 255, int(255 * a)))); f.append(c)
    return f + logo_entrance(8)


# ---------------- C: the navy splits along a lightning crack, halves slide apart ----------------
def option_C():
    f = strike_frames(); rnd = random.Random(11); bg = scene(0, 0, False, 0)
    crack = jag(rnd, -10, CY, UW + 10, CY, step=24, amp=14)
    for k in (0.2, 0.55, 1.0):                      # crack runs out both ways from the monogram
        c = L.splash(flash=2)
        lo, hi = CX - k * (CX + 10), CX + k * (CX + 10)
        seg = [p for p in crack if lo <= p[0] <= hi]
        if len(seg) > 1:
            bolt_line(c, seg)
        f.append(c)
    top_mask = Image.new('L', (UW, UH), 0); ImageDraw.Draw(top_mask).polygon([(-10, -10), (UW + 10, -10)] + crack[::-1], fill=255)
    navy = Image.new('RGBA', (UW, UH), L.NAVY)
    m = L.up(L.mono_frame(flash=2), L.MONO_K); navy.alpha_composite(m, (CX - m.width // 2, CY - m.height // 2))
    bolt_line(navy, crack)
    top = Image.new('RGBA', (UW, UH)); top.paste(navy, (0, 0), top_mask)
    bot_mask = top_mask.point(lambda v: 255 - v); bot = Image.new('RGBA', (UW, UH)); bot.paste(navy, (0, 0), bot_mask)
    for dpx in (6, 24, 60, 120, 200, 290):
        c = bg.copy(); c.alpha_composite(top, (0, -dpx)); c.alpha_composite(bot, (0, dpx)); f.append(c)
    return f + logo_entrance(6)


def main():
    sheets = []
    for name, fn in (('A_ring', option_A), ('B_strike', option_B), ('C_split', option_C)):
        fr = fn()
        holds = {len(fr) - 1: 900}
        L.save_gif(fr, OUTDIR + f'launch_{name}.gif', holds)
        # key frames for a contact sheet: splash, strike, 3 transition frames, logo landed, loading
        n0 = 12
        picks = [5, 9, n0 + 1, n0 + 3, n0 + 5, len(fr) - 1]
        sheets.append((name, [fr[min(i, len(fr) - 1)].convert('RGB').resize((320, 180)) for i in picks]))
        print(name, len(fr), 'frames', round(len(fr) / L.FPS, 1), 's')
    S = Image.new('RGB', (6 * 324 + 4, 3 * 204 + 4), (20, 18, 30)); d = ImageDraw.Draw(S)
    for r, (name, tiles) in enumerate(sheets):
        for k, t in enumerate(tiles):
            S.paste(t, (4 + k * 324, 24 + r * 204))
        d.text((6, 6 + r * 204), name, fill=(242, 208, 101))
    S.save(OUTDIR + 'launch_transitions_sheet.png')


if __name__ == '__main__' and len(sys.argv) == 1:
    main()


# ---------------- Final launch sequence (owner chose A, 2026-12-13) ----------------
def final_sequence():
    """Splash -> strike -> ring opens -> logo lands -> update check -> loading -> sign-in -> Tap to start."""
    f = strike_frames(); bg = scene(0, 0, False, 0)
    radii = [52, 62, 84, 120, 170, 240, 330, 440, 570]
    for i, r in enumerate(radii):
        c = Image.new('RGBA', (UW, UH), L.NAVY)
        mask = Image.new('L', (UW, UH), 0); ImageDraw.Draw(mask).ellipse((CX - r, CY - r, CX + r, CY + r), fill=255)
        c.paste(bg, (0, 0), mask); d = ImageDraw.Draw(c)
        d.ellipse((CX - r - 6, CY - r - 6, CX + r + 6, CY + r + 6), outline=L.INK, width=2)
        d.ellipse((CX - r - 4, CY - r - 4, CX + r + 4, CY + r + 4), outline=L.GOLD[2], width=4)
        d.ellipse((CX - r - 4, CY - r - 4, CX + r + 4, CY + r + 4), outline=L.GOLD[0], width=1)
        if i < 2:
            m = L.up(L.mono_frame(flash=2), L.MONO_K); c.alpha_composite(m, (CX - m.width // 2, CY - m.height // 2))
        f.append(c)
    t = len(radii)
    for i, y in enumerate([-140, -40, 60, L.LOGO_POS[1] + 10, L.LOGO_POS[1] - 4, L.LOGO_POS[1]]):
        f.append(scene(t + i, 0, y, 0))
    f.append(scene(t + 6, 0, None, 0, shake=(0, 4))); f.append(scene(t + 7, 0, None, 0, shake=(0, -2)))
    t += 8
    for i, a in enumerate((0.33, 0.66, 1.0)):
        f.append(scene(t + i, 0.0, None, a, label="Checking for updates…"))
    t += 3
    phases = [("Checking for updates…", 0.0, 0.08, 6), ("Loading…", 0.08, 0.86, 26), ("Signing in…", 0.86, 1.0, 6)]
    k = 0
    for label, p0, p1, n in phases:
        for i in range(n):
            g = -6 + (k - 10) * (L.LOGO.width + 12) / 8 if 10 <= k < 19 else None
            tip = L.TIPS[0]
            f.append(scene(t + k, p0 + (p1 - p0) * (i + 1) / n, None, 1, glint=g, label=label, tip=tip)); k += 1
    for i in range(4):
        f.append(scene(t + k + i, 1.0, None, 1, label="Ready", tip=L.TIPS[0]))
    # hand-off to the title screen (rendered mockup, same picture underneath)
    title = Image.open(L.ROOT + 'screens/29-title.png').convert('RGBA').resize((UW, UH), Image.NEAREST)
    dimt = Image.open('/private/tmp/claude-501/brand/title_dim.png').convert('RGBA').resize((UW, UH), Image.NEAREST)
    last = f[-1]
    for a in (0.25, 0.5, 0.75, 1.0):
        f.append(Image.blend(last, title, a))
    for cyc in range(2):                                   # "Tap to start" pulses (1.2 s cycle)
        for i in range(14):
            w = (1 - math.cos(2 * math.pi * i / 14)) / 2
            f.append(Image.blend(title, dimt, w))
    return f


if __name__ == '__main__' and len(sys.argv) > 1 and sys.argv[1] == 'final':
    fr = final_sequence()
    L.save_gif(fr, OUTDIR + 'boot_preview.gif')
    print('final', len(fr), 'frames', round(len(fr) / L.FPS, 1), 's')
