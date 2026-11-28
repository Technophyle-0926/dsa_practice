import 'package:dsa_practice/testing.dart';

// Constraints used (article gives none; standard): 1 <= n <= 10^9.
final suite = Suite(
  seed: 170119,
  cases: (g) {
    const maxN = 1000000000;
    return [
      Case([63]),
      Case([193]),
      Case([1]),
      Case([2]),
      Case([3]),
      Case([4]),
      Case([64]),
      Case([1 << 29]),
      Case([(1 << 29) - 1]),
      Case([maxN]),
      for (var i = 0; i < 25; i++) Case([g.integer(1, 5000)]),
      for (var i = 0; i < 5; i++) Case([g.integer(1, maxN)]),
      Case([maxN], large: true),
      Case([g.integer(1, maxN)], large: true),
    ];
  },
);
