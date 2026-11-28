import 'package:dsa_practice/testing.dart';

// Constraints (GfG practice): 1 <= n <= 10^9, 0 <= k <= 31 (k is 0-based from the LSB).
final suite = Suite(
  seed: 170103,
  cases: (g) => [
    Case([7, 2]),
    Case([5, 1]),
    Case([1, 0]),
    Case([1, 1]),
    Case([1, 31]),
    Case([2, 0]),
    Case([2, 1]),
    Case([4, 2]),
    Case([1 << 29, 29]),
    Case([1 << 29, 28]),
    Case([1000000000, 31]),
    Case([1000000000, 9]),
    Case([(1 << 30) - 1, 29]),
    Case([(1 << 30) - 1, 30]),
    for (var i = 0; i < 15; i++) Case([g.integer(1, 64), g.integer(0, 7)]),
    for (var i = 0; i < 15; i++) Case([g.integer(1, 1000000000), g.integer(0, 31)]),
    Case([1000000000, 29], large: true),
    Case([999999999, 0], large: true),
    Case([g.integer(1, 1000000000), g.integer(0, 31)], large: true),
  ],
);
