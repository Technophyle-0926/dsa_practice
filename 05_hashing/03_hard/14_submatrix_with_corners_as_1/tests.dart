import 'package:dsa_practice/testing.dart';

// GfG constraints: 1 <= n, m <= 200, mat[i][j] is 0 or 1.

/// n x m matrix where row i has 1s exactly at a distinct pair of columns (no rectangle).
List<List<int>> _distinctPairs(Gen g, int n, int m) {
  final pairs = <int>{};
  final rows = <List<int>>[];
  while (rows.length < n) {
    final a = g.integer(0, m - 1), b = g.integer(0, m - 1);
    if (a == b || !pairs.add(a < b ? a * m + b : b * m + a)) continue;
    rows.add([for (var j = 0; j < m; j++) j == a || j == b ? 1 : 0]);
  }
  return rows;
}

final suite = Suite(
  seed: 50314,
  cases: (g) => [
    Case([
      <List<int>>[
        [1, 0, 0, 1, 0],
        [0, 0, 1, 0, 1],
        [0, 0, 0, 1, 0],
        [1, 0, 1, 0, 1],
      ]
    ]),
    Case([
      <List<int>>[
        [0, 0, 0],
        [0, 0, 0],
        [0, 0, 0],
      ]
    ]),
    Case([
      <List<int>>[
        [1],
      ]
    ]),
    Case([
      <List<int>>[
        [1, 1, 1, 1],
      ]
    ]),
    Case([
      <List<int>>[
        [1],
        [1],
        [1],
      ]
    ]),
    Case([
      <List<int>>[
        [1, 1],
        [1, 1],
      ]
    ]),
    Case([
      <List<int>>[
        [1, 1],
        [1, 0],
      ]
    ]),
    Case([
      <List<int>>[
        [1, 0, 1],
        [0, 1, 0],
        [1, 0, 1],
      ]
    ]),
    Case([
      <List<int>>[
        [1, 1, 0],
        [0, 1, 1],
        [1, 0, 1],
      ]
    ]),
    for (var i = 0; i < 30; i++) Case([g.grid(g.integer(1, 8), g.integer(1, 8), 0, 1)]),
    for (var i = 0; i < 6; i++)
      (() {
        final n = g.integer(1, 8), m = g.integer(1, 8);
        return Case([
          [
            for (var r = 0; r < n; r++) [for (var c = 0; c < m; c++) g.coin(0.25) ? 1 : 0]
          ]
        ]);
      })(),
    for (var i = 0; i < 4; i++) Case([_distinctPairs(g, g.integer(2, 10), g.integer(5, 8))]),
    Case([g.grid(200, 200, 0, 0)], large: true),
    Case([_distinctPairs(g, 200, 200)], large: true),
    Case([
      [..._distinctPairs(g, 198, 200), [for (var j = 0; j < 200; j++) 1], [for (var j = 0; j < 200; j++) 1]]
    ], large: true),
    Case([g.grid(200, 200, 0, 1)], large: true),
  ],
);
