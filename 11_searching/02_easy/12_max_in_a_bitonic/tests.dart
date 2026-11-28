import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 3 <= n <= 10^5, 0 <= arr[i] <= 10^6; strictly increasing then strictly decreasing
// (either part may be empty).

/// Bitonic array of length [n] with its maximum at index [p], values in [lo, hi].
List<int> _bitonic(Gen g, int n, int p, int lo, int hi) {
  final peak = g.integer(lo + (p > n - 1 - p ? p : n - 1 - p), hi);
  final left = g.distinctInts(p, lo, peak - 1)..sort();
  final right = g.distinctInts(n - 1 - p, lo, peak - 1)..sort((a, b) => b.compareTo(a));
  return [...left, peak, ...right];
}

final suite = Suite(
  seed: 110212,
  cases: (g) => [
    Case([<int>[1, 2, 4, 5, 7, 8, 3]]),
    Case([<int>[10, 20, 30, 40, 50]]),
    Case([<int>[120, 100, 80, 20, 0]]),
    Case([<int>[1, 3, 2]]),
    Case([<int>[1, 2, 3]]),
    Case([<int>[3, 2, 1]]),
    Case([<int>[0, 1000000, 0]]),
    Case([<int>[1, 5, 4, 3, 2, 1]]),
    Case([<int>[1, 2, 3, 4, 5, 1]]),
    Case([<int>[1, 3, 4, 2]]),
    for (var i = 0; i < 35; i++)
      (() {
        final n = g.integer(3, 40);
        return Case([_bitonic(g, n, g.pick([0, n - 1, g.integer(0, n - 1), g.integer(0, n - 1)]), 0, g.pick([100, 1000000]))]);
      })(),
    Case([_bitonic(g, 100000, 54321, 0, 1000000)], large: true),
    Case([_bitonic(g, 100000, 99999, 0, 1000000)], large: true),
    Case([_bitonic(g, 100000, 0, 0, 1000000)], large: true),
    Case([_bitonic(g, 100000, 3, 0, 1000000)], large: true),
  ],
);
