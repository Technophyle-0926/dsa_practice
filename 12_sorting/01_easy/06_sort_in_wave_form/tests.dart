import 'package:dsa_practice/testing.dart';

// Constraints (GfG Wave Array): 1 <= n <= 1e6, 0 <= arr[i] <= 1e7, arr sorted ascending.
final suite = Suite(
  seed: 120106,
  cases: (g) => [
    Case([<int>[1, 2, 3, 4, 5]]),
    Case([<int>[2, 4, 7, 8, 9, 10]]),
    Case([<int>[1]]),
    Case([<int>[1, 2]]),
    Case([<int>[3, 3, 3, 3]]),
    Case([<int>[1, 1, 2]]),
    Case([<int>[1, 2, 2, 3]]),
    Case([<int>[0, 10000000]]),
    Case([<int>[0, 0, 0, 10000000, 10000000]]),
    for (var i = 0; i < 15; i++) Case([g.sortedInts(g.integer(1, 8), 0, 20)]),
    for (var i = 0; i < 8; i++) Case([g.sortedInts(g.integer(1, 8), 0, 3)]),
    for (var i = 0; i < 8; i++) Case([g.sortedInts(g.integer(9, 40), 0, 10000000)]),
    Case([g.sortedInts(1000000, 0, 10000000)], large: true),
    Case([g.sortedInts(999999, 0, 100)], large: true),
  ],
);
