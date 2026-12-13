"""Pantheon Legends main-theme sample, composed and synthesised in code (no samples, no AI audio).
D Dorian, 100 BPM, 16 bars: lyre-arpeggio intro, chiptune lead with the motif, lyre reprise, held ending.
Writes art/wip/audio/main_theme_sample.wav (44.1 kHz, 16-bit, stereo)."""
import numpy as np, wave, os
SR = 44100; BPM = 100; BEAT = 60 / BPM; BAR = 4 * BEAT
ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..') + '/'
N_BARS = 16; total = int(SR * (N_BARS * BAR + 3))
L = np.zeros(total); R = np.zeros(total)
rng = np.random.default_rng(7)

def hz(m): return 440.0 * 2 ** ((m - 69) / 12)

def env(n, a=0.005, d=0.08, s=0.6, r=0.06):
    e = np.ones(n) * s; ia = max(1, int(a * SR)); idd = max(1, int(d * SR)); ir = max(1, int(r * SR))
    e[:ia] = np.linspace(0, 1, ia)[:n] if ia <= n else np.linspace(0, 1, n)
    if ia < n: e[ia:ia + idd] = np.linspace(1, s, idd)[:max(0, min(idd, n - ia))]
    if ir < n: e[-ir:] *= np.linspace(1, 0, ir)
    return e

def add(sig, t, pan=0.0, vol=1.0):
    i = int(t * SR); j = min(total, i + len(sig)); sig = sig[:j - i] * vol
    L[i:j] += sig * (1 - max(0, pan)); R[i:j] += sig * (1 + min(0, pan))

def square(m, dur, duty=0.5, vib=True):
    n = int(dur * SR); t = np.arange(n) / SR; f = hz(m)
    ph = f * t + (0.004 * np.sin(2 * np.pi * 5.5 * t) * f * t * (t > 0.18) if vib else 0)
    return np.where((ph % 1) < duty, 1.0, -1.0) * env(n, 0.004, 0.1, 0.55, 0.05)

def tri(m, dur):
    n = int(dur * SR); t = np.arange(n) / SR; ph = (hz(m) * t) % 1
    return (4 * np.abs(ph - 0.5) - 1) * env(n, 0.003, 0.05, 0.8, 0.03)

def pluck(m, dur, bright=0.5):
    """Karplus-Strong plucked string (lyre)."""
    n = int(dur * SR); p = int(SR / hz(m)); buf = rng.uniform(-1, 1, p); out = np.zeros(n)
    for i in range(n):
        out[i] = buf[i % p]
        buf[i % p] = 0.996 * (bright * buf[i % p] + (1 - bright) * buf[(i + 1) % p])
    return out * env(n, 0.001, 0.0, 1.0, 0.04)

def pad(ms, dur):
    n = int(dur * SR); t = np.arange(n) / SR; s = np.zeros(n)
    for m in ms:
        for det in (-0.12, 0.12):
            s += 2 * ((hz(m + det) * t) % 1) - 1
    y = np.zeros(n); a = 0.02                       # one-pole low-pass: soft
    for i in range(1, n): y[i] = y[i - 1] + a * (s[i] - y[i - 1])
    return y / len(ms) * env(n, 0.6, 0.2, 0.9, 0.6)

def kick(): n = int(0.18 * SR); t = np.arange(n) / SR; f = 120 * np.exp(-t * 25) + 40; return np.sin(2 * np.pi * np.cumsum(f) / SR) * np.exp(-t * 18)
def snare(): n = int(0.16 * SR); t = np.arange(n) / SR; w = rng.uniform(-1, 1, n); w = np.diff(w, prepend=0); return w * np.exp(-t * 22) * 0.6 + np.sin(2 * np.pi * 190 * t) * np.exp(-t * 30) * 0.4
def hat(): n = int(0.05 * SR); t = np.arange(n) / SR; w = np.diff(rng.uniform(-1, 1, n), prepend=0); return w * np.exp(-t * 80)

