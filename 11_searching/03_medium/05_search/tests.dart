import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= n <= 10^6, 0 <= arr[i] <= 10^6, 0 <= key <= 10^6, distinct elements,
// sorted ascending then rotated.

/// Sorted distinct array of length [n] from [lo, hi], rotated left by [r].
List<int> _rotated(Gen g, int n, int r, int lo, int hi) {
  final s = g.distinctInts(n, lo, hi)..sort();
  return [...s.sublist(r), ...s.sublist(0, r)];
}

final suite = Suite(
  seed: 110305,
  cases: (g) => [
    Case([<int>[5, 6, 7, 8, 9, 10, 1, 2, 3], 3]),
    Case([<int>[3, 5, 1, 2], 6]),
    Case([<int>[33, 42, 72, 99], 42]),
    Case([<int>[5, 6, 7, 8, 9, 10, 1, 2, 3], 5]),
    Case([<int>[5, 6, 7, 8, 9, 10, 1, 2, 3], 10]),
    Case([<int>[5, 6, 7, 8, 9, 10, 1, 2, 3], 1]),
    Case([<int>[5, 6, 7, 8, 9, 10, 1, 2, 3], 4]),
    Case([<int>[5, 6, 7, 8, 9, 10, 1, 2, 3], 0]),
    Case([<int>[5, 6, 7, 8, 9, 10, 1, 2, 3], 11]),
    Case([<int>[1], 1]),
    Case([<int>[1], 0]),
    Case([<int>[2, 1], 1]),
    Case([<int>[2, 1], 2]),
    Case([<int>[1, 2], 2]),
    Case([<int>[2, 1], 3]),
    Case([<int>[4, 5, 6, 7, 0, 1, 2], 0]),
    Case([<int>[1000000, 0], 0]),
    for (var i = 0; i < 35; i++)
      (() {
        final n = g.integer(1, 30);
        final hi = g.pick([n + 5, 1000000]);
        final a = _rotated(g, n, g.integer(0, n - 1), 0, hi);
        return Case([a, g.coin(0.6) ? g.pick(a) : g.integer(0, hi)]);
      })(),
    (() {
      final a = _rotated(g, 1000000, 377777, 0, 1000000);
      return Case([a, a[999999]], large: true);
    })(),
    Case([_rotated(g, 1000000, 0, 0, 1000000), 1000001 ~/ 2], large: true),
    (() {
      final a = _rotated(g, 1000000, 999999, 0, 1000000);
      return Case([a, a[0]], large: true);
    })(),
  ],
);
