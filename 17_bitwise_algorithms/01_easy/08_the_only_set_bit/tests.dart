import 'package:dsa_practice/testing.dart';

// Constraints (GfG practice): 0 <= n <= 10^8; position is 1-based from the LSB, -1 if not exactly one set bit.
final suite = Suite(
  seed: 170108,
  cases: (g) => [
    Case([2]),
    Case([5]),
    Case([0]),
    Case([1]),
    Case([3]),
    Case([4]),
    Case([6]),
    Case([8]),
    Case([1 << 26]),
    Case([(1 << 26) - 1]),
    Case([(1 << 26) + 1]),
    Case([100000000]),
    for (var i = 0; i < 12; i++) Case([g.integer(0, 1000)]),
    for (var i = 0; i < 12; i++) Case([1 << g.integer(0, 26)]),
    for (var i = 0; i < 6; i++) Case([g.integer(0, 100000000)]),
    Case([1 << 26], large: true),
    Case([100000000], large: true),
    Case([(1 << 26) + (1 << 25)], large: true),
  ],
);
