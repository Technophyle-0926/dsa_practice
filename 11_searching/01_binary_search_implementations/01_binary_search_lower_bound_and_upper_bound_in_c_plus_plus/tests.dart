import 'package:dsa_practice/testing.dart';

// Constraints (no GfG practice page; standard): 0 <= n <= 10^6, arr sorted ascending, -10^9 <= arr[i], target <= 10^9.
final suite = Suite(
  seed: 110101,
  cases: (g) => [
    Case([<int>[1, 2, 4, 4, 5], 4]),
    Case([<int>[1, 2, 4, 4, 5], 3]),
    Case([<int>[1, 2, 4, 4, 5], 0]),
    Case([<int>[1, 2, 4, 4, 5], 6]),
    Case([<int>[1, 2, 4, 4, 5], 5]),
    Case([<int>[1, 2, 4, 4, 5], 1]),
    Case([<int>[], 7]),
    Case([<int>[7], 7]),
    Case([<int>[7], 3]),
    Case([<int>[7], 9]),
    Case([<int>[3, 3, 3, 3], 3]),
    Case([<int>[3, 3, 3, 3], 2]),
    Case([<int>[3, 3, 3, 3], 4]),
    Case([<int>[-5, -3, -3, 0, 2], -3]),
    Case([<int>[-1000000000, 0, 1000000000], 1000000000]),
    Case([<int>[-1000000000, 0, 1000000000], -1000000000]),
    for (var i = 0; i < 25; i++) Case([g.sortedInts(g.integer(0, 30), -15, 15), g.integer(-17, 17)]),
    for (var i = 0; i < 10; i++) Case([g.sortedInts(g.integer(1, 40), -1000000000, 1000000000), g.integer(-1000000000, 1000000000)]),
    Case([g.sortedInts(1000000, -1000000000, 1000000000), g.integer(-1000000000, 1000000000)], large: true),
    Case([g.sortedInts(1000000, 0, 10), 5], large: true),
    Case([g.sortedInts(1000000, 0, 1000000000), 1000000000], large: true),
  ],
);
