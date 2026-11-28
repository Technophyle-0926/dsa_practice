import 'package:dsa_practice/testing.dart';

// No GfG practice page; assumed constraints: 1 <= n <= 10^5, arr is a permutation of 1..n.
// Each number may be swapped with the element on its left at most twice; -1 when unreachable.

/// A reachable permutation: random left-swaps from sorted order, each number moving left at most twice.
List<int> _reachable(Gen g, int n, int steps) {
  final p = [for (var i = 1; i <= n; i++) i];
  final moved = List<int>.filled(n + 1, 0);
  if (n < 2) return p;
  for (var s = 0; s < steps; s++) {
    final j = g.integer(1, n - 1);
    final v = p[j];
    if (v > p[j - 1] && moved[v] < 2) {
      p[j] = p[j - 1];
      p[j - 1] = v;
      moved[v]++;
    }
  }
  return p;
}

/// A reachable prefix on 1..n-4, then n jumps three places left: unreachable.
List<int> _tooFar(Gen g, int n) => [..._reachable(g, n - 4, 2 * n), n, n - 3, n - 2, n - 1];

final suite = Suite(
  seed: 120308,
  cases: (g) => [
    Case([<int>[1, 2, 5, 3, 4]]),
    Case([<int>[5, 1, 2, 3, 4]]),
    Case([<int>[1]]),
    Case([<int>[1, 2]]),
    Case([<int>[2, 1]]),
    Case([<int>[3, 1, 2]]),
    Case([<int>[3, 2, 1]]),
    Case([<int>[1, 2, 3, 4, 5]]),
    Case([<int>[4, 1, 2, 3]]),
    Case([<int>[2, 3, 4, 1]]),
    Case([<int>[2, 1, 5, 3, 4]]),
    Case([<int>[2, 5, 1, 3, 4]]),
    Case([<int>[1, 2, 5, 3, 7, 8, 6, 4]]),
    Case([<int>[5, 4, 3, 2, 1]]),
    for (var i = 0; i < 10; i++) Case([g.permutation(g.integer(1, 7), oneBased: true)]),
    for (var i = 0; i < 15; i++)
      (() {
        final n = g.integer(2, 30);
        return Case([_reachable(g, n, g.integer(1, 3 * n))]);
      })(),
    for (var i = 0; i < 5; i++) Case([_tooFar(g, g.integer(5, 30))]),
    Case([_reachable(g, 100000, 400000)], large: true),
    Case([_reachable(g, 100000, 50000)], large: true),
    Case([_tooFar(g, 100000)], large: true),
  ],
);
