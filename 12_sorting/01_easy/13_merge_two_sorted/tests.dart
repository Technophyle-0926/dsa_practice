import 'package:dsa_practice/testing.dart';

// Constraints: 1 <= n, m <= 1e5, 0 <= arr1[i], arr2[i] <= 1e7, both sorted non-decreasing.
final suite = Suite(
  seed: 120113,
  cases: (g) => [
    Case([<int>[1, 3, 4, 5], <int>[2, 4, 6, 8]]),
    Case([<int>[5, 8, 9], <int>[4, 7, 8]]),
    Case([<int>[1], <int>[0]]),
    Case([<int>[0], <int>[1]]),
    Case([<int>[1, 2, 3], <int>[4, 5, 6]]),
    Case([<int>[4, 5, 6], <int>[1, 2, 3]]),
    Case([<int>[7, 7, 7], <int>[7, 7]]),
    Case([<int>[10], <int>[1, 2, 3, 4, 5]]),
    Case([<int>[1, 2, 3, 4, 5], <int>[0]]),
    Case([<int>[0, 10000000], <int>[0, 10000000]]),
    Case([<int>[1, 5, 9, 10, 15, 20], <int>[2, 3, 8, 13]]),
    for (var i = 0; i < 15; i++) Case([g.sortedInts(g.integer(1, 8), 0, 10), g.sortedInts(g.integer(1, 8), 0, 10)]),
    for (var i = 0; i < 10; i++) Case([g.sortedInts(g.integer(1, 40), 0, 10000000), g.sortedInts(g.integer(1, 40), 0, 10000000)]),
    Case([g.sortedInts(100000, 0, 10000000), g.sortedInts(100000, 0, 10000000)], large: true),
    Case([g.sortedInts(100000, 5000000, 10000000), g.sortedInts(100000, 0, 5000000)], large: true),
    Case([g.sortedInts(100000, 0, 100), g.sortedInts(1000, 0, 100)], large: true),
  ],
);
