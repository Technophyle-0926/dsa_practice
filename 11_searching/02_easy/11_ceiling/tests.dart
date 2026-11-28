import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= n <= 10^5, 1 <= arr[i] <= 10^6, 0 <= x <= 10^6, arr sorted non-decreasing.
final suite = Suite(
  seed: 110211,
  cases: (g) => [
    Case([<int>[1, 2, 8, 10, 11, 12, 19], 5]),
    Case([<int>[1, 2, 8, 10, 11, 12, 19], 20]),
    Case([<int>[1, 1, 2, 8, 10, 11, 12, 19], 0]),
    Case([<int>[1, 2, 8, 10, 11, 12, 19], 8]),
    Case([<int>[1, 2, 8, 10, 11, 12, 19], 19]),
    Case([<int>[1, 2, 8, 10, 11, 12, 19], 1]),
    Case([<int>[5], 5]),
    Case([<int>[5], 4]),
    Case([<int>[5], 6]),
    Case([<int>[3, 3, 3, 3], 3]),
    Case([<int>[3, 3, 3, 3], 2]),
    Case([<int>[3, 3, 3, 3], 4]),
    Case([<int>[1, 2, 2, 2, 2, 7], 2]),
    Case([<int>[1, 2, 2, 2, 2, 7], 3]),
    Case([<int>[1, 1000000], 1000000]),
    for (var i = 0; i < 35; i++)
      (() {
        final hi = g.pick([5, 30, 1000000]);
        final arr = g.sortedInts(g.integer(1, 30), 1, hi);
        return Case([arr, g.coin(0.4) ? g.pick(arr) : g.integer(0, hi + 1 > 1000000 ? 1000000 : hi + 1)]);
      })(),
    Case([g.sortedInts(100000, 1, 1000000), 500000], large: true),
    Case([List<int>.filled(100000, 7), 7], large: true),
    Case([g.sortedInts(100000, 1, 999999), 1000000], large: true),
    Case([g.sortedInts(100000, 2, 1000), 1], large: true),
  ],
);
