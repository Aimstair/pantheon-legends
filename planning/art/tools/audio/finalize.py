"""Finish generated music for the game: trim, find a seamless bar-length loop, normalise loudness, export Ogg Vorbis.

python3 art/tools/audio/finalize.py loop  <in.mp3> <name>     # battle loops: whole file loops
python3 art/tools/audio/finalize.py once  <in.mp3> <name>     # themes / stingers: play once
Targets (art/audio plan): -18 LUFS integrated, true peak <= -1 dBTP, 44.1 kHz stereo Ogg Vorbis.
Writes assets/audio/music/<name>.ogg, a JSON sidecar, and for loops art/wip/audio/<name>_seam_test.wav
(the last 6 s of the loop followed by its first 6 s, so the join can be checked by ear).
"""
import sys, os, json
import numpy as np, soundfile as sf, pyloudnorm as pyln
from scipy.signal import resample_poly

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..') + '/'
OUT = ROOT + 'assets/audio/music/'; WIP = ROOT + 'art/wip/audio/'
TARGET, CEIL = -18.0, -1.0


def true_peak_db(x):
    up = resample_poly(x, 4, 1, axis=0)
    return 20 * np.log10(np.abs(up).max() + 1e-12)


def normalise(x, sr):
    meter = pyln.Meter(sr); l = meter.integrated_loudness(x)
    y = x * 10 ** ((TARGET - l) / 20)
    tp = true_peak_db(y)
    if tp > CEIL:                                    # soft-knee limit only the overs
        g = 10 ** ((CEIL - 0.3) / 20); y = np.tanh(y / g) * g
    return y, l, meter.integrated_loudness(y), true_peak_db(y)


def spec_frames(m, sr, n=2048, hop=512):
    w = np.hanning(n); F = []
    for i in range(0, len(m) - n, hop):
        F.append(np.log1p(np.abs(np.fft.rfft(m[i:i + n] * w))[:256]))
    return np.array(F)


def find_loop(x, sr, bpm):
    """Search loop start (bar lines in the first 35 %) and loop end (bar lines in the last 35 %)
    for the pair whose following 2 s sound most alike. Audio before the start is an intro played once."""
    m = x.mean(1); hop = 512; S = spec_frames(m, sr)
    bar = 4 * 60 / bpm; bar_f = bar * sr / hop
    env = np.array([np.sum(m[i:i + hop] ** 2) for i in range(0, int(sr * bar), hop)])
    first = int(np.argmax(np.diff(env, prepend=0) > env.max() * 0.2))          # first downbeat (frames)
    W = int(2.0 * sr / hop); n = len(S); best = None
    starts = [int(round(first + k * bar_f)) for k in range(0, 200) if first + k * bar_f < 0.35 * n]
    for s_f in starts:
        ref = S[s_f:s_f + W]
        for nb in range(1, 400):
            e0 = s_f + nb * bar_f
            if e0 < 0.65 * n: continue
            if e0 + W + 8 > n: break
            for de in range(-6, 7):
                e_f = int(round(e0)) + de
                if e_f + W > n: continue
                dist = np.mean((S[e_f:e_f + W] - ref) ** 2)
                if best is None or dist < best[0]: best = (dist, s_f, e_f, nb)
    dist, s_f, e_f, nb = best; s, e = s_f * hop, e_f * hop
    win = 4096; a = m[s:s + win]; bestc = (-1, e)
    for d in range(-hop, hop + 1, 4):
        b = m[e + d:e + d + win]
        if len(b) < win: continue
        c = np.dot(a, b) / (np.linalg.norm(a) * np.linalg.norm(b) + 1e-9)
        if c > bestc[0]: bestc = (c, e + d)
    typical = np.mean([np.mean((S[i:i + W] - S[i + int(round(bar_f)):i + int(round(bar_f)) + W]) ** 2) for i in range(s_f, min(n - W - int(bar_f), s_f + 400), 40)])
    return s, bestc[1], nb, dist, typical, bestc[0]


def make_loop(x, s, e, xf=2048):
    """Keep the intro, end the file at the loop end; the last xf samples crossfade into what leads up to the
    loop start, so the jump from loop end back to loop start is continuous."""
    if s >= xf:
        y = x[:e].copy(); fi = np.sin(np.linspace(0, np.pi / 2, xf))[:, None]; fo = np.cos(np.linspace(0, np.pi / 2, xf))[:, None]
        y[e - xf:e] = x[e - xf:e] * fo + x[s - xf:s] * fi
        return y
    y = x[s:e].copy(); fi = np.sin(np.linspace(0, np.pi / 2, xf))[:, None]; fo = np.cos(np.linspace(0, np.pi / 2, xf))[:, None]
    y[:xf] = x[s:s + xf] * fi + x[e:e + xf] * fo
    return y


def trim_once(x, sr):
    m = np.abs(x).max(1); thr = 10 ** (-60 / 20)
    idx = np.where(m > thr)[0]
    if len(idx) == 0: raise SystemExit('silent file: regenerate it')
    a, b = idx[0], min(len(x), idx[-1] + int(0.5 * sr))
    y = x[a:b].copy(); n = int(0.3 * sr); y[-n:] *= np.linspace(1, 0, n)[:, None]
    return y


def export(y, sr, name, meta):
    os.makedirs(OUT, exist_ok=True)
    # libsndfile's Vorbis writer can crash on one big write; feed it in blocks
    with sf.SoundFile(OUT + name + '.ogg', 'w', sr, y.shape[1], format='OGG', subtype='VORBIS', compression_level=0.72) as fh:
        for i in range(0, len(y), 4096):
            fh.write(np.ascontiguousarray(y[i:i + 4096]))
    meta.update(file=f'assets/audio/music/{name}.ogg', sample_rate=sr, seconds=round(len(y) / sr, 3), kb=os.path.getsize(OUT + name + '.ogg') // 1024)
    json.dump(meta, open(OUT + name + '.json', 'w'), indent=1)
    return meta


def main():
    mode, src, name = sys.argv[1:4]; bpm = float(sys.argv[4]) if len(sys.argv) > 4 else None
    x, sr = sf.read(src)
    if mode == 'loop':
        s, e, nb, dist, typ, corr = find_loop(x, sr, bpm)
        y = make_loop(x, s, e); ls = s if s >= 2048 else 0
        y, l0, l1, tp = normalise(y, sr)
        meta = export(y, sr, name, dict(kind='loop', source=os.path.relpath(src, ROOT), bpm=bpm, bars=nb, loop_start=ls, loop_end=len(y),
                                         loop_start_s=round(ls / sr, 3), note='play from 0; at loop_end jump to loop_start (sample frames)',
                                         seam_spectral_distance=round(float(dist), 3), typical_distance_one_bar_apart=round(float(typ), 3),
                                         seam_waveform_correlation=round(float(corr), 3), lufs_in=round(l0, 1), lufs=round(l1, 1), true_peak_db=round(tp, 2)))
        k = 6 * sr; test = np.concatenate([y[-k:], y[ls:ls + k]])
        sf.write(WIP + name + '_seam_test.wav', test, sr)
    else:
        y = trim_once(x, sr); y, l0, l1, tp = normalise(y, sr)
        meta = export(y, sr, name, dict(kind='once', source=os.path.relpath(src, ROOT), lufs_in=round(l0, 1), lufs=round(l1, 1), true_peak_db=round(tp, 2)))
    print(json.dumps(meta))


if __name__ == '__main__':
    main()
