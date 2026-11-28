import 'package:dsa_practice/testing.dart';

// Constraints chosen (no GfG practice page): -1e9 <= a, b, c <= 1e9 (differences fit in 32 bits).
final suite = Suite(
  seed: 170206,
  cases: (g) => [
    Case([2, 5, 7]),
    Case([14, 13, 10]),
    Case([6, 1, 9]),
    Case([0, 0, 0]),
    Case([5, 5, 5]),
    Case([3, 3, 4]),
    Case([4, 3, 3]),
    Case([3, 4, 3]),
    Case([-1, 0, 1]),
    Case([1, -1, 0]),
    Case([-5, -7, -6]),
    Case([1000000000, -1000000000, 0]),
    Case([1000000000, 1000000000, -1000000000]),
    Case([-1000000000, 1000000000, 1000000000]),
    Case([1000000000, 999999999, 1000000000]),
    for (var i = 0; i < 15; i++) Case([g.integer(-100, 100), g.integer(-100, 100), g.integer(-100, 100)]),
    for (var i = 0; i < 15; i++)
      Case([g.integer(-1000000000, 1000000000), g.integer(-1000000000, 1000000000), g.integer(-1000000000, 1000000000)]),
    Case([1000000000, 999999999, -1000000000], large: true),
    Case([g.integer(0, 1000000000), g.integer(0, 1000000000), g.integer(0, 1000000000)], large: true),
  ],
);
