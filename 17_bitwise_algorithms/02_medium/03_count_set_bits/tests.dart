import 'package:dsa_practice/testing.dart';

// Constraints used (GfG practice): 1 <= n <= 10^9.
final suite = Suite(
  seed: 170203,
  cases: (g) {
    const maxN = 1000000000;
    return [
      Case([6]),
      Case([8]),
      Case([3]),
      Case([1]),
      Case([2]),
      Case([7]),
      Case([(1 << 29) - 1]),
      Case([1 << 29]),
      Case([maxN]),
      Case([maxN - 1]),
      for (var i = 0; i < 25; i++) Case([g.integer(1, 5000)]),
      for (var i = 0; i < 8; i++) Case([g.integer(1, maxN)]),
      Case([(1 << 29) - 1], large: true),
      Case([maxN], large: true),
      Case([g.integer(1, maxN)], large: true),
    ];
  },
);
