import 'package:dsa_practice/testing.dart';

// The subarray is non-empty. Constraints (GfG practice): 1 <= n <= 1e5, 1 <= arr[i] <= 1e5.

final suite = Suite(
  seed: 170303,
  cases: (g) => [
    Case([<int>[1, 2, 3, 4]]),
    Case([<int>[8, 1, 2, 12, 7, 6]]),
    Case([<int>[4, 6]]),
    Case([<int>[1]]),
    Case([<int>[100000]]),
    Case([<int>[5, 5]]),
    Case([<int>[7, 7, 7, 7]]),
    Case([<int>[1, 2, 4, 8, 16]]),
    Case([<int>[65536, 65535, 100000]]),
    Case([<int>[3, 3, 3]]),
    for (var i = 0; i < 30; i++) Case([g.ints(g.integer(1, 30), 1, g.pick([1, 3, 16, 1000, 100000]))]),
    Case([g.ints(100000, 1, 100000)], large: true),
    Case([g.ints(100000, 1, 100000)], large: true),
    Case([g.ints(100000, 65536, 100000)], large: true),
  ],
);
