"""Rare-pull cutscenes with their sound: renders the frames from art/tools/cutscenes.py and mixes the music
stingers and effects on the frame timeline the game will use (art/audio.md §5). Output: MP4 (H.264 + AAC).
python3 art/tools/audio/cutscene_av.py  ->  art/wip/cutscenes/god_zeus.mp4, god_zeus_shiny.mp4, primordial_kronos.mp4"""
import os, sys, subprocess, json
import numpy as np, soundfile as sf
from scipy.signal import resample_poly
import imageio_ffmpeg
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.join(HERE, '..', '..', '..') + '/'
sys.path.insert(0, os.path.join(HERE, '..')); import cutscenes as CS
SR, FPS = 44100, CS.FPS
MUS = ROOT + 'assets/audio/music/'; SFX = ROOT + 'assets/audio/sfx/'
FF = imageio_ffmpeg.get_ffmpeg_exe()


def load(name):
    for p in (MUS + name + '.ogg', SFX + name + '.ogg', SFX + name + '_1.ogg'):
        if os.path.exists(p):
            x, sr = sf.read(p)
            if x.ndim == 1: x = np.stack([x, x], 1)
            if sr != SR: x = resample_poly(x, SR, sr, axis=0)
            return x
    raise FileNotFoundError(name)


def heartbeat():
    t = np.arange(int(0.35 * SR)) / SR; f = 55 * np.exp(-t * 4)
    s = np.sin(2 * np.pi * np.cumsum(f) / SR) * np.exp(-t * 11) * 0.5
    s2 = np.concatenate([np.zeros(int(0.16 * SR)), s * 0.6]); s = np.concatenate([s, np.zeros(len(s2) - len(s))]) + s2
    return np.stack([s, s], 1)


def render(events, n_frames, extra_s=0.0, bed=None):
    n = int((n_frames / FPS + extra_s) * SR) + SR; mix = np.zeros((n, 2))
    if bed is not None:                                   # the altar bed that was playing fades out as the cutscene starts
        b = load(bed)[:int(0.6 * SR)] * np.linspace(1, 0, int(0.6 * SR))[:, None]; mix[:len(b)] += b * 0.7
    for e in events:
        frame, name, gain_db = e[:3]; cut = e[3] if len(e) > 3 else None
        if name == 'bed_in':                              # the altar bed fades back in under the held name plate
            b = load('summon_altar'); b = b[json.load(open(MUS + 'summon_altar.json'))['loop_start']:]; i = int(frame / FPS * SR); k = min(n - i, len(b))
            f = np.minimum(1, np.arange(k) / SR / 0.8)[:, None]; mix[i:i + k] += b[:k] * f * 10 ** (gain_db / 20); continue
        x = heartbeat() if name == 'heartbeat' else load(name)
        if cut:
            k = int(cut / FPS * SR); x = x[:k].copy(); f = min(len(x), int(0.08 * SR)); x[-f:] *= np.linspace(1, 0, f)[:, None]
        i = int(frame / FPS * SR); j = min(n, i + len(x)); mix[i:j] += x[:j - i] * 10 ** (gain_db / 20)
    pk = np.abs(mix).max()
    if pk > 0.89: mix = np.tanh(mix / 0.89 * 1.0) * 0.89             # keep peaks under -1 dB
    return mix[:int((n_frames / FPS + extra_s) * SR)]


def write(name, frames, audio, hold_s=0.0):
    vid = ROOT + f'art/wip/cutscenes/{name}_video.mp4'; wav = ROOT + f'art/wip/cutscenes/{name}_audio.wav'; out = ROOT + f'art/wip/cutscenes/{name}.mp4'
    sf.write(wav, audio.astype(np.float32), SR)
    w = imageio_ffmpeg.write_frames(vid, (CS.UW, CS.UH), fps=FPS, codec='libx264', pix_fmt_out='yuv420p', output_params=['-crf', '14'], macro_block_size=2)
    w.send(None)
    for f in frames + [frames[-1]] * int(hold_s * FPS):
        w.send(f.convert('RGB').tobytes())
    w.close()
    subprocess.run([FF, '-y', '-loglevel', 'error', '-i', vid, '-i', wav, '-c:v', 'copy', '-c:a', 'aac', '-b:a', '192k', '-shortest', out], check=True)
    os.remove(vid); os.remove(wav)
    return out


