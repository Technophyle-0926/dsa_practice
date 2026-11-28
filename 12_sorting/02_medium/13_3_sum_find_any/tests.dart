import 'package:dsa_practice/testing.dart';

// GfG constraints: 3 <= n <= 10^3, 1 <= arr[i] <= 10^5, 1 <= target <= 3*10^5.
// The three elements must be at different indices.

Case _rand(Gen g, int n, int hi, {bool large = false}) =>
    Case([g.ints(n, 1, hi), g.integer(3, 3 * hi)], large: large);

/// A target that some triplet of [arr] reaches.
Case _hit(Gen g, List<int> arr, {bool large = false}) {
  final idx = g.distinctInts(3, 0, arr.length - 1);
  return Case([arr, arr[idx[0]] + arr[idx[1]] + arr[idx[2]]], large: large);
}

final suite = Suite(
  seed: 120213,
  cases: (g) => [
    Case([<int>[1, 4, 45, 6, 10, 8], 13]),
    Case([<int>[1, 2, 4, 3, 6, 7], 10]),
    Case([<int>[40, 20, 10, 3, 6, 7], 24]),
    Case([<int>[1, 2, 3], 6]),
    Case([<int>[1, 2, 3], 7]),
    Case([<int>[2, 2, 2], 6]),
    Case([<int>[2, 2, 5], 6]), // an element can't be reused
    Case([<int>[1, 1, 1, 1], 3]),
    Case([<int>[1, 1, 1, 1], 4]),
    Case([<int>[100000, 100000, 100000], 300000]),
    Case([<int>[5, 1, 3], 1]),
    for (var i = 0; i < 10; i++) _rand(g, g.integer(3, 10), 20),
    for (var i = 0; i < 10; i++) _hit(g, g.ints(g.integer(3, 50), 1, 100000)),
    for (var i = 0; i < 10; i++) _rand(g, g.integer(3, 50), 100000),
    // Even values only, odd target: never reachable (full search).
    Case([[for (var i = 0; i < 1000; i++) 2 * g.integer(1, 50000)], 150001], large: true),
    _hit(g, g.distinctInts(1000, 1, 100000), large: true),
    Case([g.ints(1000, 1, 1000), 299999], large: true),
  ],
);
