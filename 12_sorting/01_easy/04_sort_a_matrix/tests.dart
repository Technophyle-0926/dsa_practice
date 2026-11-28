import 'package:dsa_practice/testing.dart';

// Constraints (GfG Sorted matrix): 1 <= n <= 1000 (n x n), 1 <= mat[i][j] <= 1e5.
// Large cases use n = 600 to keep the flatten-and-sort approach under 1 s on this runner.
final suite = Suite(
  seed: 120104,
  cases: (g) => [
    Case([<List<int>>[[10, 20, 30, 40], [15, 25, 35, 45], [27, 29, 37, 48], [32, 33, 39, 50]]]),
    Case([<List<int>>[[1, 5, 3], [2, 8, 7], [4, 6, 9]]]),
    Case([<List<int>>[[7]]]),
    Case([<List<int>>[[2, 1], [1, 2]]]),
    Case([<List<int>>[[5, 5], [5, 5]]]),
    Case([<List<int>>[[9, 8, 7], [6, 5, 4], [3, 2, 1]]]),
    Case([<List<int>>[[1, 100000], [100000, 1]]]),
    for (var i = 0; i < 15; i++) () {
      final n = g.integer(1, 8);
      return Case([g.grid(n, n, 1, 100)]);
    }(),
    for (var i = 0; i < 8; i++) () {
      final n = g.integer(1, 6);
      return Case([g.grid(n, n, 1, 4)]);
    }(),
    Case([g.grid(600, 600, 1, 100000)], large: true),
    Case([g.grid(600, 600, 1, 10)], large: true),
  ],
);
