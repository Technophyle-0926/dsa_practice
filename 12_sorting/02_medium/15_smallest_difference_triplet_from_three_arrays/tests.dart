import 'package:dsa_practice/testing.dart';

// GfG constraints: 1 <= n <= 10^5, 1 <= a[i], b[i], c[i] <= 10^5 (all three arrays have size n).

Case _rand(Gen g, int n, int hi, {bool large = false}) =>
    Case([g.ints(n, 1, hi), g.ints(n, 1, hi), g.ints(n, 1, hi)], large: large);

final suite = Suite(
  seed: 120215,
  cases: (g) => [
    Case([<int>[5, 2, 8], <int>[10, 7, 12], <int>[9, 14, 6]]),
    Case([<int>[5, 12, 18, 9], <int>[10, 17, 13, 8], <int>[14, 16, 11, 5]]),
    Case([<int>[15, 12, 18, 9], <int>[10, 17, 13, 8], <int>[14, 16, 11, 5]]),
    Case([<int>[1], <int>[1], <int>[1]]),
    Case([<int>[3], <int>[1], <int>[2]]),
    Case([<int>[1, 100000], <int>[100000, 1], <int>[50000, 50000]]),
    Case([<int>[1, 5], <int>[3, 7], <int>[5, 9]]), // ties on difference, smallest sum wins
    Case([<int>[4, 4, 4], <int>[4, 4, 4], <int>[4, 4, 4]]),
    Case([<int>[10, 20], <int>[20, 10], <int>[15, 15]]),
    for (var i = 0; i < 15; i++) _rand(g, g.integer(1, 8), 15),
    for (var i = 0; i < 15; i++) _rand(g, g.integer(1, 60), 100000),
    for (var i = 0; i < 5; i++) _rand(g, g.integer(10, 60), 30),
    _rand(g, 100000, 100000, large: true),
    Case([
      [for (var i = 0; i < 100000; i++) 3 * (i % 30000) + 1],
      [for (var i = 0; i < 100000; i++) 3 * (i % 30000) + 2],
      [for (var i = 0; i < 100000; i++) 3 * (i % 30000) + 3],
    ], large: true),
    Case([g.ints(100000, 1, 33333), g.ints(100000, 33334, 66666), g.ints(100000, 66667, 100000)], large: true),
  ],
);
