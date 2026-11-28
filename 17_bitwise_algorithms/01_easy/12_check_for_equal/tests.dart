import 'package:dsa_practice/testing.dart';

// Constraints chosen (no GfG practice page): -10^18 <= a, b <= 10^18.
final suite = Suite(
  seed: 170112,
  cases: (g) => [
    Case([10, 10]),
    Case([10, 20]),
    Case([5, 7]),
    Case([0, 0]),
    Case([0, 1]),
    Case([-1, -1]),
    Case([-1, 1]),
    Case([5, -5]),
    Case([1 << 31, 1 << 31]),
    Case([1 << 31, (1 << 31) - 1]),
    Case([1 << 32, 0]),
    Case([1000000000000000000, 1000000000000000000]),
    Case([-1000000000000000000, 1000000000000000000]),
    Case([1000000000000000000, 999999999999999999]),
    for (var i = 0; i < 15; i++)
      (() {
        final a = g.integer(-100, 100);
        return Case([a, g.coin() ? a : g.integer(-100, 100)]);
      })(),
    for (var i = 0; i < 15; i++)
      (() {
        final a = g.integer(-1000000000000000000, 1000000000000000000);
        return Case([a, g.coin() ? a : g.integer(-1000000000000000000, 1000000000000000000)]);
      })(),
    Case([-1000000000000000000, -1000000000000000000], large: true),
    Case([1000000000000000000, -1000000000000000000], large: true),
    Case([999999999999999999, 999999999999999998], large: true),
  ],
);
