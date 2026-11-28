import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= n <= 1e6.
final suite = Suite(
  seed: 50104,
  cases: (g) => [
    Case([3]),
    Case([10]),
    Case([20]),
    Case([1]),
    Case([2]),
    Case([5]),
    Case([15]),
    Case([30]),
    Case([45]),
    for (var i = 0; i < 25; i++) Case([g.integer(1, 300)]),
    Case([1000000], large: true),
    Case([999999], large: true),
  ],
);
