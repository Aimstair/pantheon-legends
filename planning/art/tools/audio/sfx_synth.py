"""Retro UI / reward / chain sounds synthesised in code (sfxr-style), tuned to the soundtrack's D Dorian.
python3 art/tools/audio/sfx_synth.py  -> art/wip/audio/sfx/<id>.wav (44.1 kHz mono)"""
import numpy as np, soundfile as sf, os
SR = 44100
ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..') + '/'
OUT = ROOT + 'art/wip/audio/sfx/'
rng = np.random.default_rng(3)
NOTE = {'C': 0, 'D': 2, 'E': 4, 'F': 5, 'G': 7, 'A': 9, 'B': 11}
def hz(n):                                   # 'D5', 'F#4'
    k = NOTE[n[0]] + (1 if '#' in n else 0); o = int(n[-1]); return 440 * 2 ** ((k + 12 * (o + 1) - 69) / 12)


def osc(wave, f0, dur, f1=None, duty=0.5, vib=0.0, vib_hz=6.0):
    n = int(dur * SR); t = np.arange(n) / SR
    f = np.full(n, f0) if f1 is None else f0 * (f1 / f0) ** (t / dur)        # exponential slide
    if vib: f = f * (1 + vib * np.sin(2 * np.pi * vib_hz * t))
    ph = np.cumsum(f) / SR
    if wave == 'square': return np.where(ph % 1 < duty, 1.0, -1.0)
    if wave == 'tri': return 4 * np.abs(ph % 1 - 0.5) - 1
    if wave == 'saw': return 2 * (ph % 1) - 1
    if wave == 'sine': return np.sin(2 * np.pi * ph)
    if wave == 'noise':                                                       # pitched noise: sample-and-hold
        step = np.floor(ph * 2).astype(int); vals = rng.uniform(-1, 1, step.max() + 2); return vals[step]


def env(n, a=0.002, d=None, punch=0.0, curve=2.0):
    t = np.linspace(0, 1, n); ia = max(1, int(a * SR))
    e = (1 - t) ** curve; e[:ia] *= np.linspace(0, 1, ia)
    if punch: e[:int(0.03 * SR)] *= 1 + punch
    return e


def lowpass(x, cut):
    a = 1 - np.exp(-2 * np.pi * cut / SR); y = np.zeros_like(x); acc = 0.0
    for i, v in enumerate(x): acc += a * (v - acc); y[i] = acc
    return y


def crush(x, bits=6): q = 2 ** bits; return np.round(x * q) / q


def blip(f0, dur, wave='square', f1=None, duty=0.5, a=0.002, curve=2.0, punch=0.0, vib=0.0):
    s = osc(wave, f0, dur, f1, duty, vib); return s * env(len(s), a, curve=curve, punch=punch)


def seq(notes, step, wave='square', dur=None, duty=0.25, curve=1.6, gap=0.0, vib=0.0):
    """Chiptune jingle: notes are names or (name, beats) tuples; returns one buffer."""
    parts = []
    for nt in notes:
        name, beats = (nt, 1) if isinstance(nt, str) else nt
        d = step * beats; tone = blip(hz(name), (dur or d) if dur else d * 0.95, wave, duty=duty, curve=curve, vib=vib)
        buf = np.zeros(int(d * SR)); buf[:min(len(buf), len(tone))] += tone[:len(buf)]; parts.append(buf)
    return np.concatenate(parts)


def mix(*layers):
    n = max(len(l) + int(at * SR) for l, at in layers); out = np.zeros(n)
    for l, at in layers:
        i = int(at * SR); out[i:i + len(l)] += l[:n - i]
    return out


def tail(x, sec=0.25):                       # cheap echo tail so jingles don't stop dead
    d = int(0.09 * SR); y = np.concatenate([x, np.zeros(max(int(sec * SR), 3 * d))])
    for k, g in ((1, 0.35), (2, 0.15), (3, 0.06)):
        y[k * d:k * d + len(x)] += x * g
    return y


