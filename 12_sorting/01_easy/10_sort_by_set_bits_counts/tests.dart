import 'package:dsa_practice/testing.dart';

// Constraints (GfG Sort by Set Bit Count): 1 <= n <= 1e5, 1 <= arr[i] <= 1e6.
// Ties (same set-bit count) keep their original order (stable).
final suite = Suite(
  seed: 120110,
  cases: (g) => [
    Case([<int>[5, 2, 3, 9, 4, 6, 7, 15, 32]]),
    Case([<int>[1, 2, 3, 4, 5, 6]]),
    Case([<int>[7]]),
    Case([<int>[4, 2, 1, 8]]),
    Case([<int>[3, 3, 3]]),
    Case([<int>[1, 3, 7, 15]]),
    Case([<int>[15, 7, 3, 1]]),
    Case([<int>[1000000, 524287, 1, 999999]]),
    for (var i = 0; i < 15; i++) Case([g.ints(g.integer(1, 30), 1, 64)]),
    for (var i = 0; i < 10; i++) Case([g.ints(g.integer(1, 40), 1, 1000000)]),
    Case([g.ints(100000, 1, 1000000)], large: true),
    Case([g.ints(100000, 1, 64)], large: true),
    Case([List<int>.generate(100000, (i) => 1 << (i % 20))], large: true),
  ],
);
