# Shiny mark: a gold four-point glimmer star (ink outline, gold body with a bright gold rim light, white-hot core, glint pixels) for the corner of a shiny unit's frame.
from PIL import Image
def star(n):
    c = (n - 1) / 2; r = c - 1
    def f(x, y, s):
        dx, dy = abs(x - c) / (r * s), abs(y - c) / (r * s)
        return dx ** .6 + dy ** .6 <= 1
    im = Image.new('RGBA', (n, n)); p = im.load()
    body = {(x, y) for y in range(n) for x in range(n) if f(x, y, 1.0)}
    for (x, y) in body:
        if f(x, y, .38): p[x, y] = (255, 255, 255, 255)
        elif f(x, y, .62): p[x, y] = (255, 242, 179, 255)
        elif x + y < 2 * c: p[x, y] = (242, 208, 101, 255)       # lit upper-left half
        else: p[x, y] = (212, 160, 42, 255)
    for y in range(n):
        for x in range(n):
            if (x, y) not in body and any((x + a, y + b) in body for a in (-1, 0, 1) for b in (-1, 0, 1)):
                p[x, y] = (13, 11, 20, 255)
    if n >= 27:                                # small glint cross off the upper-right tip
        g = int(c + r * .55); h = int(c - r * .55)
        for a, b in ((0, 0), (1, 0), (-1, 0), (0, 1), (0, -1)):
            if 0 <= g + a < n and 0 <= h + b < n and p[g + a, h + b][3] == 0: p[g + a, h + b] = (255, 255, 255, 255)
    return im
for n in (19, 27, 35): star(n).save(f'img/ui/shiny_mark_{n}.png')
print('ok')
