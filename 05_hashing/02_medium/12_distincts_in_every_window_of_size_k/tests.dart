import 'package:dsa_practice/testing.dart';

// Constraints chosen (GfG): 1 <= k <= arr.length <= 10^5, 1 <= arr[i] <= 10^5.
Case _rand(Gen g, int n, int hi, {bool large = false}) => Case([g.ints(n, 1, hi), g.integer(1, n)], large: large);

final suite = Suite(
  seed: 50212,
  cases: (g) => [
    Case([<int>[1, 2, 1, 3, 4, 2, 3], 4]),
    Case([<int>[4, 1, 1], 2]),
    Case([<int>[1, 1, 1, 1, 1], 3]),
    Case([<int>[7], 1]),
    Case([<int>[1, 2, 3, 4, 5], 1]),
    Case([<int>[1, 2, 3, 4, 5], 5]),
    Case([<int>[1, 2, 3, 4, 5], 3]),
    Case([<int>[2, 2, 1, 1, 2, 2], 2]),
    Case([<int>[100000, 1, 100000], 2]),
    for (var i = 0; i < 20; i++) _rand(g, g.integer(1, 15), 5),
    for (var i = 0; i < 15; i++) _rand(g, g.integer(1, 60), 100),
    Case([g.ints(100000, 1, 100000), 1000], large: true),
    Case([g.ints(100000, 1, 100000), 100000], large: true),
    Case([g.ints(100000, 1, 10), 50000], large: true),
    Case([g.ints(100000, 1, 100000), 1], large: true),
  ],
);
