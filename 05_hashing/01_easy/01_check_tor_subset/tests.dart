import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= a.length, b.length <= 1e5, 1 <= a[i], b[j] <= 1e6; elements of each array distinct.
final suite = Suite(
  seed: 50101,
  cases: (g) => [
    Case([<int>[11, 1, 13, 21, 3, 7], <int>[11, 3, 7, 1]]),
    Case([<int>[1, 2, 3, 4, 5, 6], <int>[1, 2, 4]]),
    Case([<int>[10, 5, 2, 23, 19], <int>[19, 5, 3]]),
    Case([<int>[1], <int>[1]]),
    Case([<int>[1], <int>[2]]),
    Case([<int>[5, 4, 3], <int>[3, 4, 5]]),
    Case([<int>[1, 2], <int>[1, 2, 3]]),
    Case([<int>[1000000, 1], <int>[1000000]]),
    Case([<int>[2, 3, 4], <int>[1]]),
    for (var i = 0; i < 30; i++)
      (() {
        final hi = g.pick([10, 30, 1000]);
        final a = g.distinctInts(g.integer(1, hi < 30 ? hi : 30), 1, hi);
        final pool = g.coin() ? a : [...a, ...g.distinctInts(3, hi + 1, hi + 10)];
        final b = (List<int>.of(pool)..shuffle(g.r)).sublist(0, g.integer(1, pool.length));
        return Case([a, b]);
      })(),
    Case([g.distinctInts(100000, 1, 1000000), g.distinctInts(100000, 1, 1000000)], large: true),
    (() {
      final a = g.distinctInts(100000, 1, 1000000);
      return Case([a, List<int>.of(a)..shuffle(g.r)], large: true);
    })(),
    (() {
      final a = g.distinctInts(100000, 1, 999999);
      final b = (List<int>.of(a)..shuffle(g.r)).sublist(0, 99999)..add(1000000);
      return Case([a, b..shuffle(g.r)], large: true);
    })(),
  ],
);
