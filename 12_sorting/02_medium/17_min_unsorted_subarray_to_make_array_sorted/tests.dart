import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= n <= 10^6, 1 <= arr[i] <= 10^6 (duplicates allowed). Already sorted -> [0, 0].

/// A sorted array with one random block shuffled.
List<int> _block(Gen g, int n, int hi) {
  final a = g.sortedInts(n, 1, hi);
  final s = g.integer(0, n - 1), e = g.integer(s, n - 1);
  final mid = a.sublist(s, e + 1)..shuffle(g.r);
  a.setRange(s, e + 1, mid);
  return a;
}

final suite = Suite(
  seed: 120217,
  cases: (g) => [
    Case([<int>[10, 12, 20, 30, 25, 40, 32, 31, 35, 50, 60]]),
    Case([<int>[0, 1, 15, 25, 6, 7, 30, 40, 50]]),
    Case([<int>[30, 20, 10]]),
    Case([<int>[1]]),
    Case([<int>[1, 2, 3, 4, 5]]),
    Case([<int>[5, 5, 5, 5]]),
    Case([<int>[2, 1]]),
    Case([<int>[1, 2]]),
    Case([<int>[1, 3, 2, 4, 5]]),
    Case([<int>[1, 2, 3, 5, 4]]),
    Case([<int>[2, 1, 3, 4, 5]]),
    Case([<int>[1, 2, 2, 2, 1]]),
    Case([<int>[3, 3, 1, 3, 3]]),
    Case([<int>[1, 3, 3, 2, 2, 4]]),
    Case([<int>[5, 1, 2, 3, 4]]),
    Case([<int>[2, 3, 4, 5, 1]]),
    for (var i = 0; i < 15; i++) Case([g.ints(g.integer(1, 8), 1, 5)]),
    for (var i = 0; i < 15; i++) Case([_block(g, g.integer(1, 40), g.pick([10, 1000000]))]),
    Case([_block(g, 1000000, 1000000)], large: true),
    Case([g.ints(1000000, 1, 1000000)], large: true),
    Case([g.sortedInts(1000000, 1, 1000000)], large: true),
    Case([
      [...g.sortedInts(999999, 2, 1000000), 1]
    ], large: true),
  ],
);
