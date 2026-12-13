"""Builds art/asset-manifest.md from what is in assets/.

Run from the project root:  python3 art/tools/build_manifest.py
Every shipped file gets one row: path, size, frames, source, status.
The "Still to make" section at the bottom is kept in PLANNED below.
"""
import json
import os
from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
A = os.path.join(ROOT, "assets")

GROUPS = [
    ("units", "Units: battle sprites 128 px, showcases 256 px, shiny swaps", "PixelLab Pro (style v2); shiny = script colour swap"),
    ("enemies", "Enemies 128 px", "PixelLab Pro"),
    ("bosses", "Bosses 256 / 336 px", "PixelLab Pro (Primordials mirrored from showcases)"),
    ("pets", "Pets 64 px plus shiny swaps", "PixelLab Pro; shiny = script colour swap"),
    ("backgrounds", "Battle backgrounds 800 x 360", "PixelLab Pro, extended by script"),
    ("icons", "Icons 32 px", "PixelLab (batch objects)"),
    ("ui", "UI kit pieces", "PixelLab Pro UI tool; medallion hollowed by script"),
    ("comics", "Comic panels 320 x 180 (prologue)", "PixelLab Pro; text added by the engine, preview `art/tools/comic_preview.py`"),
    ("brand", "Brand: logo, app icons, feature graphic", "Scripted lettering; icon busts PixelLab Pro; composed by `art/tools/brand/`"),
    ("fonts", "Fonts", "Google Fonts, SIL OFL 1.1 (assets/LICENSES.md)"),
    ("audio/music", "Music: 25 cues, Ogg plus loop-point JSON", "ElevenLabs Music (Starter plan); cut and levelled by `art/tools/audio/finalize.py`; details `art/audio.md`"),
    ("audio/sfx", "Sound effects: 130 sounds, Ogg plus `sfx_manifest.json`", "ElevenLabs sound effects and code synthesis (`art/tools/audio/`); details `art/audio.md`"),
]

# Not made yet. Status: Planned (needs work), On hold (owner decision), Engine (built in code, no file).
PLANNED = [
    ("Unit portraits: head-and-shoulders crop per unit (38 + shinies)", "`assets/portraits/portrait_<id>.png`, 64 x 64", "Planned", "Script crop from the battle sprites, then hand-clean"),
    ("Pet, enemy and boss headshots for tiles and the Modes enemy frame", "`assets/portraits/`", "Planned", "Script crop"),
    ("Tier frames: grey, bronze, silver, gold, prismatic (4-frame)", "`assets/ui/frame_tier_<1-5>.png`, 64 x 64 and 64 x 76", "Planned", "PixelLab UI tool or script from the kit colours"),
    ("Buttons: pressed states (2 frames each)", "`assets/ui/ui_button_pressed.png` etc.", "Planned", "Script (darken + 1 px shift)"),
    ("Red dot 7 x 7, pointer finger (4-frame tap loop), lock badge, shiny star badge", "`assets/ui/`", "Planned", "Hand-drawn pixels (pixelart workbench, free)"),
    ("Damage-number bitmap font 7 x 10 (white, gold, green, ice-blue)", "`assets/fonts/dmg_digits.png` + `.json`", "Planned", "Hand-drawn pixels"),
    ("Menu backdrops (2 darkest ramp steps of each chapter scene)", "`assets/backgrounds/menu_<chapter>.png`", "Planned", "Script from the battle backgrounds"),
    ("Store screenshots (8 phone + 4 tablet) and the promo video", "dev machine, from the real build", "Planned", "Shot list, caption template and video cut in `ops/store-listing.md` §6–7"),
    ("Comic panels: 23 left (20 chapter intros + 3 event vignette), 320 x 180; the 3 prologue panels are made", "`assets/comics/<chapter>_<n>.png`", "On hold", "About 230 credits after the 2027-01-12 refill (owner: chapters later) (script in `design/strings.md` §10)"),
    ("Infinite dusk tint, Legend tints, cloud drift, screen dim, floating labels, projectile flight and trails", "none", "Engine", "Drawn in code (style guide §8.2, `art/vfx-list.md` §0)"),
    ("Owner touch-up edits on AI art (style guide §10 item 9: human edits for ownership)", "units, enemies, bosses, pets first", "Planned", "Owner, in Aseprite: small redraws per sprite, noted in `assets/LICENSES.md`; the scripted pass is done"),
]


def size(p):
    try:
        with Image.open(p) as im:
            return f"{im.width} x {im.height}"
    except Exception:
        return "-"


