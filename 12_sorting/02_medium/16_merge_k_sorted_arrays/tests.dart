import 'package:dsa_practice/testing.dart';

// Constraints (GfG, n x m matrix): 1 <= n, m <= 500, 0 <= mat[i][j] <= 10^9, every row sorted non-decreasing.

List<List<int>> _mat(Gen g, int n, int m, int lo, int hi) =>
    [for (var i = 0; i < n; i++) g.sortedInts(m, lo, hi)];

final suite = Suite(
  seed: 120216,
  cases: (g) => [
    Case([<List<int>>[<int>[1, 3, 5, 7], <int>[2, 4, 6, 8], <int>[0, 9, 10, 11]]]),
    Case([<List<int>>[<int>[1, 2, 3, 4], <int>[2, 2, 3, 4], <int>[5, 5, 6, 6], <int>[7, 8, 9, 9]]]),
    Case([<List<int>>[<int>[5]]]),
    Case([<List<int>>[<int>[1, 2, 3]]]),
    Case([<List<int>>[<int>[3], <int>[1], <int>[2]]]),
    Case([<List<int>>[<int>[7, 7], <int>[7, 7], <int>[7, 7]]]),
    Case([<List<int>>[<int>[4, 5, 6], <int>[1, 2, 3]]]),
    Case([<List<int>>[<int>[0, 1000000000], <int>[0, 1000000000]]]),
    for (var i = 0; i < 15; i++) Case([_mat(g, g.integer(1, 6), g.integer(1, 6), 0, 10)]),
    for (var i = 0; i < 15; i++) Case([_mat(g, g.integer(1, 12), g.integer(1, 12), 0, 1000000000)]),
    Case([_mat(g, 500, 500, 0, 1000000000)], large: true),
    Case([_mat(g, 500, 500, 0, 100)], large: true),
    Case([[for (var i = 0; i < 500; i++) [for (var j = 0; j < 500; j++) (499 - i) * 500 + j]]], large: true),
  ],
);
