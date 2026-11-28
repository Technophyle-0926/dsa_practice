import 'package:dsa_practice/testing.dart';

// GfG constraints: 3 <= n <= 10^3, -10^3 <= arr[i] <= 10^3, -10^4 <= target <= 10^4.
// Ties (two sums equally close to target) are broken by returning the larger sum.

Case _rand(Gen g, int n, int lo, int hi, {bool large = false}) =>
    Case([g.ints(n, lo, hi), g.integer(-10000, 10000).clamp(3 * lo - 5, 3 * hi + 5)], large: large);

final suite = Suite(
  seed: 120214,
  cases: (g) => [
    Case([<int>[-1, 2, 2, 4], 4]),
    Case([<int>[1, 10, 4, 5], 10]),
    Case([<int>[-1, 2, 1, -4], 1]),
    Case([<int>[1, 2, 3], 100]),
    Case([<int>[1, 2, 3], -100]),
    Case([<int>[0, 0, 0], 1]),
    Case([<int>[1, 1, 1, 1], 3]),
    Case([<int>[1, 2, 4, 5], 9]), // sums 8 and 10 are equally close
    Case([<int>[0, 2, 4, 6], 7]), // 6 and 8 tie
    Case([<int>[-1000, -1000, -1000, 1000, 1000, 1000], 10000]),
    Case([<int>[-1000, -1000, -1000], -10000]),
    Case([<int>[5, -5, 3, -3, 0], 1]),
    for (var i = 0; i < 15; i++) _rand(g, g.integer(3, 10), -10, 10),
    for (var i = 0; i < 15; i++) _rand(g, g.integer(3, 60), -1000, 1000),
    for (var i = 0; i < 5; i++) Case([[for (final v in g.ints(g.integer(3, 30), -50, 50)) 2 * v], 2 * g.integer(-80, 80) + 1]),
    _rand(g, 1000, -1000, 1000, large: true),
    Case([[for (final v in g.ints(1000, -500, 500)) 2 * v], 3001], large: true),
    Case([g.ints(1000, -1000, 1000), 10000], large: true),
  ],
);
