import 'package:dsa_practice/testing.dart';

// Constraints (GfG Missing Element in Range): 1 <= n <= 1e5, 1 <= arr[i] <= 1e5, 1 <= low <= high <= 1e5.
// arr may contain duplicates and values outside [low, high].
final suite = Suite(
  seed: 120109,
  cases: (g) => [
    Case([<int>[10, 12, 11, 15], 10, 15]),
    Case([<int>[1, 4, 11, 51, 15], 50, 55]),
    Case([<int>[5], 5, 5]),
    Case([<int>[5], 4, 4]),
    Case([<int>[1, 2, 3], 1, 3]),
    Case([<int>[3, 3, 3], 1, 5]),
    Case([<int>[100, 200], 1, 10]),
    Case([<int>[1, 100000], 1, 100000]),
    Case([<int>[2, 4, 6, 8], 1, 9]),
    for (var i = 0; i < 25; i++)
      () {
        final lo = g.integer(1, 40);
        return Case([g.ints(g.integer(1, 30), 1, 60), lo, lo + g.integer(0, 25)]);
      }(),
    Case([g.ints(100000, 1, 100000), 1, 100000], large: true),
    Case([g.ints(100000, 50000, 100000), 1, 100000], large: true),
    Case([g.distinctInts(100000, 1, 100000), 1, 100000], large: true),
  ],
);
