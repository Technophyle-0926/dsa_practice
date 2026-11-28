import 'package:dsa_practice/testing.dart';

// Constraints used (GfG practice): 0 <= a, b <= 10^6.
final suite = Suite(
  seed: 170114,
  cases: (g) => [
    Case([2, 3]),
    Case([20, 0]),
    Case([10, 10]),
    Case([0, 0]),
    Case([0, 1000000]),
    Case([1000000, 1000000]),
    Case([1, 2]),
    for (var i = 0; i < 30; i++) Case([g.integer(0, 1000), g.integer(0, 1000)]),
    for (var i = 0; i < 5; i++) Case([g.integer(0, 1000000), g.integer(0, 1000000)]),
    Case([1000000, 999999], large: true),
    Case([g.integer(0, 1000000), g.integer(0, 1000000)], large: true),
  ],
);
