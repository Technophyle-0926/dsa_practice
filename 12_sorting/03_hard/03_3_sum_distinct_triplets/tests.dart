import 'package:dsa_practice/testing.dart';

// Constraints (GfG, standard): 3 <= n <= 10^3, -10^5 <= arr[i] <= 10^5, -3*10^5 <= target <= 3*10^5.
// Each triplet in non-decreasing order; the list of triplets may be in any order.

Case _hit(Gen g, List<int> arr, {bool large = false}) {
  final idx = g.distinctInts(3, 0, arr.length - 1);
  return Case([arr, arr[idx[0]] + arr[idx[1]] + arr[idx[2]]], large: large);
}

final suite = Suite(
  seed: 120303,
  unordered: true,
  cases: (g) => [
    Case([<int>[12, 3, 6, 1, 6, 9], 24]),
    Case([<int>[1, 1, 1, 1], 3]),
    Case([<int>[10, 12, 10, 15], 32]),
    Case([<int>[1, 2, 3], 7]),
    Case([<int>[1, 2, 3], 6]),
    Case([<int>[0, 0, 0], 0]),
    Case([<int>[2, 2, 5], 6]),
    Case([<int>[-1, 0, 1, 2, -1, -4], 0]),
    Case([<int>[0, 0, 0, 0, 0, 0], 0]),
    Case([<int>[100000, 100000, 100000, -100000], 300000]),
    Case([<int>[-100000, -100000, -100000], -300000]),
    for (var i = 0; i < 12; i++) Case([g.ints(g.integer(3, 10), -5, 5), g.integer(-8, 8)]),
    for (var i = 0; i < 10; i++) _hit(g, g.ints(g.integer(3, 50), -100000, 100000)),
    for (var i = 0; i < 8; i++) Case([g.ints(g.integer(3, 50), -20, 20), g.integer(-10, 10)]),
    _hit(g, g.ints(1000, -100000, 100000), large: true),
    Case([g.ints(1000, -100, 100), 0], large: true),
    Case([g.ints(1000, -1000, 1000), 7], large: true),
  ],
);
