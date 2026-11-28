import 'package:dsa_practice/testing.dart';

// Constraints: 1 <= n <= 1e5, 0 <= start < end <= 2e6. A meeting may start exactly when another ends.
final suite = Suite(
  seed: 120117,
  cases: (g) {
    // Back-to-back meetings (some with gaps), shuffled: all attendable.
    List<List<int>> chain(int n, int maxLen, int maxGap) {
      final res = <List<int>>[];
      var t = g.integer(0, maxGap);
      for (var i = 0; i < n; i++) {
        final e = t + g.integer(1, maxLen);
        res.add([t, e]);
        t = e + g.integer(0, maxGap);
      }
      return res..shuffle(g.r);
    }

    List<List<int>> random(int n, int maxT, int maxLen) => [
          for (var i = 0; i < n; i++)
            (() {
              final s = g.integer(0, maxT - 1);
              return <int>[s, g.integer(s + 1, s + maxLen < maxT ? s + maxLen : maxT)];
            })()
        ];

    List<List<int>> chainWithOneOverlap(int n, int maxLen, int maxGap) {
      final c = chain(n, maxLen, maxGap);
      final last = c.fold<int>(0, (m, x) => x[0] > m ? x[0] : m);
      int k;
      do {
        k = g.integer(0, n - 1);
      } while (c[k][0] == last);
      c[k] = [c[k][0], c[k][1] + maxGap + maxLen + 1];
      return c;
    }

    return [
      Case([<List<int>>[[2, 4], [1, 2], [7, 8], [5, 6], [6, 8]]]),
      Case([<List<int>>[[1, 4], [10, 15], [7, 10]]]),
      Case([<List<int>>[[0, 1]]]),
      Case([<List<int>>[[1, 2], [2, 3], [3, 4]]]),
      Case([<List<int>>[[1, 3], [2, 4]]]),
      Case([<List<int>>[[1, 10], [2, 3]]]),
      Case([<List<int>>[[1, 5], [1, 5]]]),
      Case([<List<int>>[[1, 5], [1, 2]]]),
      Case([<List<int>>[[5, 6], [0, 5]]]),
      Case([<List<int>>[[0, 2000000], [1999999, 2000000]]]),
      Case([<List<int>>[[0, 1000000], [1000000, 2000000]]]),
      for (var i = 0; i < 12; i++) Case([chain(g.integer(1, 8), 4, 2)]),
      for (var i = 0; i < 12; i++) Case([chainWithOneOverlap(g.integer(2, 8), 4, 2)]),
      for (var i = 0; i < 12; i++) Case([random(g.integer(1, 6), 30, 6)]),
      Case([chain(100000, 20, 0)], large: true),
      Case([chainWithOneOverlap(100000, 19, 1)], large: true),
      Case([random(100000, 2000000, 2000000)], large: true),
    ];
  },
);