D3, E3, F3, G3, A3, Bb3, C4, D4, E4, F4, G4, A4, Bb4, B4, C5, Cs5, D5, E5, F5, G5, A5 = 50, 52, 53, 55, 57, 58, 60, 62, 64, 65, 67, 69, 70, 71, 72, 73, 74, 76, 77, 79, 81
CHORDS = {'Dm': [D4, F4, A4], 'C': [C4, E4, G4], 'G': [G3, B4 - 12, D4], 'Am': [A3, C4, E4], 'Bb': [Bb3, D4, F4], 'A': [A3, Cs5 - 12, E4]}
PROG = ['Dm', 'C', 'G', 'Dm',  'Dm', 'C', 'G', 'Dm',  'Dm', 'C', 'Bb', 'A',  'Dm', 'C', 'G', 'Dm']
ROOTS = {'Dm': D3, 'C': C4 - 12, 'G': G3, 'Am': A3, 'Bb': Bb3, 'A': A3}
# the motif: the one tune every cue in the game reuses
PHRASE_A = [(A4, .5), (D5, .5), (E5, .5), (F5, 1.5), (E5, .5), (D5, .5),  (C5, 1.5), (D5, .5), (A4, 2),
            (G4, .5), (A4, .5), (C5, .5), (D5, 1.5), (C5, .5), (A4, .5),  (A4, 1), (G4, .5), (F4, .5), (E4, 1), (D4, 1)]
PHRASE_B = [(A4, .5), (D5, .5), (E5, .5), (F5, 1.5), (E5, .5), (D5, .5),  (C5, 1.5), (D5, .5), (A4, 2),
            (F5, 1), (G5, 1), (A5, 1.5), (G5, .5),  (E5, 1), (Cs5, 1), (A4, 2)]

def play_melody(notes, bar0, voice, **kw):
    t = bar0 * BAR
    for m, b in notes:
        if voice == 'sq': add(square(m, b * BEAT * 0.95, duty=0.25), t, pan=-0.1, vol=0.16)
        elif voice == 'lyre': add(pluck(m, b * BEAT + 0.6, 0.55), t, pan=0.25, vol=0.5)
        elif voice == 'lyre_lo': add(pluck(m - 12, b * BEAT + 0.6, 0.5), t, pan=0.3, vol=0.38)
        t += b * BEAT

for bar, ch in enumerate(PROG):
    t0 = bar * BAR; notes = CHORDS[ch]
    add(pad([n - 12 for n in notes], BAR + 0.4), t0, vol=0.10)                  # pad under everything
    if bar < 4 or bar >= 12:                                                     # lyre arpeggios, 8ths
        seq = [notes[0], notes[1], notes[2], notes[1] + 12, notes[2], notes[1], notes[0] + 12, notes[2]]
        for k, m in enumerate(seq): add(pluck(m, 0.9, 0.6), t0 + k * BEAT / 2, pan=0.3 * (1 if k % 2 else -1), vol=0.32)
    if 4 <= bar < 12:                                                            # bass 8ths + drums
        r = ROOTS[ch]
        for k, m in enumerate([r, r, r + 12, r, r, r + 7, r + 12, r + 7]): add(tri(m - 12 if m > 52 else m, BEAT / 2 * 0.9), t0 + k * BEAT / 2, vol=0.30)
        for k in range(4):
            add(kick(), t0 + k * BEAT, vol=0.55 if k % 2 == 0 else 0)
            if k % 2: add(snare(), t0 + k * BEAT, vol=0.30)
        for k in range(8): add(hat(), t0 + k * BEAT / 2, pan=0.2, vol=0.10 if k % 2 else 0.06)
        for k in range(8): add(square(notes[k % 3] + 12, BEAT / 4 * 0.8, duty=0.125, vib=False), t0 + k * BEAT / 2 + BEAT / 4, pan=0.4, vol=0.035)  # chip arps
play_melody(PHRASE_A, 4, 'sq'); play_melody(PHRASE_B, 8, 'sq')
play_melody(PHRASE_A, 12, 'lyre'); play_melody(PHRASE_A, 12, 'lyre_lo')          # reprise on the lyre
end = N_BARS * BAR                                                                # held final chord
add(pad([D3, A3, D4, F4], 3.2), end, vol=0.16)
for k, m in enumerate([D4, F4, A4, D5]): add(pluck(m, 3.0, 0.6), end + k * 0.06, pan=0.15 * k - 0.2, vol=0.45)

mix = np.stack([L, R], 1)
for _ in range(2): mix = np.tanh(mix * 1.2) / 1.2                               # gentle glue
rms = np.sqrt(np.mean(mix ** 2)); mix *= 0.12 / rms                              # roughly -18 dBFS RMS
mix = np.clip(mix, -0.89, 0.89)                                                   # peaks under -1 dB
out = ROOT + 'art/wip/audio/main_theme_sample.wav'
with wave.open(out, 'wb') as w:
    w.setnchannels(2); w.setsampwidth(2); w.setframerate(SR); w.writeframes((mix * 32767).astype('<i2').tobytes())
print(out, round(len(mix) / SR, 1), 's, peak', round(float(np.abs(mix).max()), 2), 'rms dBFS', round(20 * np.log10(np.sqrt(np.mean(mix ** 2))), 1))
