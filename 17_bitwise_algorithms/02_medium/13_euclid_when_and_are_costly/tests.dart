import 'package:dsa_practice/testing.dart';

// Constraints chosen (no GfG practice page): 0 <= a, b <= 1e18; gcd(x, 0) = x, gcd(0, 0) = 0.
final suite = Suite(
  seed: 170213,
  cases: (g) => [
    Case([12, 18]),
    Case([54, 24]),
    Case([17, 5]),
    Case([7, 7]),
    Case([1, 1]),
    Case([1, 1000000]),
    Case([0, 9]),
    Case([9, 0]),
    Case([0, 0]),
    Case([64, 48]),
    Case([1 << 59, 1 << 40]),
    Case([1000000000000000000, 1]),
    Case([1000000000000000000, 999999999999999999]),
    Case([1000000000000000000, 500000000000000000]),
    for (var i = 0; i < 15; i++) Case([g.integer(1, 1000), g.integer(1, 1000)]),
    for (var i = 0; i < 5; i++)
      () {
        final k = g.integer(1, 1000);
        return Case([k * g.integer(1, 1000), k * g.integer(1, 1000)]);
      }(),
    for (var i = 0; i < 10; i++) Case([g.integer(1, 1000000000000000000), g.integer(1, 1000000000000000000)]),
    Case([1000000000000000000, 1], large: true),
    Case([999999999999999989, 2], large: true),
    Case([g.integer(1, 1000000000000000000), g.integer(1, 1000000000000000000)], large: true),
  ],
);
