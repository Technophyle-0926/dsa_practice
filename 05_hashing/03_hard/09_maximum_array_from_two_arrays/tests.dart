import 'package:dsa_practice/testing.dart';

// No GfG practice page; article-style constraints used: 1 <= n <= 10^5, a and b each hold n distinct
// values in [-10^9, 10^9] (they may share values).
List<List<int>> _pair(Gen g, int n, int lo, int hi) {
  final a = g.distinctInts(n, lo, hi);
  final b = g.distinctInts(n, lo, hi);
  return [a, b];
}

final suite = Suite(
  seed: 50309,
  cases: (g) => [
    Case([<int>[9, 7, 2, 3, 6], <int>[7, 4, 8, 0, 1]]),
    Case([<int>[6, 7, 5, 3], <int>[5, 6, 2, 9]]),
    Case([<int>[5], <int>[5]]),
    Case([<int>[1], <int>[2]]),
    Case([<int>[2], <int>[1]]),
    Case([<int>[1, 2, 3], <int>[3, 2, 1]]),
    Case([<int>[1, 2, 3], <int>[4, 5, 6]]),
    Case([<int>[4, 5, 6], <int>[1, 2, 3]]),
    Case([<int>[-1, -5, 3], <int>[-2, 0, 7]]),
    Case([<int>[-1000000000, 1000000000], <int>[999999999, -999999999]]),
    for (var i = 0; i < 30; i++)
      (() {
        final n = g.integer(1, 30);
        final p = _pair(g, n, g.pick([-50, 0]), n + g.pick([0, 5, 50]));
        return Case([p[0], p[1]]);
      })(),
    (() {
      final p = _pair(g, 100000, -1000000000, 1000000000);
      return Case([p[0], p[1]], large: true);
    })(),
    (() {
      final p = _pair(g, 100000, 0, 150000);
      return Case([p[0], p[1]], large: true);
    })(),
    Case([g.permutation(100000), g.permutation(100000)], large: true),
  ],
);
