import 'package:dsa_practice/testing.dart';

// Constraints (article gives none; used): 1 <= n <= 10^5, 0 <= arr[i], k <= 10^9.
final suite = Suite(
  seed: 170228,
  cases: (g) => [
    Case([<int>[1, 2, 1, 2], 6]),
    Case([<int>[5, 6, 2, 4], 2]),
    Case([<int>[1, 2, 3], 15]),
    Case([<int>[7], 1]),
    Case([<int>[5, 5], 0]),
    Case([<int>[1, 2], 0]),
    Case([<int>[3, 1], 1]),
    Case([<int>[1, 3], 1]),
    Case([<int>[1000000000, 0], 0]),
    Case([<int>[8, 4, 2], 1]),
    for (var i = 0; i < 30; i++) Case([g.ints(g.integer(1, 8), 0, 15), g.integer(0, 15)]),
    for (var i = 0; i < 10; i++) Case([g.distinctInts(g.integer(2, 12), 0, 1000000000), g.integer(0, 1000000000)]),
    Case([g.distinctInts(100000, 0, (1 << 29) - 1), (1 << 29) - 1], large: true),
    Case([g.distinctInts(100000, 0, 1000000000), g.integer(0, 1000000000)], large: true),
    () {
      final a = g.distinctInts(99999, 0, (1 << 29) - 1).map((v) => v | 1).toSet().toList()..shuffle(g.r);
      return Case([[...a, a[0] & ~1], (1 << 30) - 2], large: true);
    }(),
  ],
);