def main():
    out = []
    w = out.append
    w("# Asset manifest — Pantheon Legends")
    w("")
    w("**Status:** **Approved v1.0** (owner 2026-12-13) · built by `art/tools/build_manifest.py` (rerun after any asset change).")
    w("")
    w("Every file the game ships, where it came from and how finished it is. Provenance (prompt, job id, credits) for each AI file is in `art/provenance.md`; licences in `assets/LICENSES.md`.")
    w("")
    w("**Status key:** *Cleaned* = owner-approved and through the scripted hand-finish pass (style guide §10 items 1–7 and 10, checked by `art/tools/finish_audit.py`; results in `art/finish_audit.json`); the owner's own touch-up edits (item 9) are still to be made · *Final* = cleaned plus the owner's edits · *Generated* = not yet through the pass · *Planned* · *On hold* · *Engine* = drawn in code, no file.")
    w("")
    CLEANED = {"units", "enemies", "bosses", "pets", "backgrounds", "icons", "ui", "comics", "brand"}
    counts = {}
    w("## 1. Summary")
    w("")
    summary_at = len(out)
    w("")
    for folder, title, source in GROUPS:
        d = os.path.join(A, folder)
        files = sorted(f for f in os.listdir(d) if not f.startswith("."))
        counts[title] = len(files)
        w(f"## {title}")
        w("")
        w(f"Folder `assets/{folder}/` · source: {source}")
        w("")
        w("| File | Size (px) | Status |")
        w("|---|---|---|")
        for f in files:
            st = "Final" if folder == "fonts" else ("Cleaned" if folder in CLEANED else "Generated")
            sz = f"{os.path.getsize(os.path.join(d, f)) // 1024} KB" if folder.startswith("audio") else size(os.path.join(d, f))
            w(f"| `{f}` | {sz} | {st} |")
        w("")
    # effects
    vd = os.path.join(A, "vfx")
    rows = []
    for e in sorted(os.listdir(vd)):
        p = os.path.join(vd, e)
        if not os.path.isdir(p):
            continue
        js = [f for f in os.listdir(p) if f.endswith(".json")]
        if js:
            j = json.load(open(os.path.join(p, js[0])))
            m = j.get("meta", {})
            n = len(j.get("frames", []))
            fs = m.get("frameTags", [{}])
            anchor = m.get("anchor", {})
            rows.append((e, n, f"{anchor.get('kind', '?')} {anchor.get('x', '?')},{anchor.get('y', '?')}", "sheet + GIF + game pack"))
        else:
            k = len([f for f in os.listdir(p) if f.endswith(".png")])
            rows.append((e, "-", "-", f"{k} icon PNGs"))
    counts["Battle effects"] = len(rows)
    w("## Battle effects")
    w("")
    w("Folder `assets/vfx/<id>/`: `<name>.png` sprite sheet, `<name>.json` frame data (anchor = where the unit's feet sit on the sheet), `<name>.gif` preview, `pack/` game pack (whole effect, behind-sprite and in-front clips, one clip per part, `manifest.json` with anchor offsets). What each effect is for: `art/vfx-list.md`. Source: PixelLab VFX workbench (free); myth objects from PixelLab Pro.")
    w("")
    w("| Effect id | Frames | Anchor on sheet | Files | Status |")
    w("|---|---|---|---|---|")
    for e, n, a, f in rows:
        w(f"| `{e}` | {n} | {a} | {f} | Generated |")
    w("")
    w("## Still to make")
    w("")
    w("| Asset | Files | Status | How |")
    w("|---|---|---|---|")
    for a, f, s, h in PLANNED:
        w(f"| {a} | {f} | {s} | {h} |")
    w("")
    total = sum(counts.values())
    summ = ["| Group | Files |", "|---|---|"] + [f"| {k} | {v} |" for k, v in counts.items()] + [f"| **Total shipped so far** | **{total}** (effects counted as one folder each) |"]
    summ.append("")
    summ.append(f"Still to make: {sum(1 for p in PLANNED if p[2] == 'Planned')} items planned, {sum(1 for p in PLANNED if p[2] == 'On hold')} on hold (comic panels), {sum(1 for p in PLANNED if p[2] == 'Engine')} engine-drawn. Audio rules and triggers are in `art/audio.md` (B4).")
    out[summary_at:summary_at] = summ
    open(os.path.join(ROOT, "art", "asset-manifest.md"), "w", encoding="utf-8").write("\n".join(out) + "\n")
    print(total, counts)


if __name__ == "__main__":
    main()
