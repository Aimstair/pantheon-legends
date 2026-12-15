"""Reference xoshiro128** + SplitMix64 (C2 §6.1) for the RNG parity fixtures.

Writes tools/parity/rng_fixtures.json: the first 1,000 outputs for 3 fixed
seeds. The Dart test (pl_sim/test/rng_test.dart) and, from M6, the server's
TypeScript test must reproduce them exactly (C7 T-PARITY).
Run: python tools/parity/rng_reference.py
"""
import hashlib
import json
import os

M64 = (1 << 64) - 1
M32 = (1 << 32) - 1


def splitmix64(state):
    while True:
        state = (state + 0x9E3779B97F4A7C15) & M64
        z = state
        z = ((z ^ (z >> 30)) * 0xBF58476D1CE4E5B9) & M64
        z = ((z ^ (z >> 27)) * 0x94D049BB133111EB) & M64
        yield z ^ (z >> 31)


def rotl(x, k):
    return ((x << k) & M32) | (x >> (32 - k))


def xoshiro(seed64):
    g = splitmix64(seed64)
    a, b = next(g), next(g)
    if a == 0 and b == 0:
        g = splitmix64((seed64 + 1) & M64)
        a, b = next(g), next(g)
    s = [a >> 32, a & M32, b >> 32, b & M32]
    while True:
        result = (rotl((s[1] * 5) & M32, 7) * 9) & M32
        t = (s[1] << 9) & M32
        s[2] ^= s[0]
        s[3] ^= s[1]
        s[1] ^= s[2]
        s[0] ^= s[3]
        s[2] ^= t
        s[3] = rotl(s[3], 11)
        yield result


def battle_seed(text):
    return int.from_bytes(hashlib.sha256(text.encode('utf-8')).digest()[:8], 'big')


def main():
    seeds = [
        {'name': 'int_1', 'seed': '1'},
        {'name': 'int_20261213', 'seed': '20261213'},
        {'name': 'battle', 'text': 'Xy12player|story|story_1_5|7'},
    ]
    out = []
    for s in seeds:
        seed = battle_seed(s['text']) if 'text' in s else int(s['seed'])
        g = xoshiro(seed)
        out.append({**s, 'seed64': '%016x' % seed, 'outputs': [next(g) for _ in range(1000)]})
    path = os.path.join(os.path.dirname(__file__), 'rng_fixtures.json')
    with open(path, 'w', encoding='utf-8') as f:
        json.dump({'source': 'C2 §6.1, tools/parity/rng_reference.py', 'seeds': out}, f)
    print('wrote', path)


if __name__ == '__main__':
    main()
