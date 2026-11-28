import 'package:dsa_practice/testing.dart';

// Constraints used: -2^31 <= a, b <= 2^31 - 1 (32-bit ints); 0 counts as non-negative (GfG: (a ^ b) < 0).
final suite = Suite(
  seed: 170113,
  cases: (g) {
    const lo = -2147483648, hi = 2147483647;
    return [
      Case([-5, 10]),
      Case([7, 15]),
      Case([99, -112]),
      Case([-3, -8]),
      Case([0, 0]),
      Case([0, 5]),
      Case([0, -5]),
      Case([-1, 0]),
      Case([1, -1]),
      Case([lo, hi]),
      Case([hi, hi]),
      Case([lo, lo]),
      Case([lo, -1]),
      for (var i = 0; i < 30; i++) Case([g.integer(-1000, 1000), g.integer(-1000, 1000)]),
      for (var i = 0; i < 10; i++) Case([g.integer(lo, hi), g.integer(lo, hi)]),
      Case([lo, hi], large: true),
      Case([g.integer(lo, -1), g.integer(0, hi)], large: true),
      Case([g.integer(lo, -1), g.integer(lo, -1)], large: true),
    ];
  },
);
