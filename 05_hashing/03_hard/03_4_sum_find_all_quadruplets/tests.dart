import 'package:dsa_practice/testing.dart';

// Constraints (no GfG practice page; assumed): 1 <= n <= 200, |arr[i]| <= 10^9, |target| <= 4 * 10^9.
// Output order is fixed by the note (sorted indices, quadruplets in lexicographic order).

/// [n] values with wide range plus a few planted quadruplets summing to the returned target.
Case _planted(Gen g, int n, int plants, {bool large = false}) {
  final a = g.ints(n, -1000000000, 1000000000);
  final target = g.integer(-1000000000, 1000000000);
  for (var p = 0; p < plants; p++) {
    final idx = g.distinctInts(4, 0, n - 1);
    var s = 0;
    for (final i in idx.take(3)) {
      s += a[i];
    }
    final v = target - s;
    if (v.abs() <= 1000000000) a[idx[3]] = v;
  }
  return Case([a, target], large: large);
}

final suite = Suite(
  seed: 50303,
  cases: (g) => [
    Case([<int>[1, 5, 3, 1, 2, 10], 20]),
    Case([<int>[4, 5, 3, 1, 2, 4], 13]),
    Case([<int>[1, 1, 1, 1, 1], 4]),
    Case([<int>[1], 1]),
    Case([<int>[1, 2, 3], 6]),
    Case([<int>[1, 2, 3, 4], 10]),
    Case([<int>[1, 2, 3, 4], 9]),
    Case([<int>[0, 0, 0, 0, 0, 0], 0]),
    Case([<int>[2, -2, 3, -3, 0, 0], 0]),
    Case([<int>[1000000000, 1000000000, 1000000000, 1000000000], 4000000000]),
    Case([<int>[-1000000000, -1000000000, -1000000000, -1000000000, 5], -4000000000]),
    for (var i = 0; i < 15; i++) Case([g.ints(g.integer(1, 10), -3, 3), g.integer(-6, 6)]),
    for (var i = 0; i < 12; i++)
      (() {
        final n = g.integer(4, 30);
        final m = g.pick([5, 20, 100]);
        return Case([g.ints(n, -m, m), g.integer(-m, m)]);
      })(),
    for (var i = 0; i < 5; i++) _planted(g, g.integer(8, 40), 3),
    _planted(g, 200, 40, large: true),
    Case([g.ints(200, 0, 1000), 2000], large: true),
    Case([g.ints(60, 0, 4), 8], large: true),
  ],
);
