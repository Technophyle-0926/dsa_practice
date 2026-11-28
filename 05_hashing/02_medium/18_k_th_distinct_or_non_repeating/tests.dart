import 'package:dsa_practice/testing.dart';

// Constraints (GfG "k-th distinct element"): 1 <= n <= 10^5, 1 <= arr[i] <= 10^6, 1 <= k <= n.
// "Distinct" = appears exactly once; -1 when there are fewer than k such elements.

final suite = Suite(
  seed: 50218,
  cases: (g) => [
    Case([<int>[1, 2, 1, 3, 4, 2], 2]),
    Case([<int>[2, 2, 2, 2], 2]),
    Case([<int>[1, 2, 50, 10, 20, 2], 3]),
    Case([<int>[1, 2, 50, 10, 20, 2], 2]),
    Case([<int>[7], 1]),
    Case([<int>[7], 2]),
    Case([<int>[5, 5], 1]),
    Case([<int>[1, 2, 3, 4, 5], 5]),
    Case([<int>[1, 2, 3, 4, 5], 1]),
    Case([<int>[1, 2, 3, 4, 5, 1], 5]),
    Case([<int>[3, 1, 3, 1000000, 1], 1]),
    for (var i = 0; i < 15; i++)
      (() {
        final n = g.integer(1, 12);
        return Case([g.ints(n, 1, 6), g.integer(1, n)]);
      })(),
    for (var i = 0; i < 15; i++)
      (() {
        final n = g.integer(10, 150);
        return Case([g.ints(n, 1, g.pick([10, n, 4 * n, 1000000])), g.integer(1, n)]);
      })(),
    Case([g.ints(100000, 1, 1000000), 40000], large: true),
    Case([g.ints(100000, 1, 100000), 30000], large: true),
    Case([g.ints(100000, 1, 1000), 5], large: true),
    Case([g.distinctInts(100000, 1, 1000000), 100000], large: true),
  ],
);
