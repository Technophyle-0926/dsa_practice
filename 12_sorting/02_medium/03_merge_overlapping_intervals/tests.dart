import 'package:dsa_practice/testing.dart';

// Constraints: 1 <= n <= 1e5, 0 <= start <= end <= 1e5. Touching intervals merge; output sorted by start.
final suite = Suite(
  seed: 120203,
  cases: (g) {
    List<List<int>> random(int n, int maxT, int maxLen) => [
          for (var i = 0; i < n; i++)
            (() {
              final s = g.integer(0, maxT);
              final e = s + g.integer(0, maxLen);
              return <int>[s, e > maxT ? maxT : e];
            })()
        ];

    return [
      Case([<List<int>>[[1, 3], [2, 4], [6, 8], [9, 10]]]),
      Case([<List<int>>[[7, 8], [1, 5], [2, 4], [4, 6]]]),
      Case([<List<int>>[[1, 1]]]),
      Case([<List<int>>[[0, 100000]]]),
      Case([<List<int>>[[1, 3], [3, 5]]]),
      Case([<List<int>>[[3, 5], [1, 3]]]),
      Case([<List<int>>[[1, 2], [4, 5]]]),
      Case([<List<int>>[[2, 3], [2, 2], [3, 3], [1, 3], [5, 7], [2, 2], [4, 6]]]),
      Case([<List<int>>[[1, 10], [2, 3], [4, 5], [6, 7]]]),
      Case([<List<int>>[[5, 5], [5, 5], [5, 5]]]),
      Case([<List<int>>[[1, 4], [1, 2], [1, 5]]]),
      Case([<List<int>>[[6, 8], [1, 9], [2, 4], [4, 7]]]),
      for (var i = 0; i < 20; i++) Case([random(g.integer(1, 8), 20, 4)]),
      for (var i = 0; i < 10; i++) Case([random(g.integer(1, 60), 300, 10)]),
      Case([random(100000, 100000, 3)], large: true),
      Case([
        [for (var i = 0; i < 50000; i++) <int>[2 * i, 2 * i + 1]]..shuffle(g.r)
      ], large: true),
      Case([random(100000, 100000, 100000)], large: true),
    ];
  },
);
