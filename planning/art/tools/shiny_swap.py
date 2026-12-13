"""Shiny colour swap (style guide §6). Maps each PL-49 ramp to a contrasting ramp, step for step.
Outline, neutrals (marble, white hair, steel) and skin are kept, so the unit stays recognisable.
Usage: python3 shiny_swap.py <in.png> <out.png>   or   python3 shiny_swap.py --all   (units + pets in assets/)"""
import sys, os, glob
from PIL import Image

RAMPS = {   # dark -> light, from art/palette/pl49.hex
    'gold':      ['5e3d0f', '9a6a1c', 'd4a02a', 'f2d065', 'fff2b3'],
    'iron':      ['2b3440', '4a5868', '7a8a9c'],
    'ice':       ['3a6f9e', '6fb2e0', 'bfe8ff'],
    'sand':      ['7a5534', 'b8895a', 'e0c08f'],
    'turquoise': ['0f6b6b', '22a8a0', '7ee8d6'],
    'lapis':     ['142a6b', '2a4fb8', '5c86e8'],
    'bronze':    ['5a2e14', '8f5527', 'c4823e'],
    'flame':     ['5c1414', 'a3261e', 'e0502a', 'ff9a3c'],
    'foliage':   ['1d3b22', '2f6b34', '5aa848', 'a8dc6a'],
    'abyss':     ['2a1240', '52206e', '8a3fb0', 'c98ce8'],
}
# default shiny table: every accent ramp goes to a contrasting one (gold <-> ice, red -> teal, blues -> violet...)
SWAP = {
    'gold':      ['142a6b', '3a6f9e', '6fb2e0', 'bfe8ff', 'ffffff'],   # gold trim -> ice / silver-blue
    'iron':      ['5e3d0f', '9a6a1c', 'd4a02a'],                       # iron armour -> gold
    'ice':       ['9a6a1c', 'f2d065', 'fff2b3'],                       # frost -> gold
    'sand':      ['52206e', '8a3fb0', 'c98ce8'],                       # sandstone cloth -> violet
    'turquoise': ['a3261e', 'e0502a', 'ff9a3c'],                       # faience -> flame
    'lapis':     ['2a1240', '52206e', '8a3fb0'],                       # lapis -> deep violet
    'bronze':    ['4a5868', '7a8a9c', 'b3abc0'],                       # bronze -> silver
    'flame':     ['0f6b6b', '22a8a0', '7ee8d6', 'bfe8ff'],             # red cloth / fire -> teal
    'foliage':   ['2a1240', '52206e', '8a3fb0', 'c98ce8'],             # green -> violet
    'abyss':     ['5e3d0f', '9a6a1c', 'd4a02a', 'f2d065'],             # void purple -> gold
}
def rgb(h): return tuple(int(h[i:i + 2], 16) for i in (0, 2, 4))
MAP = {}
for k, src in RAMPS.items():
    for i, h in enumerate(src): MAP[rgb(h)] = rgb(SWAP[k][i])

def swap(src, dst):
    im = Image.open(src).convert('RGBA'); px = im.load()
    for y in range(im.height):
        for x in range(im.width):
            r, g, b, a = px[x, y]
            if a and (r, g, b) in MAP: px[x, y] = MAP[(r, g, b)] + (a,)
    im.save(dst)

if __name__ == '__main__':
    if sys.argv[1:] == ['--all']:
        root = os.path.join(os.path.dirname(__file__), '..', '..', 'assets')
        n = 0
        for f in sorted(glob.glob(os.path.join(root, 'units', 'unit_*.png')) + glob.glob(os.path.join(root, 'pets', 'pet_*.png'))):
            if f.endswith('_shiny.png'): continue
            swap(f, f[:-4] + '_shiny.png'); n += 1
        print(n, 'shiny sprites written')
    else:
        swap(sys.argv[1], sys.argv[2])
