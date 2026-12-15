// Seeded random numbers, C2 §6.1: xoshiro128** seeded by SplitMix64 from a
// SHA-256 battle seed. Written with 32-bit halves only, so the VM and
// dart2js (where ints are doubles) give the same sequence bit for bit.
import 'dart:convert';

import 'package:crypto/crypto.dart';

const int _m32 = 0xFFFFFFFF;

/// An unsigned 64-bit value as two unsigned 32-bit halves.
class U64 {
  const U64(this.hi, this.lo);

  final int hi;
  final int lo;

  U64 operator ^(U64 o) => U64((hi ^ o.hi) & _m32, (lo ^ o.lo) & _m32);

  U64 operator +(U64 o) {
    final l = lo + o.lo;
    final carry = l > _m32 ? 1 : 0;
    return U64((hi + o.hi + carry) & _m32, l & _m32);
  }

  /// Logical right shift, 0 < n < 64.
  U64 shr(int n) {
    if (n >= 32) return U64(0, (hi >>> (n - 32)) & _m32);
    return U64(hi >>> n, ((lo >>> n) | ((hi << (32 - n)) & _m32)) & _m32);
  }

  /// Multiplication mod 2^64 with 16-bit limbs (every partial product stays
  /// below 2^53, so it is exact on the web too).
  U64 operator *(U64 o) {
    final a = [lo & 0xFFFF, lo >>> 16, hi & 0xFFFF, hi >>> 16];
    final b = [o.lo & 0xFFFF, o.lo >>> 16, o.hi & 0xFFFF, o.hi >>> 16];
    final r = [0, 0, 0, 0];
    for (var i = 0; i < 4; i++) {
      var carry = 0;
      for (var j = 0; i + j < 4; j++) {
        final t = r[i + j] + a[i] * b[j] + carry;
        r[i + j] = t & 0xFFFF;
        carry = (t - (t & 0xFFFF)) ~/ 0x10000;
      }
    }
    return U64(((r[3] << 16) | r[2]) & _m32, ((r[1] << 16) | r[0]) & _m32);
  }

  bool get isZero => hi == 0 && lo == 0;

  @override
  bool operator ==(Object other) =>
      other is U64 && other.hi == hi && other.lo == lo;

  @override
  int get hashCode => Object.hash(hi, lo);

  @override
  String toString() =>
      '0x${hi.toRadixString(16).padLeft(8, '0')}'
      '${lo.toRadixString(16).padLeft(8, '0')}';
}

class SplitMix64 {
  SplitMix64(this._state);

  U64 _state;
  static const _gamma = U64(0x9E3779B9, 0x7F4A7C15);
  static const _m1 = U64(0xBF58476D, 0x1CE4E5B9);
  static const _m2 = U64(0x94D049BB, 0x133111EB);

  U64 next() {
    _state = _state + _gamma;
    var z = _state;
    z = (z ^ z.shr(30)) * _m1;
    z = (z ^ z.shr(27)) * _m2;
    return z ^ z.shr(31);
  }
}

/// `seed64` = first 8 bytes (big-endian) of SHA-256 of
/// `"playerId|mode|stageId|runIndex"` (C2 §6.1).
U64 battleSeed(String playerId, String mode, String stageId, int runIndex) {
  final d = sha256.convert(utf8.encode('$playerId|$mode|$stageId|$runIndex'));
  final b = d.bytes;
  return U64(
    ((b[0] << 24) | (b[1] << 16) | (b[2] << 8) | b[3]) & _m32,
    ((b[4] << 24) | (b[5] << 16) | (b[6] << 8) | b[7]) & _m32,
  );
}

int _rotl(int x, int k) => (((x << k) & _m32) | (x >>> (32 - k))) & _m32;

class Rng {
  Rng._(this._s0, this._s1, this._s2, this._s3);

  /// Expands [seed] with SplitMix64: state words are the high and low halves
  /// of two outputs. An all-zero state uses the SplitMix64 of `seed + 1`.
  factory Rng.fromSeed(U64 seed) {
    var sm = SplitMix64(seed);
    var a = sm.next();
    var b = sm.next();
    if (a.isZero && b.isZero) {
      sm = SplitMix64(seed + const U64(0, 1));
      a = sm.next();
      b = sm.next();
    }
    return Rng._(a.hi, a.lo, b.hi, b.lo);
  }

  /// Convenience for tests and tools: a seed from a small integer.
  factory Rng.fromInt(int seed) =>
      Rng.fromSeed(U64((seed ~/ 0x100000000) & _m32, seed & _m32));

  int _s0, _s1, _s2, _s3;

  /// Next unsigned 32-bit output.
  int next() {
    final result = (_rotl((_s1 * 5) & _m32, 7) * 9) & _m32;
    final t = (_s1 << 9) & _m32;
    _s2 ^= _s0;
    _s3 ^= _s1;
    _s1 ^= _s2;
    _s0 ^= _s3;
    _s2 ^= t;
    _s3 = _rotl(_s3, 11);
    _s0 &= _m32;
    _s1 &= _m32;
    _s2 &= _m32;
    return result;
  }

  /// `(next() >>> 8) × 2^-24`, in [0, 1).
  double nextDouble() => (next() >>> 8) / 16777216.0;

  /// Uniform in [0, n) by rejection sampling.
  int nextInt(int n) {
    if (n <= 0) throw ArgumentError.value(n, 'n');
    const range = 0x100000000;
    final limit = range - (range % n);
    while (true) {
      final r = next();
      if (r < limit) return r % n;
    }
  }

  /// True with probability [p].
  bool chance(double p) => nextDouble() < p;
}
