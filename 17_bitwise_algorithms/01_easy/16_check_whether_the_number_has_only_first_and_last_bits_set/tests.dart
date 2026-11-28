import 'package:dsa_practice/testing.dart';

// Constraints used (GfG practice): 1 <= n <= 10^9. n = 1 counts as true (GfG article).
final suite = Suite(
  seed: 170116,
  cases: (g) {
    const maxN = 1000000000;
    return [
      Case([9]),
      Case([15]),
      Case([1]),
      Case([2]),
      Case([3]),
      Case([4]),
      Case([5]),
      Case([6]),
      Case([17]),
      Case([16]),
      Case([(1 << 29) + 1]),
      Case([(1 << 29)]),
      Case([(1 << 29) + 3]),
      Case([maxN]),
      for (var k = 1; k < 30; k += 3) Case([(1 << k) + 1]),
      for (var i = 0; i < 25; i++) Case([g.integer(1, 5000)]),
      for (var i = 0; i < 5; i++) Case([g.integer(1, maxN)]),
      Case([(1 << 29) + 1], large: true),
      Case([maxN], large: true),
      Case([g.integer(1, maxN)], large: true),
    ];
  },
);
