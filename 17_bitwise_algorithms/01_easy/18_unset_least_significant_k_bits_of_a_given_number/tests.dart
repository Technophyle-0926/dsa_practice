import 'package:dsa_practice/testing.dart';

// Constraints used (article gives none; standard): 1 <= n <= 2^31 - 1, 0 <= k <= 31.
final suite = Suite(
  seed: 170118,
  cases: (g) {
    const maxN = 2147483647;
    return [
      Case([200, 5]),
      Case([730, 3]),
      Case([1, 0]),
      Case([1, 1]),
      Case([255, 8]),
      Case([256, 8]),
      Case([7, 31]),
      Case([maxN, 0]),
      Case([maxN, 31]),
      Case([maxN, 30]),
      Case([maxN, 1]),
      Case([1024, 10]),
      Case([1024, 11]),
      for (var i = 0; i < 25; i++) Case([g.integer(1, 5000), g.integer(0, 13)]),
      for (var i = 0; i < 8; i++) Case([g.integer(1, maxN), g.integer(0, 31)]),
      Case([maxN, 16], large: true),
      Case([g.integer(1, maxN), g.integer(0, 31)], large: true),
    ];
  },
);
