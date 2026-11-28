import 'package:dsa_practice/testing.dart';

// Constraints used (GfG practice, standard for this problem): 1 <= n <= 10^9.
final suite = Suite(
  seed: 170307,
  cases: (g) {
    const maxN = 1000000000;
    return [
      Case([13]),
      Case([9]),
      Case([1]),
      Case([2]),
      Case([3]),
      Case([7]),
      Case([255]),
      Case([256]),
      Case([(1 << 29) - 1]),
      Case([(1 << 29) + 1]),
      Case([maxN]),
      Case([maxN - 1]),
      Case([0x15555555]),
      for (var i = 0; i < 20; i++) Case([g.integer(1, 1000)]),
      for (var i = 0; i < 15; i++) Case([g.integer(1, maxN)]),
      Case([maxN], large: true),
      Case([(1 << 29) - 1], large: true),
      Case([g.integer(1, maxN)], large: true),
    ];
  },
);
