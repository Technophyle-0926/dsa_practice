import 'package:dsa_practice/testing.dart';

// Constraints (article gives none; used): 1 <= n <= 10^5, 0 <= arr[i], k <= 10^9.
final suite = Suite(
  seed: 170226,
  cases: (g) => [
    Case([<int>[1, 9, 4, 3], 3]),
    Case([<int>[13, 26, 21, 15], 13]),
    Case([<int>[7], 1]),
    Case([<int>[5, 5], 0]),
    Case([<int>[1, 2], 0]),
    Case([<int>[1, 2], 3]),
    Case([<int>[1, 3], 2]),
    Case([<int>[3, 1], 2]),
    Case([<int>[0, 1000000000], 1000000000]),
    Case([<int>[7, 7, 7], 7]),
    Case([<int>[8, 4, 2], 7]),
    for (var i = 0; i < 30; i++) Case([g.ints(g.integer(1, 8), 0, 15), g.integer(0, 15)]),
    for (var i = 0; i < 10; i++) Case([g.distinctInts(g.integer(2, 12), 0, 1000000000), g.integer(0, 1000000000)]),
    Case([g.distinctInts(100000, 0, (1 << 29) - 1), 1 << 29], large: true),
    Case([g.distinctInts(100000, 0, 1000000000), 0], large: true),
    Case([g.distinctInts(100000, 0, 1000000000), g.integer(0, 1000000000)], large: true),
    () {
      final a = g.distinctInts(99999, 0, (1 << 29) - 1).map((v) => v & ~1).toSet().toList()..shuffle(g.r);
      return Case([[...a, a[0] | 1], 1], large: true);
    }(),
  ],
);
