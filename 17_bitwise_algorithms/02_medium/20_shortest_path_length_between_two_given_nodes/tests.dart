import 'package:dsa_practice/testing.dart';

// Constraints (article gives none; used): 1 <= a, b <= n <= 10^9.
final suite = Suite(
  seed: 170220,
  cases: (g) => [
    Case([15, 15, 3]),
    Case([15, 15, 2]),
    Case([1, 1, 1]),
    Case([10, 7, 7]),
    Case([3, 1, 2]),
    Case([2, 1, 2]),
    Case([15, 1, 14]),
    Case([15, 5, 10]),
    Case([63, 63, 1]),
    Case([64, 64, 1]),
    for (var i = 0; i < 30; i++)
      () {
        final n = g.integer(1, 100);
        return Case([n, g.integer(1, n), g.integer(1, n)]);
      }(),
    Case([1000000000, 1000000000, 1], large: true),
    Case([1000000000, 536870911, 268435456], large: true),
    Case([1000000000, g.integer(1, 1000000000), g.integer(1, 1000000000)], large: true),
  ],
);
