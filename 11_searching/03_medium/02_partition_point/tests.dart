import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 3 <= n <= 10^6, 1 <= arr[i] <= 10^6. Answer (GfG): the value of the FIRST (leftmost)
// element with all elements before it <= it and all after it >= it; the first and last elements never
// count; -1 if none.

/// Array with a partition element p at index [pos]: shuffled left part <= p, shuffled right part >= p.
List<int> _withPivot(Gen g, int n, int pos, int lo, int hi) {
  final p = g.integer(lo, hi);
  final left = g.ints(pos, lo, p)..shuffle(g.r);
  final right = g.ints(n - 1 - pos, p, hi)..shuffle(g.r);
  return [...left, p, ...right];
}

final suite = Suite(
  seed: 110302,
  cases: (g) => [
    Case([<int>[5, 1, 4, 3, 6, 8, 10, 7, 9]]),
    Case([<int>[5, 1, 4, 4]]),
    Case([<int>[4, 2, 5, 7]]),
    Case([<int>[11, 9, 12]]),
    Case([<int>[1, 2, 3]]),
    Case([<int>[3, 2, 1]]),
    Case([<int>[2, 2, 2]]),
    Case([<int>[1, 3, 2]]),
    Case([<int>[1, 2, 3, 4, 5]]),
    Case([<int>[5, 4, 3, 2, 1, 6]]),
    Case([<int>[3, 1, 2, 2, 5, 4]]),
    Case([<int>[2, 1, 3, 3, 5, 4]]),
    Case([<int>[1, 5, 5, 5, 2]]),
    Case([<int>[1000000, 1, 1000000, 1000000]]),
    for (var i = 0; i < 25; i++)
      (() {
        final n = g.integer(3, 30);
        return Case([_withPivot(g, n, g.integer(1, n - 2), 1, g.pick([5, 50, 1000000]))]);
      })(),
    for (var i = 0; i < 20; i++) Case([g.ints(g.integer(3, 12), 1, g.pick([3, 10, 1000000]))]),
    Case([g.ints(1000000, 1, 1000000)], large: true),
    Case([[for (var i = 0; i < 1000000; i++) i + 1]], large: true),
    Case([_withPivot(g, 1000000, 700000, 1, 1000000)], large: true),
  ],
);
