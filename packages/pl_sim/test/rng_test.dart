// C2 §6.1: xoshiro128** parity with the reference fixtures (T-PARITY RNG part).
import 'dart:convert';
import 'dart:io';

import 'package:pl_sim/pl_sim.dart';
import 'package:test/test.dart';

import 'support.dart';

void main() {
  final root = File(dataDir()).parent.parent.path;
  final fixtures = jsonDecode(
    File('$root/tools/parity/rng_fixtures.json').readAsStringSync(),
  ) as Map<String, dynamic>;

  for (final s in (fixtures['seeds'] as List).cast<Map<String, dynamic>>()) {
    test('first 1,000 outputs match the reference: ${s['name']}', () {
      final U64 seed;
      if (s.containsKey('text')) {
        final parts = (s['text'] as String).split('|');
        seed = battleSeed(parts[0], parts[1], parts[2], int.parse(parts[3]));
      } else {
        final v = int.parse(s['seed'] as String);
        seed = U64(v ~/ 0x100000000, v & 0xFFFFFFFF);
      }
      expect(seed.toString(), '0x${s['seed64']}');
      final rng = Rng.fromSeed(seed);
      final want = (s['outputs'] as List).cast<int>();
      for (var i = 0; i < want.length; i++) {
        expect(rng.next(), want[i], reason: 'output $i');
      }
    });
  }

  test('nextDouble is in [0,1) and nextInt in range', () {
    final r = Rng.fromInt(42);
    for (var i = 0; i < 10000; i++) {
      final d = r.nextDouble();
      expect(d >= 0 && d < 1, isTrue);
      final n = r.nextInt(7);
      expect(n >= 0 && n < 7, isTrue);
    }
  });

  test('U64 multiply and shift match 64-bit maths', () {
    const a = U64(0x9E3779B9, 0x7F4A7C15);
    const b = U64(0xBF58476D, 0x1CE4E5B9);
    // (a * b) mod 2^64 computed with BigInt.
    final big =
        (BigInt.parse('9E3779B97F4A7C15', radix: 16) *
            BigInt.parse('BF58476D1CE4E5B9', radix: 16)) &
        ((BigInt.one << 64) - BigInt.one);
    expect((a * b).toString(), '0x${big.toRadixString(16).padLeft(16, '0')}');
    expect(
      a.shr(30).toString(),
      '0x${(BigInt.parse('9E3779B97F4A7C15', radix: 16) >> 30).toRadixString(16).padLeft(16, '0')}',
    );
  });
}
