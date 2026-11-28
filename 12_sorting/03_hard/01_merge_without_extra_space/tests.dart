import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= n, m <= 10^5, 0 <= a[i], b[i] <= 10^7, both sorted non-decreasing.
// The answer is the returned [a, b].

final suite = Suite(
  seed: 120301,
  cases: (g) => [
    Case([<int>[2, 4, 7, 10], <int>[2, 3]]),
    Case([<int>[1, 5, 9, 10, 15, 20], <int>[2, 3, 8, 13]]),
    Case([<int>[0, 1], <int>[2, 3]]),
    Case([<int>[5], <int>[1]]),
    Case([<int>[1], <int>[5]]),
    Case([<int>[4, 5, 6], <int>[1, 2, 3]]),
    Case([<int>[7, 7, 7], <int>[7, 7]]),
    Case([<int>[10], <int>[1, 2, 3, 4, 5]]),
    Case([<int>[1, 2, 3, 4, 5], <int>[0]]),
    Case([<int>[0, 10000000], <int>[0, 10000000]]),
    for (var i = 0; i < 15; i++) Case([g.sortedInts(g.integer(1, 8), 0, 10), g.sortedInts(g.integer(1, 8), 0, 10)]),
    for (var i = 0; i < 15; i++)
      Case([g.sortedInts(g.integer(1, 40), 0, 10000000), g.sortedInts(g.integer(1, 40), 0, 10000000)]),
    Case([g.sortedInts(100000, 0, 10000000), g.sortedInts(100000, 0, 10000000)], large: true),
    Case([g.sortedInts(100000, 5000000, 10000000), g.sortedInts(100000, 0, 5000000)], large: true),
    Case([g.sortedInts(100000, 0, 100), g.sortedInts(1000, 0, 100)], large: true),
  ],
);
