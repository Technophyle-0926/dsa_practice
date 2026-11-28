import 'package:dsa_practice/testing.dart';

// Constraints: 1 <= a.length, b.length <= 1e5, 1 <= a[i], b[i] <= 1e9, both sorted non-decreasing.
final suite = Suite(
  seed: 120116,
  cases: (g) => [
    Case([<int>[1, 1, 2, 2, 2, 4], <int>[2, 2, 4, 4]]),
    Case([<int>[1, 2], <int>[3, 4]]),
    Case([<int>[1, 2, 3], <int>[1, 2, 3]]),
    Case([<int>[5], <int>[5]]),
    Case([<int>[5], <int>[6]]),
    Case([<int>[7, 7, 7, 7], <int>[7]]),
    Case([<int>[1, 3, 5, 7], <int>[2, 4, 6, 8]]),
    Case([<int>[1, 2, 3, 4, 5, 6], <int>[6]]),
    Case([<int>[1], <int>[1, 1, 1, 2, 3]]),
    Case([<int>[1, 1000000000], <int>[1000000000, 1000000000]]),
    for (var i = 0; i < 20; i++) Case([g.sortedInts(g.integer(1, 10), 1, 8), g.sortedInts(g.integer(1, 10), 1, 8)]),
    for (var i = 0; i < 10; i++) Case([g.sortedInts(g.integer(1, 50), 1, 60), g.sortedInts(g.integer(1, 50), 1, 60)]),
    Case([g.sortedInts(100000, 1, 1000000000), g.sortedInts(100000, 1, 1000000000)], large: true),
    Case([g.sortedInts(100000, 1, 100000), g.sortedInts(100000, 1, 100000)], large: true),
    Case([g.sortedInts(100000, 1, 1000), g.sortedInts(100000, 500, 1500)], large: true),
  ],
);
