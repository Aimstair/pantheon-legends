# Crack overlays for released (auto-released to Essence) copies: dark fissures with a pale edge, branching from an impact point.
import random, math
from PIL import Image, ImageDraw
def crack(name, w, h, cx, cy, n, seed, width=2):
    random.seed(seed); im = Image.new('RGBA', (w, h)); d = ImageDraw.Draw(im)
    def branch(x, y, ang, length, depth):
        pts = [(x, y)]
        for _ in range(int(length / 6)):
            ang += random.uniform(-.45, .45); x += math.cos(ang) * 6; y += math.sin(ang) * 6; pts.append((x, y))
            if depth < 2 and random.random() < .12: branch(x, y, ang + random.choice((-1, 1)) * random.uniform(.5, 1.1), length * .45, depth + 1)
        d.line([(a + 1, b + 1) for a, b in pts], fill=(255, 255, 255, 150), width=width)
        d.line(pts, fill=(13, 11, 20, 235), width=width)
    for k in range(n): branch(cx, cy, k * 2 * math.pi / n + random.uniform(-.3, .3), random.uniform(.55, 1.0) * max(w, h) * .7, 0)
    for r in (5, 9): d.ellipse((cx - r, cy - r, cx + r, cy + r), outline=(13, 11, 20, 200), width=1)
    im.save(f'img/ui/{name}.png')
crack('crack_card', 300, 372, 168, 150, 7, 3)
crack('crack_56', 56, 56, 30, 24, 5, 9, 1)
crack('crack_72', 72, 72, 38, 30, 5, 11, 1)
print('cracks ok')
