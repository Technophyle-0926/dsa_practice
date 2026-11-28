import 'package:dsa_practice/testing.dart';

// Constraints chosen (GfG): 3 <= arr.length <= 10^3, -10^3 <= arr[i] <= 10^3, -3*10^3 <= target <= 3*10^3.
final suite = Suite(
  seed: 50203,
  cases: (g) => [
    Case([<int>[0, -1, 2, -3, 1], -2]),
    Case([<int>[1, -2, 1, 0, 5], 1]),
    Case([<int>[0, 0, 0], 0]),
    Case([<int>[1, 2, 3], 6]),
    Case([<int>[1, 2, 3], 7]),
    Case([<int>[2, 2, 2, 2, 2, 2, 2, 2, 2, 2], 6]),
    Case([<int>[2, 2, 2, 2, 2, 2, 2, 2, 2, 2], 5]),
    Case([<int>[1, 1, 2, 2, 3, 3], 6]),
    Case([<int>[-1, -1, -1, 2, 2, 2], 0]),
    Case([<int>[-1000, -1000, -1000, 1000], -3000]),
    Case([<int>[1000, 1000, 1000], 3000]),
    Case([<int>[5, -5, 0, 5, -5, 0], 0]),
    for (var i = 0; i < 20; i++) Case([g.ints(g.integer(3, 12), -5, 5), g.integer(-10, 10)]),
    for (var i = 0; i < 15; i++) Case([g.ints(g.integer(3, 40), -30, 30), g.integer(-40, 40)]),
    Case([g.ints(1000, -1000, 1000), g.integer(-300, 300)], large: true),
    Case([List<int>.filled(1000, 0), 0], large: true),
    Case([g.ints(1000, -5, 5), 1], large: true),
    Case([g.distinctInts(1000, -1000, 1000), g.integer(-100, 100)], large: true),
  ],
);
