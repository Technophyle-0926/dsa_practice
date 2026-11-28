import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= n <= 1e5, 1 <= k <= 1e9, -1e5 <= arr[i] <= 1e5.
final suite = Suite(
  seed: 50202,
  cases: (g) => [
    Case([<int>[2, 7, 6, 1, 4, 5], 3]),
    Case([<int>[-2, 2, -5, 12, -11, -1, 7], 3]),
    Case([<int>[1, 2, -2], 2]),
    Case([<int>[5], 5]),
    Case([<int>[4], 5]),
    Case([<int>[-5], 5]),
    Case([<int>[0], 7]),
    Case([<int>[1, 1, 1], 1]),
    Case([<int>[1, 1, 1], 5]),
    Case([<int>[3, 3, 3, 1], 1000000000]),
    Case([<int>[100000, -100000, 100000], 1000000000]),
    Case([<int>[-1, -1, -1, 3], 2]),
    for (var i = 0; i < 15; i++) Case([g.ints(g.integer(1, 20), -10, 10), g.integer(1, 7)]),
    for (var i = 0; i < 10; i++) Case([g.ints(g.integer(1, 40), -100000, 100000), g.integer(1, 1000)]),
    for (var i = 0; i < 5; i++) Case([g.ints(g.integer(1, 40), -100000, 100000), g.integer(1, 1000000000)]),
    Case([g.ints(100000, -100000, 100000), 1000000000], large: true),
    Case([g.ints(100000, -100000, 100000), 99991], large: true),
    Case([g.ints(100000, -100000, 100000), 7], large: true),
  ],
);
