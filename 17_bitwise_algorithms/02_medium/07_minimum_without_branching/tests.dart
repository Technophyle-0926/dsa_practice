import 'package:dsa_practice/testing.dart';

// Constraints chosen (no GfG practice page): -1e9 <= x, y <= 1e9 (x - y fits in 32 bits, as the article assumes).
final suite = Suite(
  seed: 170207,
  cases: (g) => [
    Case([15, 6]),
    Case([6, 15]),
    Case([0, 0]),
    Case([7, 7]),
    Case([-3, -3]),
    Case([-1, 1]),
    Case([1, -1]),
    Case([0, -1]),
    Case([-1000000000, 1000000000]),
    Case([1000000000, -1000000000]),
    Case([1000000000, 999999999]),
    Case([-999999999, -1000000000]),
    for (var i = 0; i < 15; i++) Case([g.integer(-100, 100), g.integer(-100, 100)]),
    for (var i = 0; i < 15; i++) Case([g.integer(-1000000000, 1000000000), g.integer(-1000000000, 1000000000)]),
    Case([1000000000, -1000000000], large: true),
    Case([g.integer(-1000000000, 1000000000), g.integer(-1000000000, 1000000000)], large: true),
  ],
);
