import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= a.length, b.length <= 1e6, 0 <= a[i], b[i] <= 1e5. Result in any order. Large cases use n = 3e5 so O(n log n) solutions fit.
final suite = Suite(
  seed: 50108,
  unordered: true,
  cases: (g) => [
    Case([<int>[1, 2, 3, 2, 1], <int>[3, 2, 2, 3, 3, 2]]),
    Case([<int>[1, 2, 3], <int>[4, 5, 6]]),
    Case([<int>[0], <int>[0]]),
    Case([<int>[0], <int>[100000]]),
    Case([<int>[7, 7, 7], <int>[7]]),
    Case([<int>[5, 4, 3], <int>[3, 4, 5]]),
    Case([<int>[1, 1, 2, 2], <int>[3, 3, 4, 4]]),
    for (var i = 0; i < 30; i++)
      (() {
        final hi = g.pick([5, 20, 100000]);
        return Case([g.ints(g.integer(1, 30), 0, hi), g.ints(g.integer(1, 30), 0, hi)]);
      })(),
    Case([g.ints(300000, 0, 100000), g.ints(300000, 0, 100000)], large: true),
    Case([g.ints(300000, 0, 50000), g.ints(300000, 50001, 100000)], large: true),
    Case([g.ints(300000, 0, 10), g.ints(300000, 0, 10)], large: true),
  ],
);
