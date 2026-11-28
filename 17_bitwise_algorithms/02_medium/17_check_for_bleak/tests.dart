import 'package:dsa_practice/testing.dart';

// Constraints (GfG practice): 1 <= n <= 1e4.
final suite = Suite(
  seed: 170217,
  cases: (g) => [
    Case([3]),
    Case([4]),
    Case([1]),
    Case([2]),
    Case([5]),
    Case([6]),
    Case([7]),
    Case([13]),
    Case([14]),
    Case([10000]),
    Case([9999]),
    Case([8192]),
    for (var n = 15; n <= 40; n++) Case([n]),
    for (var i = 0; i < 15; i++) Case([g.integer(1, 10000)]),
    Case([10000], large: true),
    Case([9998], large: true),
    Case([8191], large: true),
  ],
);
