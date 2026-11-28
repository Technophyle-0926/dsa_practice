import 'package:dsa_practice/testing.dart';

// Constraints (GfG practice): 1 <= n <= 10^9, 0 <= k < number of bits of n (k is 0-based from the LSB).
final suite = Suite(
  seed: 170104,
  cases: (g) => [
    Case([10, 2]),
    Case([15, 3]),
    Case([1, 0]),
    Case([2, 0]),
    Case([2, 1]),
    Case([8, 0]),
    Case([8, 2]),
    Case([1 << 29, 0]),
    Case([1 << 29, 28]),
    Case([(1 << 30) - 1, 15]),
    Case([1000000000, 0]),
    Case([1000000000, 28]),
    for (var i = 0; i < 15; i++)
      (() {
        final n = g.integer(1, 255);
        return Case([n, g.integer(0, n.bitLength - 1)]);
      })(),
    for (var i = 0; i < 15; i++)
      (() {
        final n = g.integer(1, 1000000000);
        return Case([n, g.integer(0, n.bitLength - 1)]);
      })(),
    Case([1 << 29, 1], large: true),
    Case([1000000000, 3], large: true),
    Case([536870913, 28], large: true),
  ],
);
