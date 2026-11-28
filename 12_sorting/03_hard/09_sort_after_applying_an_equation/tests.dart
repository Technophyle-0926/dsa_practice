import 'package:dsa_practice/testing.dart';

// GfG constraints (as remembered): 1 <= n <= 10^6, arr sorted ascending, -10^3 <= arr[i], A, B, C <= 10^3.
// Large cases: one at n = 10^6, two at n = 3 * 10^5.

Case _rand(Gen g, int n, int m, {bool large = false}) =>
    Case([g.sortedInts(n, -m, m), g.integer(-m, m), g.integer(-m, m), g.integer(-m, m)], large: large);

final suite = Suite(
  seed: 120309,
  cases: (g) => [
    Case([<int>[-4, -2, 0, 2, 4], 1, 3, 5]),
    Case([<int>[-3, -1, 2, 4], -1, 0, 0]),
    Case([<int>[-1, 0, 1, 2, 3, 4], -1, 2, -1]),
    Case([<int>[7], 2, -3, 1]),
    Case([<int>[-5], -1000, 1000, -1000]),
    Case([<int>[1, 2, 3], 0, 0, 0]),
    Case([<int>[1, 2, 3], 0, 0, 7]),
    Case([<int>[-3, -1, 2, 4], 0, 5, 1]),
    Case([<int>[-3, -1, 2, 4], 0, -5, 1]),
    Case([<int>[-2, -2, 0, 0, 3, 3], 1, 0, 0]),
    Case([<int>[2, 2, 2, 2], -3, 4, 5]),
    Case([<int>[1, 2, 3, 4, 5], 1, 0, 0]),
    Case([<int>[-5, -4, -3, -2, -1], 1, 0, 0]),
    Case([<int>[-5, -4, -3, -2, -1], -1, 0, 0]),
    Case([<int>[-1000, -1, 0, 1, 1000], 1000, 1000, 1000]),
    Case([<int>[-1000, -1, 0, 1, 1000], -1000, -1000, -1000]),
    Case([<int>[-1000, 1000], -1000, 1000, 0]),
    for (var i = 0; i < 15; i++) _rand(g, g.integer(1, 10), 5),
    for (var i = 0; i < 10; i++) _rand(g, g.integer(1, 60), 50),
    for (var i = 0; i < 8; i++) _rand(g, g.integer(1, 300), 1000),
    _rand(g, 1000000, 1000, large: true),
    Case([g.sortedInts(300000, -1000, 1000), -7, 3, 1000], large: true),
    Case([g.sortedInts(300000, -1000, 1000), 0, -1000, 5], large: true),
  ],
);
