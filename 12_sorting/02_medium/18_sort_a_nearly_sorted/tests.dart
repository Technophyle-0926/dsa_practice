import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= n <= 10^6, 0 <= k < n, 1 <= arr[i] <= 10^6;
// every element is at most k positions from its sorted position.

/// Sorted values, each moved by at most k: reorder by (sorted index + random 0..k).
Case _nearly(Gen g, int n, int k, int hi, {bool large = false}) {
  final s = g.sortedInts(n, 1, hi);
  final key = [for (var i = 0; i < n; i++) i + g.integer(0, k)];
  final order = [for (var i = 0; i < n; i++) i]..sort((x, y) => key[x] != key[y] ? key[x] - key[y] : x - y);
  return Case([
    [for (final i in order) s[i]],
    k
  ], large: large);
}

final suite = Suite(
  seed: 120218,
  cases: (g) => [
    Case([<int>[2, 3, 1, 4], 2]),
    Case([<int>[1, 4, 5, 2, 3, 6, 7, 8, 9, 10], 2]),
    Case([<int>[7], 0]),
    Case([<int>[1, 2, 3, 4], 0]),
    Case([<int>[2, 1], 1]),
    Case([<int>[3, 3, 3], 1]),
    Case([<int>[5, 4, 3, 2, 1], 4]),
    Case([<int>[6, 5, 3, 2, 8, 10, 9], 3]),
    Case([<int>[10, 9, 8, 7, 4, 70, 60, 50], 4]),
    for (var i = 0; i < 15; i++)
      (() {
        final n = g.integer(1, 12);
        return _nearly(g, n, g.integer(0, n - 1), 10);
      })(),
    for (var i = 0; i < 15; i++)
      (() {
        final n = g.integer(1, 40);
        return _nearly(g, n, g.integer(0, n - 1), 1000000);
      })(),
    _nearly(g, 1000000, 3, 1000000, large: true),
    _nearly(g, 1000000, 1000, 1000000, large: true),
    _nearly(g, 1000000, 999999, 1000000, large: true),
  ],
);
