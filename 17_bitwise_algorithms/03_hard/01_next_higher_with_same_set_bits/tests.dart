import 'package:dsa_practice/testing.dart';

// Constraints (article gives none; used): 1 <= x <= 10^9.
final suite = Suite(
  seed: 170301,
  cases: (g) => [
    Case([12]),
    Case([156]),
    Case([1]),
    Case([2]),
    Case([3]),
    Case([5]),
    Case([6]),
    Case([7]),
    Case([8]),
    Case([1 << 20]),
    Case([(1 << 16) - 1]),
    for (var i = 0; i < 15; i++) Case([g.integer(1, 1000)]),
    for (var i = 0; i < 15; i++) Case([g.integer(1, 100000)]),
    Case([1000000000], large: true),
    Case([(1 << 29) - 1], large: true),
    Case([999999999], large: true),
    Case([g.integer(1, 1000000000)], large: true),
  ],
);
