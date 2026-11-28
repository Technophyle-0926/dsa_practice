import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= a1.size(), a2.size() <= 10^6, 1 <= a1[i], a2[i] <= 10^6 (a2 may repeat values).

Case _rand(Gen g, int n, int m, int hi, {bool large = false}) =>
    Case([g.ints(n, 1, hi), g.ints(m, 1, hi)], large: large);

final suite = Suite(
  seed: 120221,
  cases: (g) => [
    Case([<int>[2, 1, 2, 3, 4], <int>[2, 1, 2]]),
    Case([<int>[4, 1, 3, 3, 2], <int>[3, 1]]),
    Case([<int>[2, 1, 2, 5, 7, 1, 9, 3, 6, 8, 8], <int>[2, 1, 8, 3]]),
    Case([<int>[5], <int>[5]]),
    Case([<int>[5], <int>[6]]),
    Case([<int>[3, 2, 1], <int>[7, 8, 9]]),
    Case([<int>[3, 2, 1], <int>[1, 2, 3]]),
    Case([<int>[1, 1, 1], <int>[1]]),
    Case([<int>[9, 8, 7, 6], <int>[6, 6, 7, 6]]),
    Case([<int>[1000000, 1, 1000000], <int>[1000000]]),
    for (var i = 0; i < 15; i++) _rand(g, g.integer(1, 12), g.integer(1, 6), 8),
    for (var i = 0; i < 15; i++) _rand(g, g.integer(1, 40), g.integer(1, 40), g.pick([20, 1000000])),
    _rand(g, 1000000, 1000000, 1000000, large: true),
    _rand(g, 1000000, 1000, 2000, large: true),
    Case([g.ints(1000000, 1, 1000000), g.distinctInts(1000000, 1, 1000000)], large: true),
  ],
);
