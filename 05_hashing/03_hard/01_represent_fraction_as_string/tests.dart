import 'package:dsa_practice/testing.dart';

// Constraints (GfG "A Simple Fraction"): 1 <= a, b <= 2000.

final suite = Suite(
  seed: 50301,
  cases: (g) => [
    Case([1, 2]),
    Case([50, 22]),
    Case([1, 1]),
    Case([4, 2]),
    Case([2000, 1]),
    Case([1, 3]),
    Case([2, 3]),
    Case([1, 6]),
    Case([1, 7]),
    Case([22, 7]),
    Case([1, 8]),
    Case([1, 12]),
    Case([1, 2000]),
    Case([1999, 2000]),
    Case([1, 1024]),
    Case([1, 81]),
    Case([10, 3]),
    Case([7, 12]),
    for (var i = 0; i < 25; i++) Case([g.integer(1, 50), g.integer(1, 50)]),
    for (var i = 0; i < 15; i++) Case([g.integer(1, 2000), g.integer(1, 2000)]),
    Case([1, 1997], large: true),
    Case([1999, 1999 - 16], large: true),
    Case([2000, 1979], large: true),
    Case([1, 1999], large: true),
  ],
);
