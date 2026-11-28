import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 3 <= n <= 10^3, -10^4 <= arr[i] <= 10^4. Each triplet is [i, j, k] with i < j < k;
// the triplets themselves may be returned in any order.
final suite = Suite(
  seed: 110301,
  unordered: true,
  cases: (g) => [
    Case([<int>[0, -1, 2, -3, 1]]),
    Case([<int>[1, -2, 1, 0, 5]]),
    Case([<int>[2, 3, 1, 0, 5]]),
    Case([<int>[0, 0, 0]]),
    Case([<int>[1, 2, 3]]),
    Case([<int>[-1, 0, 1]]),
    Case([<int>[0, 0, 0, 0, 0, 0]]),
    Case([<int>[-1, -1, 2, 2, -1]]),
    Case([<int>[10000, -10000, 0, 5000, -5000]]),
    Case([<int>[-10000, -10000, -10000]]),
    Case([<int>[3, -1, -2, 3, -1, -2, 0]]),
    for (var i = 0; i < 30; i++)
      (() {
        final n = g.integer(3, 30);
        final m = g.pick([2, 5, 20, 10000]);
        return Case([g.ints(n, -m, m)]);
      })(),
    Case([g.ints(1000, -10000, 10000)], large: true),
    Case([g.ints(1000, -1000, 1000)], large: true),
    Case([g.ints(1000, 1, 10000)], large: true),
  ],
);
