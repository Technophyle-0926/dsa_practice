import 'package:dsa_practice/testing.dart';

// Constraints (assumed; GfG "Count quadruplets with given sum"): 1 <= n <= 200,
// -1000 <= arr[i] <= 1000, -4000 <= target <= 4000.

final suite = Suite(
  seed: 50302,
  cases: (g) => [
    Case([<int>[1, 5, 3, 1, 2, 10], 20]),
    Case([<int>[1, 1, 1, 1, 1], 4]),
    Case([<int>[4, 3, -13, 3], -3]),
    Case([<int>[1], 1]),
    Case([<int>[1, 2, 3], 6]),
    Case([<int>[1, 2, 3, 4], 10]),
    Case([<int>[1, 2, 3, 4], 11]),
    Case([<int>[0, 0, 0, 0, 0, 0], 0]),
    Case([<int>[-1000, -1000, -1000, -1000, 1000], -4000]),
    Case([<int>[1000, 1000, 1000, 1000, 1000], 4000]),
    Case([<int>[2, -2, 3, -3, 0, 0], 0]),
    for (var i = 0; i < 15; i++) Case([g.ints(g.integer(1, 10), -3, 3), g.integer(-6, 6)]),
    for (var i = 0; i < 15; i++)
      (() {
        final n = g.integer(4, 40);
        final m = g.pick([10, 100, 1000]);
        return Case([g.ints(n, -m, m), g.integer(-m, m)]);
      })(),
    Case([g.ints(200, -1000, 1000), 17], large: true),
    Case([g.ints(200, -5, 5), 0], large: true),
    Case([List<int>.filled(200, 7), 28], large: true),
  ],
);
