import 'package:dsa_practice/testing.dart';

// GfG constraints: 1 <= m <= n <= 10^5, 1 <= arr[i] <= 10^9.

Case _rand(Gen g, int n, int hi, {bool large = false}) => Case([g.ints(n, 1, hi), g.integer(1, n)], large: large);

final suite = Suite(
  seed: 120206,
  cases: (g) => [
    Case([<int>[7, 3, 2, 4, 9, 12, 56], 3]),
    Case([<int>[7, 3, 2, 4, 9, 12, 56], 5]),
    Case([<int>[3, 4, 1, 9, 56, 7, 9, 12], 5]),
    Case([<int>[12, 4, 7, 9, 2, 23, 25, 41, 30, 40, 28, 42, 30, 44, 48, 43, 50], 7]),
    Case([<int>[5], 1]),
    Case([<int>[8, 1, 6], 1]),
    Case([<int>[8, 1, 6], 3]),
    Case([<int>[4, 4, 4, 4], 3]),
    Case([<int>[1, 1000000000], 2]),
    Case([<int>[1000000000, 1, 1000000000], 2]),
    for (var i = 0; i < 15; i++) _rand(g, g.integer(1, 10), 20),
    for (var i = 0; i < 15; i++) _rand(g, g.integer(1, 60), 1000000000),
    _rand(g, 100000, 1000000000, large: true),
    Case([g.ints(100000, 1, 1000000000), 100000], large: true),
    Case([g.ints(100000, 1, 1000), 2], large: true),
  ],
);
