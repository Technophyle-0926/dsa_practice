import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= n <= 10^5, 1 <= arr[i] <= 10^5, 1 <= k < n (README: k is smaller than n).
// Duplicates count separately (k-th element of the sorted array). Large inputs are random so a
// last-element-pivot quickselect stays fair.
final suite = Suite(
  seed: 110304,
  cases: (g) => [
    Case([<int>[10, 5, 4, 3, 48, 6, 2, 33, 53, 10], 4]),
    Case([<int>[7, 10, 4, 3, 20, 15], 3]),
    Case([<int>[2, 1], 1]),
    Case([<int>[1, 2], 1]),
    Case([<int>[5, 5, 5, 5], 3]),
    Case([<int>[3, 1, 2, 1, 3], 2]),
    Case([<int>[3, 1, 2, 1, 3], 4]),
    Case([<int>[1, 2, 3, 4, 5, 6], 5]),
    Case([<int>[6, 5, 4, 3, 2, 1], 5]),
    Case([<int>[100000, 1, 100000], 2]),
    for (var i = 0; i < 35; i++)
      (() {
        final n = g.integer(2, 40);
        return Case([g.ints(n, 1, g.pick([3, 20, 100000])), g.integer(1, n - 1)]);
      })(),
    Case([g.ints(100000, 1, 100000), 50000], large: true),
    Case([g.ints(100000, 1, 100000), 1], large: true),
    Case([g.ints(100000, 1, 100000), 99999], large: true),
    Case([g.ints(100000, 1, 1000), 31415], large: true),
  ],
);
