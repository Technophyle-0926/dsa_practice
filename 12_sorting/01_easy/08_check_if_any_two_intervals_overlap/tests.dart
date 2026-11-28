import 'package:dsa_practice/testing.dart';

// Constraints (standard; GfG page unavailable): 1 <= n <= 1e5, 1 <= start <= end <= 1e6.
// Intervals are closed: touching at an endpoint ([1, 3] and [3, 5]) counts as overlapping.

/// [n] pairwise disjoint (non-touching) intervals within [1, hi], in random order.
List<List<int>> _disjoint(Gen g, int n, int hi) {
  final pts = g.distinctInts(2 * n, 1, hi)..sort();
  final res = <List<int>>[
    for (var i = 0; i < n; i++)
      g.coin(0.1) ? <int>[pts[2 * i], pts[2 * i]] : <int>[pts[2 * i], pts[2 * i + 1]]
  ];
  return res..shuffle(g.r);
}

List<List<int>> _randoms(Gen g, int n, int hi, int maxLen) => [
      for (var i = 0; i < n; i++)
        () {
          final s = g.integer(1, hi);
          final e = s + g.integer(0, maxLen);
          return <int>[s, e > hi ? hi : e];
        }()
    ];

final suite = Suite(
  seed: 120108,
  cases: (g) => [
    Case([<List<int>>[[1, 3], [5, 7], [2, 4], [6, 8]]]),
    Case([<List<int>>[[1, 3], [7, 9], [4, 6], [10, 13]]]),
    Case([<List<int>>[[1, 5]]]),
    Case([<List<int>>[[1, 3], [3, 5]]]),
    Case([<List<int>>[[3, 5], [1, 3]]]),
    Case([<List<int>>[[1, 3], [4, 5]]]),
    Case([<List<int>>[[1, 10], [3, 4]]]),
    Case([<List<int>>[[2, 2], [2, 2]]]),
    Case([<List<int>>[[2, 2], [1, 3]]]),
    Case([<List<int>>[[1, 1], [2, 2], [3, 3]]]),
    Case([<List<int>>[[1, 1000000], [500000, 500000]]]),
    Case([<List<int>>[[10, 20], [1, 5], [6, 9], [21, 30], [9, 9]]]),
    for (var i = 0; i < 12; i++) Case([_randoms(g, g.integer(1, 8), 60, 6)]),
    for (var i = 0; i < 12; i++) Case([_disjoint(g, g.integer(1, 10), 60)]),
    for (var i = 0; i < 8; i++)
      Case([
        () {
          final a = _disjoint(g, g.integer(2, 10), 60);
          final b = a[g.integer(0, a.length - 1)];
          a.add(<int>[b[1], b[1] + g.integer(0, 3)]);
          return a..shuffle(g.r);
        }()
      ]),
    Case([_disjoint(g, 100000, 1000000)], large: true),
    Case([
      () {
        final a = _disjoint(g, 99999, 1000000);
        final b = a[g.integer(0, a.length - 1)];
        a.add(<int>[b[1], b[1]]);
        return a..shuffle(g.r);
      }()
    ], large: true),
    Case([_randoms(g, 100000, 1000000, 5)], large: true),
  ],
);
