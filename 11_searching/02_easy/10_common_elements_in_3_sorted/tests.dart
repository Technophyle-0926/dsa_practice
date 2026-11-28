import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= a.length, b.length, c.length <= 10^5, -10^5 <= values <= 10^5, each sorted
// non-decreasing. Answer: distinct common values in increasing order, [] if none.
final suite = Suite(
  seed: 110210,
  cases: (g) => [
    Case([<int>[1, 5, 10, 20, 30], <int>[5, 13, 15, 20], <int>[5, 20]]),
    Case([<int>[1, 2, 3, 4, 5], <int>[6, 7], <int>[8, 9, 10]]),
    Case([<int>[2, 5, 10, 30], <int>[5, 20, 34], <int>[5, 13, 19]]),
    Case([<int>[1], <int>[1], <int>[1]]),
    Case([<int>[1], <int>[2], <int>[1]]),
    Case([<int>[3, 3, 3], <int>[3, 3], <int>[3]]),
    Case([<int>[1, 1, 2, 2, 3], <int>[1, 2, 2, 2], <int>[2, 2, 3]]),
    Case([<int>[-5, -3, 0, 2], <int>[-5, -4, 0], <int>[-5, 0, 7]]),
    Case([<int>[1, 2, 3], <int>[1, 2, 3], <int>[1, 2, 3]]),
    Case([<int>[100000], <int>[-100000, 100000], <int>[100000]]),
    Case([<int>[1, 2], <int>[2, 3], <int>[1, 3]]),
    for (var i = 0; i < 30; i++)
      (() {
        final hi = g.pick([3, 10, 40]);
        final lo = g.coin(0.3) ? -hi : 0;
        return Case([
          g.sortedInts(g.integer(1, 25), lo, hi),
          g.sortedInts(g.integer(1, 25), lo, hi),
          g.sortedInts(g.integer(1, 25), lo, hi),
        ]);
      })(),
    Case([g.sortedInts(100000, -100000, 100000), g.sortedInts(100000, -100000, 100000),
        g.sortedInts(100000, -100000, 100000)], large: true),
    Case([g.sortedInts(100000, -1000, 1000), g.sortedInts(100000, -1000, 1000), g.sortedInts(100000, -1000, 1000)],
        large: true),
    Case([[for (var i = 0; i < 100000; i++) i - 50000], [for (var i = 0; i < 100000; i++) 2 * i - 100000],
        [for (var i = 0; i < 100000; i++) i ~/ 2]], large: true),
  ],
);
