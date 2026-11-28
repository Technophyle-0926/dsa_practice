import 'package:dsa_practice/testing.dart';

// Constraints (GfG Merge k Sorted Arrays, variable lengths): 1 <= k <= 100 machines,
// 1 <= machine size <= 1000 (total <= 1e5), 1 <= value <= 1e9; each machine sorted ascending.
List<List<int>> _machines(Gen g, int k, int maxLen, int hi) =>
    [for (var i = 0; i < k; i++) g.sortedInts(g.integer(1, maxLen), 1, hi)];

final suite = Suite(
  seed: 120107,
  cases: (g) => [
    Case([<List<int>>[[30, 40, 50], [35, 45], [10, 60, 70, 80, 100]]]),
    Case([<List<int>>[[1, 5, 10], [35, 45], [30, 90, 130]]]),
    Case([<List<int>>[[7]]]),
    Case([<List<int>>[[1, 2, 3, 4]]]),
    Case([<List<int>>[[5], [5], [5]]]),
    Case([<List<int>>[[1, 1, 2], [1, 2, 2], [2]]]),
    Case([<List<int>>[[10, 20], [1, 2]]]),
    Case([<List<int>>[[1000000000], [1], [500000000, 1000000000]]]),
    for (var i = 0; i < 15; i++) Case([_machines(g, g.integer(1, 6), 6, 100)]),
    for (var i = 0; i < 8; i++) Case([_machines(g, g.integer(1, 10), 4, 5)]),
    Case([_machines(g, 100, 1000, 1000000000)], large: true),
    Case([[for (var i = 0; i < 100; i++) g.sortedInts(1000, 1, 1000000000)]], large: true),
    Case([[for (var i = 0; i < 100; i++) [for (var j = 0; j < 1000; j++) i * 1000 + j + 1]].reversed.toList()],
        large: true),
  ],
);
