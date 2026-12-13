"""Finish every sound effect: mono, trim silence, level by mix class, pitch round-robins, Ogg Vorbis, manifest.
python3 art/tools/audio/finalize_sfx.py   (sources: art/wip/audio/sfx/*.mp3 from ElevenLabs, *.wav from sfx_synth.py)
Writes assets/audio/sfx/<id>[_n].ogg and assets/audio/sfx/sfx_manifest.json."""
import os, sys, json, glob
import numpy as np, soundfile as sf
from scipy.signal import resample_poly
ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..') + '/'
SRC = ROOT + 'art/wip/audio/sfx/'; OUT = ROOT + 'assets/audio/sfx/'
sys.path.insert(0, ROOT + 'art/prompts/sfx'); from sfx_11 import SFX
LEVEL = {'ui': -24, 'reward': -20, 'combat': -18, 'signature': -16}          # dBFS RMS of the active part
PRIORITY = {'boss': 0, 'raid': 0, 'ult': 1, 'layer': 1, 'chain': 1, 'summon': 1, 'revive': 1, 'evolution': 1, 'ascension': 1,
            'ally': 2, 'wave': 2, 'hit_crit': 2, 'st': 3, 'hit': 3, 'elem': 3, 'enemy': 3, 'dodge': 3, 'pet': 3, 'atk': 4, 'cs_': 1, 'sig_boss': 0, 'sig_elite': 2, 'sig_pet': 3, 'sig_': 1}
UI_SYNTH = ('ui_', 'summon_auto_tick', 'summon_skip', 'node_select', 'speed_toggle', 'auto_toggle', 'raid_timer_beep')
SIGN_SYNTH = ('chain_link',)
COMBAT_SYNTH = ('hit_flesh',)


def cls_of(name):
    if name in SFX: return SFX[name][2]
    if name.startswith(UI_SYNTH): return 'ui'
    if name.startswith(SIGN_SYNTH): return 'signature'
    if name.startswith(COMBAT_SYNTH): return 'combat'
    return 'reward'


def prio(name, c):
    for k in sorted(PRIORITY, key=len, reverse=True):
        if name.startswith(k): return PRIORITY[k]
    return {'ui': 2, 'reward': 2, 'combat': 3, 'signature': 1}[c]


def trim(x, sr):
    a = np.abs(x); on = np.where(a > 10 ** (-45 / 20) * a.max())[0]
    if len(on) == 0: return None
    s = max(0, on[0] - int(0.005 * sr)); e = min(len(x), np.where(a > 10 ** (-60 / 20) * a.max())[0][-1] + 1)
    y = x[s:e].copy(); f = min(len(y) // 4, int(0.02 * sr)); y[-f:] *= np.linspace(1, 0, f)
    return y


def level(y, c):
    act = y[np.abs(y) > 0.05 * np.abs(y).max()]
    g = 10 ** ((LEVEL[c] - 20 * np.log10(np.sqrt(np.mean(act ** 2)) + 1e-9)) / 20); y = y * g
    pk = np.abs(y).max()
    if pk > 10 ** (-1 / 20): y = np.tanh(y / 0.85) * 0.85                 # soft-limit only the overs
    return y


def write(path, y, sr):
    with sf.SoundFile(path, 'w', sr, 1, format='OGG', subtype='VORBIS', compression_level=0.8) as fh:
        for i in range(0, len(y), 4096): fh.write(np.ascontiguousarray(y[i:i + 4096]))


def main():
    os.makedirs(OUT, exist_ok=True); man = {}; missing = []
    srcs = {os.path.splitext(os.path.basename(f))[0]: f for f in glob.glob(SRC + '*.mp3') + glob.glob(SRC + '*.wav')}
    for name in list(SFX) + [n for n in srcs if n not in SFX]:
        if name not in srcs: missing.append(name); continue
        x, sr = sf.read(srcs[name])
        if x.ndim > 1: x = x.mean(1)
        if sr != 44100: x = resample_poly(x, 44100, sr); sr = 44100
        y = trim(x, sr)
        if y is None: missing.append(name + ' (silent)'); continue
        c = cls_of(name); y = level(y, c)
        n_var = SFX[name][1] if name in SFX else 1
        files = []
        for k, ratio in enumerate([1.0, 0.95, 1.05][:n_var]):
            v = y if ratio == 1.0 else resample_poly(y, 100, int(round(100 * ratio)))      # pitch shift by resampling
            fn = f'{name}.ogg' if n_var == 1 else f'{name}_{k + 1}.ogg'
            write(OUT + fn, v.astype(np.float32), sr); files.append('assets/audio/sfx/' + fn)
        p = prio(name, c)
        man[name] = dict(files=files, mix_class=c, priority=p, max_instances={0: 1, 1: 1, 2: 2, 3: 3, 4: 3}[p],
                         retrigger_ms=40 if c == 'combat' else (60 if c == 'ui' else 0), seconds=round(len(y) / sr, 3),
                         source='ElevenLabs sound effects' if name in SFX else 'synthesised: art/tools/audio/sfx_synth.py',
                         pitch_jitter=0.03 if c == 'combat' else 0.0, gain_jitter_db=1.5 if c == 'combat' else 0.0)
    json.dump(dict(rules='art/audio.md', levels_dbfs_rms=LEVEL, sounds=man), open(OUT + 'sfx_manifest.json', 'w'), indent=1)
    nfiles = sum(len(v['files']) for v in man.values()); kb = sum(os.path.getsize(ROOT + f) for v in man.values() for f in v['files']) // 1024
    print(len(man), 'sounds,', nfiles, 'files,', kb, 'KB; missing:', missing)


if __name__ == '__main__':
    main()
