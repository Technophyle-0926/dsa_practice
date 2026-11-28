import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= n <= 1e5, 1 <= k <= 1e5, 1 <= arr[i] <= 1e5.

/// [pairs] pairs whose sums are multiples of [k], values in [1, maxV], shuffled.
List<int> _pairable(Gen g, int pairs, int k, int maxV) {
  final a = <int>[];
  for (var i = 0; i < pairs; i++) {
    final u = g.integer(1, maxV);
    final r = (k - u % k) % k;
    // smallest value >= 1 with remainder r, plus a random multiple of k, kept <= maxV
    final base = r == 0 ? k : r;
    var v = base + k * g.integer(0, (maxV - base) ~/ k);
    if (v > maxV) v = base;
    a..add(u)..add(v);
  }
  return a..shuffle(g.r);
}

/// A pairable array with one element changed so it (almost always) breaks.
List<int> _broken(Gen g, int pairs, int k, int maxV) {
  final a = _pairable(g, pairs, k, maxV);
  final i = g.integer(0, a.length - 1);
  a[i] = a[i] == maxV ? a[i] - 1 : a[i] + 1;
  return a;
}

final suite = Suite(
  seed: 50201,
  cases: (g) => [
    Case([<int>[9, 7, 5, 3], 6]),
    Case([<int>[92, 75, 65, 48, 45, 35], 10]),
    Case([<int>[91, 74, 66, 48], 10]),
    Case([<int>[5], 5]),
    Case([<int>[3, 1, 2], 1]),
    Case([<int>[4, 6], 1]),
    Case([<int>[5, 10], 5]),
    Case([<int>[5, 6], 5]),
    Case([<int>[2, 2, 2, 2], 4]),
    Case([<int>[2, 2, 2, 6, 6, 6], 4]),
    Case([<int>[2, 2, 6], 4]),
    Case([<int>[1, 1, 3, 3], 4]),
    Case([<int>[1, 1, 1, 3], 4]),
    Case([<int>[100000, 100000], 100000]),
    for (var i = 0; i < 10; i++) Case([g.ints(g.integer(1, 10), 1, 12), g.integer(1, 6)]),
    for (var i = 0; i < 10; i++)
      (() {
        final k = g.integer(1, 8);
        return Case([_pairable(g, g.integer(1, 5), k, 30), k]);
      })(),
    for (var i = 0; i < 8; i++)
      (() {
        final k = g.integer(2, 8);
        return Case([_broken(g, g.integer(1, 5), k, 30), k]);
      })(),
    Case([_pairable(g, 50000, 99991, 100000), 99991], large: true),
    Case([_pairable(g, 50000, 2, 100000), 2], large: true),
    Case([_broken(g, 50000, 1000, 100000), 1000], large: true),
    Case([_pairable(g, 50000, 37, 100000), 37], large: true),
  ],
);
