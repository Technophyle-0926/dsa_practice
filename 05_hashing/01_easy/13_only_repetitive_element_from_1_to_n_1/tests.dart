import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 2 <= n <= 1e5; arr holds 1..n-1 once each plus one extra copy of one of them.

/// Size n: each of 1..n-1 once, plus one extra copy of a value in 1..n-1, shuffled.
List<int> _withOneRepeat(Gen g, int n, [int? rep]) =>
    [for (var v = 1; v < n; v++) v, rep ?? g.integer(1, n - 1)]..shuffle(g.r);

final suite = Suite(
  seed: 50113,
  cases: (g) => [
    Case([<int>[1, 3, 2, 3, 4]]),
    Case([<int>[1, 5, 1, 2, 3, 4]]),
    Case([<int>[1, 1]]),
    Case([<int>[2, 1, 2]]),
    Case([<int>[1, 2, 1]]),
    Case([<int>[1, 2, 3, 4, 5, 6, 7, 7]]),
    Case([<int>[9, 1, 2, 3, 4, 5, 6, 7, 8, 9]]),
    for (var i = 0; i < 25; i++) Case([_withOneRepeat(g, g.integer(2, 40))]),
    Case([_withOneRepeat(g, 100000)], large: true),
    Case([_withOneRepeat(g, 100000, 99999)], large: true),
    Case([[for (var v = 1; v < 100000; v++) v, 1]], large: true),
  ],
);
