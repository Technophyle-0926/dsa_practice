import 'package:dsa_practice/testing.dart';

// Constraints chosen (GfG): 3 <= arr.length <= 10^3, -10^4 <= arr[i] <= 10^4.
// Each triplet is [i, j, k] with i < j < k; the triplets themselves may be returned in any order.
final suite = Suite(
  seed: 50204,
  unordered: true,
  cases: (g) => [
    Case([<int>[0, -1, 2, -3, 1]]),
    Case([<int>[1, -2, 1, 0, 5]]),
    Case([<int>[2, 3, 1, 0, 5]]),
    Case([<int>[0, 0, 0]]),
    Case([<int>[0, 0, 0, 0, 0, 0]]),
    Case([<int>[1, 2, 3]]),
    Case([<int>[-1, -1, -1, 2, 2, 2]]),
    Case([<int>[-1, 0, 1, 2, -1, -4]]),
    Case([<int>[10000, -10000, 0, -5000, -5000]]),
    Case([<int>[-10000, -10000, -10000]]),
    Case([<int>[3, -3, 3, -3, 0, 0]]),
    for (var i = 0; i < 20; i++) Case([g.ints(g.integer(3, 12), -5, 5)]),
    for (var i = 0; i < 15; i++) Case([g.ints(g.integer(3, 40), -30, 30)]),
    Case([g.ints(1000, -10000, 10000)], large: true),
    Case([g.ints(1000, -2000, 2000)], large: true),
    Case([g.ints(1000, 1, 10000)], large: true),
  ],
);
