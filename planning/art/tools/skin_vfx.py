"""Recolour a god's effects for a skin by shifting one hue band to the skin's colour.
Usage: python3 art/tools/skin_vfx.py            (does every skin in SKINS)
Writes assets/vfx/skin_<skin>/<effect>/ with the same files as the original effect.
Whites, greys, blacks and skin tones are left alone; only saturated pixels in the band move."""
import colorsys, json, os, shutil, sys
from PIL import Image, ImageSequence
ROOT = os.path.join(os.path.dirname(__file__), '..', '..', 'assets', 'vfx')
# skin id: (effects, [(hue_from, hue_to, target_hue, sat_mult, val_mult), ...])  hues in degrees
SKINS = {
 'zeus_storm_tyrant':   (['ult_aegis_storm', 'proj_zeus_bolt', 'proc_zeus_chain'],       [(150, 250, 278, 1.1, 0.95)]),
 'ra_sun_forged':       (['ult_solar_flare', 'fx_sun_smite', 'proj_ra_chakram'],          [(25, 70, 22, 1.2, 1.0)]),
 'thor_ragnarok':       (['ult_thunderstrike', 'fx_thor_arc', 'melee_thor', 'proc_mjolnir_return'], [(150, 250, 12, 1.2, 1.0)]),
 'ishtar_queen_heaven': (['ult_star_rain', 'fx_ishtar_portal', 'fx_ishtar_return', 'proj_ishtar_star'], [(0, 32, 44, 1.0, 1.05), (338, 360, 44, 1.0, 1.05), (250, 330, 224, 1.1, 1.0)]),
 'loki_rune_bound':     (['ult_loki_mischief', 'proj_loki_dagger', 'proc_loki_dodge'],    [(70, 170, 280, 1.1, 1.0)]),
}
def shift(px, bands):
    r, g, b, a = px
    if a == 0: return px
    h, s, v = colorsys.rgb_to_hsv(r/255, g/255, b/255)
    if s < 0.18: return px
    hd = h*360
    for lo, hi, to, sm, vm in bands:
        if lo <= hd <= hi:
            nr, ng, nb = colorsys.hsv_to_rgb(to/360, min(1, s*sm), min(1, v*vm))
            return (round(nr*255), round(ng*255), round(nb*255), a)
    return px
def recolour(img, bands, cache):
    im = img.convert('RGBA'); d = im.load()
    for y in range(im.height):
        for x in range(im.width):
            p = d[x, y]
            if p not in cache: cache[p] = shift(p, bands)
            d[x, y] = cache[p]
    return im
def do_gif(src, dst, bands, cache):
    g = Image.open(src); frames = []; durs = []
    for f in ImageSequence.Iterator(g):
        frames.append(recolour(f.copy(), bands, cache)); durs.append(f.info.get('duration', 80))
    frames[0].save(dst, save_all=True, append_images=frames[1:], duration=durs, loop=0, disposal=2)
for skin, (effects, bands) in SKINS.items():
    cache = {}
    for e in effects:
        s = os.path.join(ROOT, e)
        if not os.path.isdir(s): print('missing', e); continue
        dst = os.path.join(ROOT, 'skin_' + skin, e)
        if os.path.isdir(dst): shutil.rmtree(dst)
        for dp, dn, fn in os.walk(s):
            od = os.path.join(dst, os.path.relpath(dp, s)); os.makedirs(od, exist_ok=True)
            for f in fn:
                if f.endswith('.zip'): continue
                a, b = os.path.join(dp, f), os.path.join(od, f)
                if f.endswith('.gif'): do_gif(a, b, bands, cache)
                elif f.endswith('.png'): recolour(Image.open(a), bands, cache).save(b)
                else: shutil.copy(a, b)
    print(skin, 'ok', len(effects))