def god_events(name_len=4, stars=4, shiny=False):
    # frame index of each beat in cutscenes.god(): A 0, B 18, squash 34, beam 37 (sky burst 46), white 51,
    # storm 53 (strikes connect 57 / 65 / 73), eye band 81 (glint 87, slides out 93), impact 97, plate 115 (letters from 120)
    ev = [(0, 'summon_invoke', -3), (0, 'cs_rune_circle', -1), (5, 'cs_motes_swirl', -3), (14, 'cs_rune_circle', -8),
          (18, 'cs_orb_charge', 0), (20, 'summon_build_2', -5), (34, 'ult_activate', -3), (37, 'cs_pillar_launch', 0),
          (37, 'ult_banner_whoosh', -7), (46, 'ascension_resolve', -2), (51, 'cs_storm_gather', -2), (57, 'atk_bolt_hit', -1),
          (65, 'atk_bolt_hit', -1), (73, 'ult_storm', 0), (81, 'ult_banner_whoosh', -3), (87, 'badge_dot', -2), (93, 'dodge_whiff', -4),
          (81, 'boss_telegraph_charge', -9), (97, 'summon_god', 1), (97, 'chain_finisher_hit', -2), (99, 'ascension_resolve', -7), (99, 'elem_storm_hit', -9), (104, 'elem_storm_hit', -11),
          (104, 'cs_motes_swirl', -6), (115, 'ui_open', -2), (140, 'bed_in', 4)]
    ev += [(120 + 2 * k, 'ui_text_tick', 2) for k in range(name_len)]
    s0 = 120 + 2 * name_len + 2
    ev += [(s0 + 2 * k, f'chain_link_{k + 1}', -4) for k in range(stars)]
    if shiny: ev += [(97, 'summon_shiny', -2), (99, 'summon_shiny_sparkle', -1)]
    return ev


def primordial_events(name_len=6, stars=5):
    """Every beat of cutscenes.primordial() has a sound. Frames: drain 0-9, heartbeats + ring waves 10 / 19, clock fades in 28,
    spins backwards 28-49 (focus lines from 39, trembling from 41), hands snap 50, colour drains 51, cracks 53 / 57 / 61 (chips from 61),
    shatter 68, void + eyes 80-99, wind-up 100, sweep 104, cut burns 112, split 118, pull-back 128-145 (aura, debris, faint clock),
    PRIMORDIAL slam 149, plate 172 (letters from 177), stars after the name."""
    ev = [(0, 'summon_invoke', -3), (1, 'cs_colour_drain', -1),
          (8, 'cs_void_drone', -5),
          (10, 'heartbeat', 3), (10, 'cs_void_pulse', -3), (19, 'heartbeat', 3), (19, 'cs_void_pulse', -3),
          (28, 'cs_clock_appear', -1), (28, 'summon_build_3', -5), (30, 'cs_gears_grind', -5, 20),
          (34, 'cs_rewind_whir', -3, 16), (39, 'cs_focus_rush', -5, 11), (41, 'cs_clock_tremble', -4, 9),
          (47, 'ult_freeze_swell', -1), (50, 'st_slow', -3), (51, 'cs_colour_drain', -6),
          (53, 'st_shield_break', -2), (57, 'st_shield_break', -1), (61, 'st_shield_break', 0), (62, 'cs_glass_tinkle', -2),
          (68, 'boss_heavy_impact', 0), (68, 'summon_primordial', 1), (68, 'cs_shards_fly', -1), (70, 'cs_void_swirl', -5),
          (80, 'cs_void_swirl', -7), (80, 'cs_void_drone', -8), (82, 'cs_eyes_flare', -3), (86, 'boss_telegraph_warn', -9),
          (100, 'cs_eyes_flare', -1), (100, 'cs_focus_rush', -4), (104, 'ult_banner_whoosh', -1), (104, 'atk_blade_swing', -2),
          (112, 'hit_crit', -2), (112, 'ult_abyss', -4), (112, 'cs_cut_sizzle', -2), (118, 'boss_heavy_impact', -3), (118, 'cs_light_pour', -1),
          (128, 'cs_dark_aura', -4), (128, 'cs_debris_rise', -5), (130, 'cs_gears_grind', -14),
          (149, 'chain_finisher_hit', -1), (150, 'cs_motes_swirl', -8), (160, 'cs_dark_aura', -10), (172, 'ui_open', -2), (172, 'cs_dark_aura', -7), (176, 'cs_motes_swirl', -7), (190, 'bed_in', 4)]
    t, gap = 31.0, 3.0                                   # clock ticks, accelerating as time runs backwards
    while t < 49:
        ev.append((int(t), 'ui_scroll_tick', -2)); gap = max(0.6, gap * 0.82); t += gap
    ev += [(177 + 2 * k, 'ui_text_tick', 2) for k in range(name_len)]
    s0 = 177 + 2 * name_len + 2
    ev += [(s0 + 2 * k, f'chain_link_{k + 1}', -4) for k in range(stars)]
    return ev


def main():
    jobs = [('god_zeus', CS.god('zeus'), god_events(), 'summon_altar'),
            ('god_zeus_shiny', CS.god('zeus', shiny=True), god_events(shiny=True), 'summon_altar'),
            ('primordial_kronos', CS.primordial('kronos'), primordial_events(), 'summon_altar')]
    for name, frames, ev, bed in jobs:
        dur = len(frames) / FPS; last = max(f / FPS + len(load(n) if n != 'heartbeat' else heartbeat()) / SR for f, n, g, *_ in ev if n != 'bed_in')
        hold = max(0.8, last - dur + 0.3)
        audio = render(ev, len(frames), hold, bed)
        print(write(name, frames, audio, hold), round(dur + hold, 1), 's')


if __name__ == '__main__':
    main()
