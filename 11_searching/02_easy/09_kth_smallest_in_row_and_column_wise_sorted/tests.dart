import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= n <= 500, 1 <= mat[i][j] <= 10^4, 1 <= k <= n*n.

/// Random n x n matrix with every row and column sorted (sort rows, then sort columns).
List<List<int>> _sortedMat(Gen g, int n, int lo, int hi) {
  final m = g.grid(n, n, lo, hi);
  for (final row in m) {
    row.sort();
  }
  for (var j = 0; j < n; j++) {
    final col = [for (var i = 0; i < n; i++) m[i][j]]..sort();
    for (var i = 0; i < n; i++) {
      m[i][j] = col[i];
    }
  }
  return m;
}

/// Sorted matrix built by growth: each cell = max(up, left) + a small random step, capped at 10^4.
List<List<int>> _grownMat(Gen g, int n, int step) {
  final m = [for (var i = 0; i < n; i++) List<int>.filled(n, 0)];
  for (var i = 0; i < n; i++) {
    for (var j = 0; j < n; j++) {
      final up = i > 0 ? m[i - 1][j] : 1;
      final left = j > 0 ? m[i][j - 1] : 1;
      final v = (up > left ? up : left) + g.integer(0, step);
      m[i][j] = v > 10000 ? 10000 : v;
    }
  }
  return m;
}

final _ex = <List<int>>[
  [10, 20, 30, 40],
  [15, 25, 35, 45],
  [24, 29, 37, 48],
  [32, 33, 39, 50],
];

final suite = Suite(
  seed: 110209,
  cases: (g) => [
    Case([_ex, 3]),
    Case([_ex, 7]),
    Case([_ex, 1]),
    Case([_ex, 16]),
    Case([<List<int>>[<int>[5]], 1]),
    Case([<List<int>>[<int>[1, 2], <int>[3, 4]], 2]),
    Case([<List<int>>[<int>[1, 3], <int>[2, 4]], 2]),
    Case([<List<int>>[<int>[7, 7], <int>[7, 7]], 3]),
    Case([<List<int>>[<int>[1, 1, 3], <int>[1, 2, 3], <int>[2, 2, 10000]], 5]),
    Case([<List<int>>[<int>[1, 1, 3], <int>[1, 2, 3], <int>[2, 2, 10000]], 9]),
    for (var i = 0; i < 30; i++)
      (() {
        final n = g.integer(1, 12);
        final m = g.coin() ? _sortedMat(g, n, 1, g.pick([3, 50, 10000])) : _grownMat(g, n, g.pick([0, 1, 5, 50]));
        return Case([m, g.integer(1, n * n)]);
      })(),
    Case([_sortedMat(g, 500, 1, 10000), 125000], large: true),
    Case([_grownMat(g, 500, 12), 249999], large: true),
    Case([_sortedMat(g, 500, 1, 10000), 250000], large: true),
  ],
);
