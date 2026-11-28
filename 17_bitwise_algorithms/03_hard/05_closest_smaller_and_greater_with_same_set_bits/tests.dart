import 'package:dsa_practice/testing.dart';

// Constraints chosen (article gives none): 1 <= n <= 10^9, so the closest greater always fits in 31 bits.
// Answer = [closestGreater, closestSmaller]; closestSmaller is -1 when n = 2^k - 1.
final suite = Suite(
  seed: 170305,
  cases: (g) {
    const maxN = 1000000000;
    return [
      Case([5]),
      Case([11]),
      Case([13948]),
      Case([1]),
      Case([2]),
      Case([3]),
      Case([4]),
      Case([6]),
      Case([7]),
      Case([8]),
      Case([1 << 29]),
      Case([(1 << 29) + 1]),
      Case([(1 << 30) - 1]),
      Case([(1 << 30) - 2]),
      Case([maxN]),
      Case([maxN - 1]),
      Case([0x15555555]),
      Case([0x2AAAAAAA]),
      Case([0x3FFF0000]),
      for (var i = 0; i < 25; i++) Case([g.integer(1, 5000)]),
      for (var i = 0; i < 15; i++) Case([g.integer(1, maxN)]),
      Case([(1 << 30) - 1], large: true),
      Case([0x3FFF0000], large: true),
      Case([g.integer(1, maxN)], large: true),
    ];
  },
);
