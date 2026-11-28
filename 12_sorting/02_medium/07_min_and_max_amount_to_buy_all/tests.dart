import 'package:dsa_practice/testing.dart';

// GfG constraints: 1 <= n <= 10^5, 0 <= k <= n, 1 <= prices[i] <= 10^4; prices are distinct
// (so the large cases use n = 10^4: a shuffled 1..10^4).

Case _rand(Gen g, int n, int hi, {int? k, bool large = false}) =>
    Case([g.distinctInts(n, 1, hi), k ?? g.integer(0, n)], large: large);

final suite = Suite(
  seed: 120207,
  cases: (g) => [
    Case([<int>[3, 2, 1, 4], 2]),
    Case([<int>[3, 2, 1, 4, 5], 4]),
    Case([<int>[7], 0]),
    Case([<int>[7], 1]),
    Case([<int>[5, 1], 0]),
    Case([<int>[5, 1], 1]),
    Case([<int>[5, 1], 2]),
    Case([<int>[1, 2, 3, 4, 5, 6, 7], 2]),
    Case([<int>[10000, 1, 9999, 2], 3]),
    Case([<int>[4, 8, 2, 6, 10], 0]),
    for (var i = 0; i < 15; i++) _rand(g, g.integer(1, 10), 30),
    for (var i = 0; i < 15; i++) _rand(g, g.integer(1, 80), 10000),
    _rand(g, 10000, 10000, k: 0, large: true),
    _rand(g, 10000, 10000, k: 1, large: true),
    _rand(g, 10000, 10000, k: 7, large: true),
  ],
);
