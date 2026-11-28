import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= n <= 1e5, 1 <= arr[i] <= 1e5.
final suite = Suite(
  seed: 50115,
  cases: (g) => [
    Case([<int>[4, 5, 3, 8, 6]]),
    Case([<int>[2, 1, 3]]),
    Case([<int>[7]]),
    Case([<int>[5, 5, 5, 5]]),
    Case([<int>[1, 100000]]),
    Case([<int>[1, 100000, 1, 100000]]),
    Case([<int>[10, 12, 10, 14, 12]]),
    Case([<int>[3, 2]]),
    for (var i = 0; i < 15; i++) Case([g.ints(g.integer(1, 20), 1, 30)]),
    for (var i = 0; i < 10; i++) Case([g.ints(g.integer(1, 40), 1, 100000)]),
    Case([g.ints(100000, 1, 100000)], large: true),
    Case([g.distinctInts(100000, 1, 100000)], large: true),
    Case([g.ints(100000, 40000, 60000)], large: true),
  ],
);
