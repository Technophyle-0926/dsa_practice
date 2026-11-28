import 'package:dsa_practice/testing.dart';

// Constraints (GfG): arr.length <= 1e5, 0 <= arr[i] <= 2e7. Used here: n >= 3 and a non-decreasing
// progression (common difference d >= 0), so "one element missing" and "already complete" never
// describe the same array (with n = 2, e.g. [1, 3] could mean 2 missing or 5 next).

/// An AP of [n] elements: first [a0], difference [d]; with [complete] false, one interior term of
/// an (n+1)-term AP is removed.
List<int> _ap(Gen g, int n, int a0, int d, bool complete) {
  if (complete) return [for (var i = 0; i < n; i++) a0 + i * d];
  final miss = g.integer(1, n - 1);
  return [for (var i = 0; i <= n; i++) if (i != miss) a0 + i * d];
}

Case _case(Gen g, int n, int maxD, {bool large = false}) {
  final d = g.integer(0, maxD);
  final a0 = g.integer(0, 20000000 - n * d);
  return Case([_ap(g, n, a0, d, g.coin(0.2))], large: large);
}

final suite = Suite(
  seed: 110311,
  cases: (g) => [
    Case([<int>[2, 4, 8, 10, 12, 14]]),
    Case([<int>[1, 6, 11, 16, 21, 31]]),
    Case([<int>[1, 2, 3, 4]]),
    Case([<int>[2, 4, 6]]),
    Case([<int>[1, 3, 4]]),
    Case([<int>[1, 2, 4]]),
    Case([<int>[0, 0, 0]]),
    Case([<int>[7, 7, 7, 7, 7]]),
    Case([<int>[0, 10000000, 20000000]]),
    Case([<int>[0, 5000000, 15000000, 20000000]]),
    Case([<int>[3, 9, 12, 15, 18, 21, 24]]),
    Case([<int>[3, 6, 9, 12, 15, 18, 24]]),
    for (var i = 0; i < 15; i++) _case(g, g.integer(3, 10), 5),
    for (var i = 0; i < 15; i++) _case(g, g.integer(3, 60), 1000),
    (() {
      final n = 100000;
      return Case([_ap(g, n, 5, 199, false)], large: true);
    })(),
    Case([_ap(g, 100000, 0, 199, true)], large: true),
    Case([[for (var i = 0; i <= 100000; i++) if (i != 99999) 3 + i * 150]], large: true),
  ],
);