SOUNDS = {
 # UI
 'ui_tap':          lambda: blip(1800, 0.035, 'square', f1=1400, duty=0.25, curve=3),
 'ui_back':         lambda: blip(900, 0.06, 'square', f1=600, duty=0.25, curve=2.5),
 'ui_tab':          lambda: mix((blip(1300, 0.03, 'square', duty=0.25, curve=3), 0), (blip(1750, 0.03, 'square', duty=0.25, curve=3), 0.035)),
 'ui_open':         lambda: lowpass(blip(500, 0.12, 'saw', f1=1500, curve=1.5), 5000),
 'ui_close':        lambda: lowpass(blip(1400, 0.1, 'saw', f1=450, curve=1.5), 5000),
 'ui_popup':        lambda: tail(seq(['A5', 'D6'], 0.05, duty=0.25), 0.15),
 'ui_toggle_on':    lambda: mix((blip(900, 0.04, 'square', duty=0.25), 0), (blip(1350, 0.05, 'square', duty=0.25), 0.04)),
 'ui_toggle_off':   lambda: mix((blip(1350, 0.04, 'square', duty=0.25), 0), (blip(900, 0.05, 'square', duty=0.25), 0.04)),
 'ui_error':        lambda: mix((blip(220, 0.09, 'square', duty=0.5, curve=0.6), 0), (blip(185, 0.14, 'square', duty=0.5, curve=0.8), 0.1)),
 'ui_insufficient': lambda: mix((blip(330, 0.07, 'tri', curve=0.8), 0), (blip(262, 0.07, 'tri', curve=0.8), 0.08), (blip(220, 0.12, 'tri', curve=1), 0.16)),
 'ui_panel_advance':lambda: lowpass(blip(700, 0.08, 'noise', f1=2600, curve=2) * 0.6, 7000),
 'ui_scroll_tick':  lambda: blip(2400, 0.015, 'square', duty=0.125, curve=4) * 0.6,
 'ui_confirm_hold': lambda: blip(300, 0.9, 'square', f1=1200, duty=0.25, a=0.02, curve=0.3, vib=0.01),
 'ui_text_tick':    lambda: blip(1100, 0.02, 'square', duty=0.25, curve=3) * 0.5,
 # rewards / economy
 'reward_small':    lambda: tail(seq(['D6', 'A6'], 0.06, duty=0.25)),
 'reward_big':      lambda: tail(seq(['D5', 'F5', 'A5', 'D6', ('A6', 3)], 0.06, duty=0.25), 0.35),
 'currency_tick':   lambda: blip(2600, 0.025, 'square', f1=3200, duty=0.25, curve=3) * 0.7,
 'currency_end':    lambda: tail(mix((blip(hz('A6'), 0.08, 'square', duty=0.25), 0), (blip(hz('D7'), 0.18, 'square', duty=0.25, curve=1.2), 0.07))),
 'coin_pickup':     lambda: mix((blip(hz('B5'), 0.05, 'square', duty=0.25), 0), (blip(hz('E6'), 0.16, 'square', duty=0.25, curve=1.5), 0.05)),
 'unlock':          lambda: tail(mix((lowpass(blip(200, 0.08, 'noise', curve=2), 3000), 0), (seq(['D5', 'A5', 'D6'], 0.07, duty=0.5), 0.06)), 0.3),
 'badge_dot':       lambda: blip(hz('A6'), 0.05, 'sine', curve=2) * 0.8,
 'quest_complete':  lambda: tail(seq(['G5', 'A5', 'C6', ('D6', 3)], 0.07, duty=0.25), 0.3),
 'achievement':     lambda: tail(seq(['D5', 'A5', 'D6', 'F6', 'E6', 'C6', ('D6', 4)], 0.075, duty=0.25, vib=0.004), 0.4),
 'login_stamp':     lambda: mix((lowpass(blip(140, 0.12, 'noise', curve=3), 1800) * 1.2, 0), (blip(hz('D6'), 0.12, 'square', duty=0.25), 0.04)),
 'login_day7':      lambda: tail(seq(['D5', 'F5', 'A5', 'C6', 'D6', 'F6', ('A6', 4)], 0.065, duty=0.25), 0.45),
 'pass_tier_up':    lambda: tail(seq(['A5', 'B5', 'C6', ('D6', 3)], 0.06, duty=0.25), 0.3),
 'purchase_ok':     lambda: tail(seq(['D6', 'F6', ('A6', 2)], 0.06, wave='tri'), 0.3),
 'market_listed':   lambda: tail(seq(['A5', ('D6', 2)], 0.06, wave='tri'), 0.2),
 'market_sold':     lambda: tail(mix((seq(['E6', 'A6'], 0.05, duty=0.25), 0), (blip(hz('D7'), 0.2, 'square', duty=0.25, curve=1.3), 0.1)), 0.3),
 # progression
 'level_up':        lambda: tail(seq(['D5', 'E5', 'F5', 'G5', 'A5', 'B5', 'C6', ('D6', 4)], 0.04, duty=0.25), 0.4),
 'gear_ascend':     lambda: tail(mix((blip(400, 0.4, 'saw', f1=1600, a=0.01, curve=0.8) * 0.5, 0), (seq(['A5', ('D6', 3)], 0.08, duty=0.25), 0.35)), 0.35),
 'pet_level':       lambda: tail(seq(['G5', 'B5', ('D6', 3)], 0.06, wave='tri'), 0.3),
 'blessing_land_1': lambda: tail(seq([('D5', 2)], 0.08, duty=0.5)),
 'blessing_land_2': lambda: tail(seq(['D5', ('A5', 2)], 0.07, duty=0.25)),
 'blessing_land_3': lambda: tail(seq(['D5', 'F5', ('A5', 2)], 0.07, duty=0.25)),
 'blessing_land_4': lambda: tail(seq(['D5', 'F5', 'A5', ('D6', 3)], 0.065, duty=0.25), 0.35),
 'blessing_land_5': lambda: tail(seq(['D5', 'F5', 'A5', 'C6', 'D6', ('F6', 4)], 0.06, duty=0.25, vib=0.005), 0.5),
 # summon
 'summon_batch_summary': lambda: tail(seq(['D5', 'A5', 'D6', 'A5', ('D6', 3)], 0.05, duty=0.25), 0.3),
 'summon_auto_tick':     lambda: blip(1600, 0.03, 'square', f1=2000, duty=0.25, curve=3) * 0.6,
 'summon_skip':          lambda: lowpass(blip(2400, 0.12, 'noise', f1=500, curve=1.5) * 0.7, 6000),
 # combat (light, retro)
 'hit_flesh':       lambda: lowpass(blip(180, 0.09, 'noise', f1=60, curve=2.5, punch=0.5), 2500),
 'wave_clear':      lambda: tail(seq(['A5', 'D6', ('F6', 2)], 0.06, duty=0.25), 0.3),
 # misc
 'speed_toggle':    lambda: mix((blip(800, 0.05, 'square', f1=1600, duty=0.25), 0), (blip(1600, 0.05, 'square', f1=2400, duty=0.25), 0.05)),
 'auto_toggle':     lambda: mix((blip(hz('D6'), 0.04, 'square', duty=0.25), 0), (blip(hz('A6'), 0.06, 'square', duty=0.25), 0.045)),
 'node_select':     lambda: tail(blip(hz('E6'), 0.07, 'tri', curve=1.5), 0.15),
 'notification':    lambda: tail(mix((blip(hz('A5'), 0.08, 'sine', curve=1.2), 0), (blip(hz('E6'), 0.14, 'sine', curve=1.2), 0.08)), 0.3),
 'raid_timer_beep': lambda: blip(1000, 0.06, 'square', duty=0.5, curve=0.5) * 0.7,
 'raid_end':        lambda: mix((blip(1000, 0.1, 'square', curve=0.5), 0), (blip(1000, 0.1, 'square', curve=0.5), 0.15), (blip(1500, 0.4, 'square', curve=0.8), 0.3)),
}
for k, n in enumerate(['D5', 'E5', 'F5', 'A5', 'C6', 'D6']):           # Pantheon Chain: each link one step up the scale
    SOUNDS[f'chain_link_{k + 1}'] = (lambda n=n: tail(mix((blip(hz(n), 0.16, 'square', duty=0.25, curve=1.3), 0), (blip(hz(n) * 2, 0.12, 'tri', curve=1.5) * 0.4, 0.01)), 0.2))


def main():
    os.makedirs(OUT, exist_ok=True)
    for name, fn in SOUNDS.items():
        x = fn(); x = x / (np.abs(x).max() + 1e-9) * 0.8
        sf.write(OUT + name + '.wav', x.astype(np.float32), SR)
    print(len(SOUNDS), 'synthesised sounds')


if __name__ == '__main__':
    main()
