import 'package:dsa_practice/testing.dart';

// GfG constraints: 1 <= l <= r <= 10^18.
final suite = Suite(
  seed: 170320,
  cases: (g) => [
    Case([11, 19]),
    Case([25, 29]),
    Case([1, 1]),
    Case([1, 6]),
    Case([7, 7]),
    Case([1, 7]),
    Case([8, 10]),
    Case([1, 100]),
    Case([56, 56]),
    Case([57, 63]),
    for (var i = 0; i < 15; i++)
      (() {
        final l = g.integer(1, 2000);
        return Case([l, l + g.integer(0, 2000)]);
      })(),
    for (var i = 0; i < 10; i++)
      (() {
        final l = g.integer(1, 1000000000000);
        return Case([l, l + g.integer(0, 3000)]);
      })(),
    for (var i = 0; i < 5; i++)
      (() {
        final k = g.integer(3, 59);
        final l = (1 << k) - g.integer(0, 1000);
        return Case([l, l + g.integer(0, 3000)]);
      })(),
    Case([1, 1000000000000000000], large: true),
    Case([576460752303423487, 1000000000000000000], large: true),
    Case([g.integer(1, 500000000000000000), g.integer(500000000000000000, 1000000000000000000)], large: true),
    Case([1000000000000000000, 1000000000000000000], large: true),
  ],
);
