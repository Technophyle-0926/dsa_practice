import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= n <= 10^5, 1 <= arr[i] <= 10^5, 1 <= k <= number of distinct elements.
// Order: higher frequency first; equal frequency -> larger value first.

Case _random(Gen g, int n, int lo, int hi, {bool large = false}) {
  final arr = g.ints(n, lo, hi);
  final distinct = arr.toSet().length;
  return Case([arr, g.integer(1, distinct)], large: large);
}

final suite = Suite(
  seed: 120302,
  cases: (g) => [
    Case([<int>[3, 1, 4, 4, 5, 2, 6, 1], 2]),
    Case([<int>[7, 10, 11, 5, 2, 5, 5, 7, 11, 8, 9], 4]),
    Case([<int>[9], 1]),
    Case([<int>[2, 2, 2, 2], 1]),
    Case([<int>[1, 2, 3, 4, 5], 5]),
    Case([<int>[1, 2, 3, 4, 5], 2]),
    Case([<int>[5, 1, 1, 5, 3, 3], 2]),
    Case([<int>[1, 1, 1, 2, 2, 3], 3]),
    Case([<int>[100000, 1, 100000, 1], 1]),
    for (var i = 0; i < 25; i++) _random(g, g.integer(1, 40), 1, g.pick([3, 10, 50, 100000])),
    _random(g, 100000, 1, 100000, large: true),
    _random(g, 100000, 1, 1000, large: true),
    Case([[for (var i = 1; i <= 100000; i++) i], 100000], large: true),
  ],
);
