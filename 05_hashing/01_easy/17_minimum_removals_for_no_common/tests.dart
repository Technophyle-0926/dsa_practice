import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= n, m <= 1e5, 1 <= arr[i], arr2[i] <= 1e5 (duplicates allowed).
final suite = Suite(
  seed: 50117,
  cases: (g) => [
    Case([<int>[2, 3, 4, 5, 8], <int>[1, 2, 3, 4]]),
    Case([<int>[1, 2, 3, 4], <int>[5, 6, 7]]),
    Case([<int>[1], <int>[1]]),
    Case([<int>[1], <int>[2]]),
    Case([<int>[1, 1, 1], <int>[1]]),
    Case([<int>[4, 4], <int>[4, 4, 4]]),
    Case([<int>[1, 2, 2, 3, 3, 3], <int>[3, 3, 2, 2, 2, 1]]),
    Case([<int>[100000, 1], <int>[1, 100000, 100000]]),
    for (var i = 0; i < 15; i++) Case([g.ints(g.integer(1, 20), 1, 8), g.ints(g.integer(1, 20), 1, 8)]),
    for (var i = 0; i < 10; i++) Case([g.ints(g.integer(1, 40), 1, 100000), g.ints(g.integer(1, 40), 1, 100000)]),
    for (var i = 0; i < 5; i++) Case([g.ints(g.integer(1, 40), 1, 40), g.ints(g.integer(1, 40), 1, 40)]),
    Case([g.ints(100000, 1, 100000), g.ints(100000, 1, 100000)], large: true),
    Case([g.ints(100000, 1, 100), g.ints(100000, 1, 100)], large: true),
    Case([g.ints(100000, 1, 50000), g.ints(100000, 50001, 100000)], large: true),
  ],
);
