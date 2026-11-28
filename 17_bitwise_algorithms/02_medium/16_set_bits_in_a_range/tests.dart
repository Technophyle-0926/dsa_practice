import 'package:dsa_practice/testing.dart';

// Constraints (GfG practice): 1 <= x, y <= 1e9, 1 <= l <= r <= 32.
final suite = Suite(
  seed: 170216,
  cases: (g) => [
    Case([10, 13, 2, 3]),
    Case([8, 7, 1, 2]),
    Case([1, 1, 1, 1]),
    Case([1, 2, 1, 1]),
    Case([1, 2, 2, 2]),
    Case([5, 5, 1, 32]),
    Case([1, 1000000000, 1, 32]),
    Case([1000000000, 1000000000, 1, 32]),
    Case([1, 1000000000, 32, 32]),
    Case([1, 1000000000, 30, 30]),
    Case([536870912, 1000000000, 1, 30]),
    Case([2, 1, 2, 32]),
    for (var i = 0; i < 15; i++)
      () {
        final l = g.integer(1, 12);
        return Case([g.integer(1, 1000), g.integer(1, 1000), l, g.integer(l, 12)]);
      }(),
    for (var i = 0; i < 15; i++)
      () {
        final l = g.integer(1, 32);
        return Case([g.integer(1, 1000000000), g.integer(1, 1000000000), l, g.integer(l, 32)]);
      }(),
    Case([1, 1000000000, 1, 32], large: true),
    Case([g.integer(1, 1000000000), g.integer(1, 1000000000), 5, 28], large: true),
  ],
);
