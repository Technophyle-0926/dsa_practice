import 'package:dsa_practice/testing.dart';

// Constraints (GfG-standard; exact limits unconfirmed): 1 <= a.length, b.length <= 1e5, 0 <= a[i], b[j] <= 1e9, duplicates allowed.
final suite = Suite(
  seed: 50102,
  cases: (g) => [
    Case([<int>[12, 34, 11, 9, 3], <int>[2, 1, 3, 5]]),
    Case([<int>[12, 34, 11, 9, 3], <int>[7, 2, 1, 5]]),
    Case([<int>[1], <int>[1]]),
    Case([<int>[1], <int>[2]]),
    Case([<int>[5, 5, 5], <int>[6, 6]]),
    Case([<int>[5, 5, 5], <int>[6, 5]]),
    Case([<int>[0, 1000000000], <int>[1000000000]]),
    Case([<int>[1, 2, 3, 4, 5], <int>[6, 7, 8, 9, 10]]),
    Case([<int>[10, 9, 8], <int>[1, 2, 10]]),
    for (var i = 0; i < 30; i++)
      (() {
        final hi = g.pick([10, 50, 1000]);
        return Case([g.ints(g.integer(1, 30), 0, hi), g.ints(g.integer(1, 30), 0, hi)]);
      })(),
    Case([g.distinctInts(100000, 0, 499999), g.distinctInts(100000, 500000, 1000000000)], large: true),
    Case([g.ints(100000, 0, 1000000000), g.ints(100000, 0, 1000000000)], large: true),
    Case([g.ints(100000, 0, 50000), [...g.ints(99999, 50001, 1000000000), 0]], large: true),
  ],
);
