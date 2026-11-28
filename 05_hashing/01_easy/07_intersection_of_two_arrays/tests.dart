import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= a.length, b.length <= 1e5, 1 <= a[i], b[i] <= 1e5. Result in any order.
final suite = Suite(
  seed: 50107,
  unordered: true,
  cases: (g) => [
    Case([<int>[1, 2, 1, 3, 1], <int>[3, 1, 3, 4, 1]]),
    Case([<int>[1, 1, 1], <int>[1, 1, 1, 1, 1]]),
    Case([<int>[1, 2, 3], <int>[4, 5, 6]]),
    Case([<int>[1], <int>[1]]),
    Case([<int>[1], <int>[2]]),
    Case([<int>[5, 4, 3, 2, 1], <int>[1, 2, 3, 4, 5]]),
    Case([<int>[100000, 100000, 1], <int>[100000]]),
    Case([<int>[2, 2, 2, 3], <int>[3, 3, 2]]),
    for (var i = 0; i < 30; i++)
      (() {
        final hi = g.pick([5, 20, 100000]);
        return Case([g.ints(g.integer(1, 30), 1, hi), g.ints(g.integer(1, 30), 1, hi)]);
      })(),
    Case([g.ints(100000, 1, 100000), g.ints(100000, 1, 100000)], large: true),
    Case([g.ints(100000, 1, 100), g.ints(100000, 1, 100)], large: true),
    Case([g.distinctInts(100000, 1, 100000), g.distinctInts(100000, 1, 100000)], large: true),
  ],
);
