import 'package:dsa_practice/testing.dart';

// Constraints chosen (no GfG practice page): 0 <= n <= 10^18, d = 2^p with 0 <= p <= 62.
final suite = Suite(
  seed: 170105,
  cases: (g) => [
    Case([6, 4]),
    Case([12, 8]),
    Case([10, 2]),
    Case([0, 1]),
    Case([0, 8]),
    Case([7, 1]),
    Case([3, 4]),
    Case([4, 4]),
    Case([15, 16]),
    Case([16, 16]),
    Case([17, 16]),
    Case([(1 << 31) - 1, 1 << 31]),
    Case([1 << 31, 1 << 31]),
    Case([1000000000000000000, 1 << 62]),
    Case([1000000000000000000, 1 << 59]),
    for (var i = 0; i < 15; i++) Case([g.integer(0, 1000), 1 << g.integer(0, 10)]),
    for (var i = 0; i < 15; i++) Case([g.integer(0, 1000000000000000000), 1 << g.integer(0, 62)]),
    Case([999999999999999999, 1 << 62], large: true),
    Case([1000000000000000000, 1 << 32], large: true),
    Case([g.integer(0, 1000000000000000000), 1 << 31], large: true),
  ],
);
