import 'package:dsa_practice/testing.dart';

// The subarray must be non-empty.
// Constraints (GfG practice): 1 <= n <= 1e5, 1 <= arr[i] <= 1e5.

final suite = Suite(
  seed: 20111,
  cases: (g) => [
    Case([<int>[1, 2, 3, 4]]),
    Case([<int>[8, 1, 2, 12, 7, 6]]),
    Case([<int>[4, 6]]),
    Case([<int>[1]]),
    Case([<int>[100000]]),
    Case([<int>[5, 5]]),
    Case([<int>[7, 7, 7, 7]]),
    Case([<int>[65536, 65535, 100000]]),
    Case([<int>[1, 2, 4, 8, 16]]),
    for (var i = 0; i < 30; i++) Case([g.ints(g.integer(1, 25), 1, g.pick([1, 7, 100, 1000, 100000]))]),
    Case([g.ints(100000, 1, 100000)], large: true),
    Case([g.ints(100000, 1, 100000)], large: true),
    Case([g.ints(100000, 65536, 100000)], large: true),
  ],
);
