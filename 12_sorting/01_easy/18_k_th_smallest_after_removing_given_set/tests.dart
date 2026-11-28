import 'package:dsa_practice/testing.dart';

// Constraints: 1 <= n <= 1e5, 1 <= arr[i] <= 1e9 (distinct), 1 <= k <= 1e9.
final suite = Suite(
  seed: 120118,
  cases: (g) => [
    Case([<int>[1, 9, 5, 2], 6]),
    Case([<int>[1, 2, 3, 4], 1]),
    Case([<int>[1], 1]),
    Case([<int>[2], 1]),
    Case([<int>[1], 5]),
    Case([<int>[5], 4]),
    Case([<int>[5], 5]),
    Case([<int>[3, 1, 2], 2]),
    Case([<int>[10, 20, 30], 25]),
    Case([<int>[1000000000], 1000000000]),
    Case([<int>[999999999, 1000000000], 999999999]),
    Case([<int>[4, 6, 8, 10], 3]),
    for (var i = 0; i < 20; i++) Case([g.distinctInts(g.integer(1, 10), 1, 15), g.integer(1, 20)]),
    for (var i = 0; i < 10; i++) Case([g.distinctInts(g.integer(1, 60), 1, 100), g.integer(1, 100)]),
    Case([g.permutation(100000, oneBased: true), 1000000000], large: true),
    Case([g.distinctInts(100000, 1, 1000000000), g.integer(1, 1000000000)], large: true),
    Case([g.distinctInts(100000, 1, 200000), 100000], large: true),
  ],
);
