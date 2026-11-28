import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= n <= 1e5, -1e4 <= arr[i] <= 1e4, 1 <= target <= 1e4.
final suite = Suite(
  seed: 50111,
  cases: (g) => [
    Case([<int>[1, 5, 7, -1, 5], 6]),
    Case([<int>[1, 1, 1, 1], 2]),
    Case([<int>[10, 12, 10, 15, -1], 125]),
    Case([<int>[5], 10]),
    Case([<int>[5, 5], 10]),
    Case([<int>[3, 4], 10]),
    Case([<int>[-9999, 10000, 10000], 1]),
    Case([<int>[-5, 6, 15, -4, 1, 0], 1]),
    Case([<int>[2, 2, 2, 8, 8], 10]),
    Case([<int>[-10000, 10000, 10000, 1, 9999], 10000]),
    for (var i = 0; i < 15; i++) Case([g.ints(g.integer(1, 30), -10, 10), g.integer(1, 12)]),
    for (var i = 0; i < 15; i++) Case([g.ints(g.integer(1, 40), -10000, 10000), g.integer(1, 10000)]),
    Case([g.ints(100000, -10000, 10000), 777], large: true),
    Case([List<int>.filled(100000, 5000), 10000], large: true),
    Case([g.ints(100000, 1, 50), 50], large: true),
  ],
);
