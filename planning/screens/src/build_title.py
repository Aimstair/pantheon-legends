# Launch flow mockups: title screen ("Tap to start"), update required, update available.
# UI spec 6.1. Base picture img/boot_scene_960.png comes from art/tools/brand/launch_transitions.py.
# Writes 29-title, _29-title-dim (pulse frame for the launch GIF), 30-update-required, 31-update-available.
import os
from build_batch2c import pnl, btn, title_banner, over
from build_screens import write, ctr, HEAD, TAIL, img, txt

BASE = img('boot_scene_960.png', 0, 0)

def corner_button(x, y, icon, label, dot=False):
    s = btn('btn_navy_48x48', x, y, 48, 48, f'<img src="img/ic/{icon}.png" style="width:32px;height:32px;image-rendering:pixelated">')
    if dot:
        s += f'<div class="t" style="left:{x + 38}px;top:{y - 4}px;width:12px;height:12px;background:#e0502a;border:2px solid var(--ink);box-sizing:border-box"></div>'
    s += ctr(x - 8, y + 50, 64, 16, label, 'L ol', 'font-size:10px;text-transform:none;color:var(--n6)')
    return s

def title(pulse=1.0):
    t = BASE
    t += ctr(0, 374, 960, 44, 'Tap to start', 'L ol', f'font-size:24px;color:var(--g4);letter-spacing:1px;opacity:{pulse}')
    t += ctr(0, 446, 960, 20, 'Tip: Tap a glowing medallion to cast an ultimate.', 'L ol', 'font-size:12px;color:var(--g3);text-transform:none')
    t += corner_button(16, 464, 'scroll32', 'Notices', dot=True)
    t += corner_button(80, 464, 'social32', 'Account')
    t += corner_button(144, 464, 'repeat32', 'Repair')
    t += ctr(704, 512, 240, 16, '<span class="N" style="font-size:10px">v1.0.0 · ID 4821 7730</span>', 'L', 'justify-content:flex-end;color:var(--n4)')
    return t

TITLE = title()
write('29-title.html', HEAD.format(t='29 Title screen') + TITLE +
      TAIL.format(tag='29 Title screen after loading (UI spec 6.1) · "Tap to start" pulses · Notices, Account, Repair · version and player ID'))
write('_29-title-dim.html', HEAD.format(t='29 Title (pulse low)') + title(0.45) + TAIL.format(tag=''))

def modal(title_text, body, versions, buttons):
    h = img(f'ui/{pnl("upd_460x220", 460, 220)}.png', 250, 155) + title_banner(310, 133, 340, title_text)
    h += ctr(272, 190, 416, 56, body, 'L', 'font-size:13px;color:var(--n6);text-transform:none;white-space:normal;text-align:center;line-height:18px')
    h += ctr(272, 250, 416, 20, versions, 'L', 'font-size:11px;color:var(--n4);text-transform:none')
    return h + buttons

req = modal('Update required',
            'A new version of Pantheon Legends is out. Update to keep playing. Your progress is saved.',
            'Your version <span class="N" style="font-size:11px">1.0.0</span> · Needed <span class="N" style="font-size:11px">1.1.0</span>',
            btn('btn_gold_200x48', 380, 298, 200, 48, 'Update', None, dark=True))
over(TITLE, req, '30-update-required', '30 Update required',
     '30 Update required (UI spec 6.1) · blocks play · no close; Back exits the app · Update opens Google Play\'s in-app update')

opt = modal('Update available',
            'A new version is ready with fixes and new content.',
            'Your version <span class="N" style="font-size:11px">1.0.0</span> · New <span class="N" style="font-size:11px">1.1.0</span>',
            btn('btn_navy_150x48', 304, 298, 150, 48, 'Later') + btn('btn_gold_150x48', 506, 298, 150, 48, 'Update', None, dark=True))
over(TITLE, opt, '31-update-available', '31 Update available',
     '31 Update available (UI spec 6.1) · once per version · Later keeps playing; Update downloads in the background')
print('ok')
