import 'package:dsa_practice/testing.dart';

// GfG constraints (as remembered): 1 <= n <= 100, -100 <= arr[i] <= 100, -1000 <= target <= 1000.
// Quadruplets may come in any order (compared unordered); each one must be sorted ascending.

/// A target that some four distinct positions of [arr] reach.
Case _hit(Gen g, List<int> arr, {bool large = false}) {
  final idx = g.distinctInts(4, 0, arr.length - 1);
  return Case([arr, idx.fold<int>(0, (s, i) => s + arr[i])], large: large);
}

final suite = Suite(
  seed: 120304,
  unordered: true,
  cases: (g) => [
    Case([<int>[10, 11, 10, 12, 11], 43]),
    Case([<int>[10, 2, 3, 4, 5, 7, 8], 23]),
    Case([<int>[1, 1, 1, 1, 1, 1], 4]),
    Case([<int>[1], 1]),
    Case([<int>[1, 2, 3], 6]),
    Case([<int>[1, 2, 3, 4], 10]),
    Case([<int>[1, 2, 3, 4], 11]),
    Case([<int>[0, 0, 0, 0], 0]),
    Case([<int>[2, 2, 2, 2, 2], 8]),
    Case([<int>[1, 0, -1, 0, -2, 2], 0]),
    Case([<int>[-100, -100, -100, -100, 100], -400]),
    Case([<int>[100, 100, 100, 100], 400]),
    Case([<int>[100, 100, 100, 100], 1000]),
    Case([<int>[5, 5, 3, 5, 1, -5, 1], 6]),
    for (var i = 0; i < 12; i++) Case([g.ints(g.integer(1, 10), -3, 3), g.integer(-8, 8)]),
    for (var i = 0; i < 10; i++) _hit(g, g.ints(g.integer(4, 30), -20, 20)),
    for (var i = 0; i < 8; i++) _hit(g, g.ints(g.integer(4, 40), -100, 100)),
    for (var i = 0; i < 4; i++) Case([g.ints(g.integer(4, 40), -100, 100), g.integer(-1000, 1000)]),
    _hit(g, g.ints(100, -100, 100), large: true),
    Case([g.ints(100, -5, 5), 0], large: true),
    Case([g.ints(100, -100, 100), 0], large: true),
    Case([List<int>.filled(100, 7), 28], large: true),
  ],
);
