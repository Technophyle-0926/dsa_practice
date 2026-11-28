import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= n <= 10^4, 1 <= arr[i] <= 10^6, 1 <= k <= n.
final suite = Suite(
  seed: 110213,
  cases: (g) => [
    Case([<int>[3, 4, 2, 2, 1, 2, 3, 3], 4]),
    Case([<int>[9, 10, 7, 9, 2, 9, 10], 3]),
    Case([<int>[1], 1]),
    Case([<int>[5, 5, 5, 5], 1]),
    Case([<int>[5, 5, 5, 5], 4]),
    Case([<int>[1, 2, 3, 4], 4]),
    Case([<int>[1, 2, 3, 4], 1]),
    Case([<int>[1, 1, 2, 2], 2]),
    Case([<int>[1, 1, 2, 2, 3], 2]),
    Case([<int>[1, 1, 1, 2, 2, 3, 3], 2]),
    Case([<int>[1000000, 1000000, 1], 2]),
    for (var i = 0; i < 35; i++)
      (() {
        final n = g.integer(1, 40);
        return Case([g.ints(n, 1, g.pick([2, 5, 10, 1000000])), g.integer(1, n)]);
      })(),
    Case([g.ints(10000, 1, 1000000), 10000], large: true),
    Case([g.ints(10000, 1, 100), 50], large: true),
    Case([g.ints(10000, 1, 5000), 5000], large: true),
  ],
);
