import 'package:dsa_practice/testing.dart';

// Constraints: 1 <= n <= 1e5, -1e9 <= arr[i] <= 1e9; arr = two non-decreasing parts (either may be empty).
final suite = Suite(
  seed: 120114,
  cases: (g) {
    List<int> halves(int n, int lo, int hi) {
      final p = g.integer(0, n);
      return [...g.sortedInts(p, lo, hi), ...g.sortedInts(n - p, lo, hi)];
    }

    return [
      Case([<int>[2, 3, 8, -1, 7, 10]]),
      Case([<int>[-4, 6, 9, -1, 3]]),
      Case([<int>[10, 20, 30]]),
      Case([<int>[5]]),
      Case([<int>[2, 1]]),
      Case([<int>[1, 2]]),
      Case([<int>[3, 3, 3, 3]]),
      Case([<int>[4, 5, 6, 1, 2, 3]]),
      Case([<int>[1, 2, 3, 0]]),
      Case([<int>[9, 1, 2, 3]]),
      Case([<int>[1, 3, 5, 2, 4, 6]]),
      Case([<int>[2, 2, 3, 1, 2, 2]]),
      Case([<int>[-1000000000, 1000000000, -1000000000, 1000000000]]),
      for (var i = 0; i < 20; i++) Case([halves(g.integer(1, 12), -10, 10)]),
      for (var i = 0; i < 10; i++) Case([halves(g.integer(1, 60), -1000000000, 1000000000)]),
      Case([halves(100000, -1000000000, 1000000000)], large: true),
      Case([
        [...g.sortedInts(50000, 0, 1000000000), ...g.sortedInts(50000, -1000000000, 0)]
      ], large: true),
      Case([
        [for (var i = 0; i < 50000; i++) 2 * i, for (var i = 0; i < 50000; i++) 2 * i + 1]
      ], large: true),
    ];
  },
);
