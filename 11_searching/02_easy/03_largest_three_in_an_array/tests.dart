import 'package:dsa_practice/testing.dart';

// GfG constraints (as recalled): 1 <= n <= 10^5, 1 <= arr[i] <= 10^5; per the note, values may also be negative or zero (GfG's code uses INT_MIN). Result: up to three distinct values, descending.
final suite = Suite(
  seed: 110203,
  cases: (g) => [
    Case([<int>[10, 4, 3, 50, 23, 90]]),
    Case([<int>[10, 9, 9]]),
    Case([<int>[10, 10, 10]]),
    Case([<int>[5]]),
    Case([<int>[1, 2]]),
    Case([<int>[2, 2, 1, 1]]),
    Case([<int>[1, 2, 3]]),
    Case([<int>[3, 2, 1]]),
    Case([<int>[100000, 100000, 99999, 1, 99999]]),
    Case([<int>[1, 2, 3, 4, 5, 6]]),
    Case([<int>[6, 5, 4, 3, 2, 1]]),
    Case([<int>[4, 4, 3, 3, 2, 2, 1]]),
    Case([<int>[-1, -2, -3]]),
    Case([<int>[0, -5, 0]]),
    Case([<int>[-1, -1]]),
    for (var i = 0; i < 5; i++) Case([g.ints(g.integer(1, 8), -3, 3)]),
    for (var i = 0; i < 15; i++) Case([g.ints(g.integer(1, 30), 1, 4)]),
    for (var i = 0; i < 15; i++) Case([g.ints(g.integer(1, 60), 1, 100000)]),
    Case([g.ints(100000, 1, 100000)], large: true),
    Case([g.sortedInts(100000, 1, 100000)], large: true),
    Case([g.ints(100000, 1, 2)], large: true),
    Case([g.ints(100000, -100000, 100000)], large: true),
  ],
);
