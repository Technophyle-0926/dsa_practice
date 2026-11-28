import 'package:dsa_practice/testing.dart';

// Constraints used (GfG practice): 0 <= n <= 10^8. Position is 1-based from the right; 0 for n = 0.
final suite = Suite(
  seed: 170202,
  cases: (g) {
    const maxN = 100000000;
    return [
      Case([18]),
      Case([19]),
      Case([0]),
      Case([1]),
      Case([2]),
      Case([12]),
      Case([1 << 26]),
      Case([(1 << 26) + (1 << 25)]),
      Case([maxN]),
      Case([maxN - 1]),
      for (var k = 0; k < 27; k += 3) Case([1 << k]),
      for (var i = 0; i < 25; i++) Case([g.integer(0, 5000)]),
      for (var i = 0; i < 8; i++) Case([g.integer(0, maxN)]),
      Case([1 << 26], large: true),
      Case([maxN], large: true),
      Case([g.integer(1, maxN)], large: true),
    ];
  },
);
