import 'package:dsa_practice/testing.dart';

// Constraints (GfG practice): 0 <= n <= 10^9 (README example includes n = 0).
final suite = Suite(
  seed: 170101,
  cases: (g) => [
    Case([2]),
    Case([0]),
    Case([1]),
    Case([3]),
    Case([5]),
    Case([255]),
    Case([256]),
    Case([1023]),
    Case([1 << 29]),
    Case([(1 << 30) - 1]),
    Case([999999999]),
    for (var i = 0; i < 15; i++) Case([g.integer(0, 1000)]),
    for (var i = 0; i < 15; i++) Case([g.integer(0, 1000000000)]),
    Case([1000000000], large: true),
    Case([(1 << 29) + 1], large: true),
    Case([g.integer(500000000, 1000000000)], large: true),
  ],
);
