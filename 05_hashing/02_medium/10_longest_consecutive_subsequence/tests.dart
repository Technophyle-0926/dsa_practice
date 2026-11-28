import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= arr.length <= 10^5, 0 <= arr[i] <= 10^5. Duplicates count once.
final suite = Suite(
  seed: 50210,
  cases: (g) => [
    Case([<int>[2, 6, 1, 9, 4, 5, 3]]),
    Case([<int>[1, 9, 3, 10, 4, 20, 2]]),
    Case([<int>[15, 13, 12, 14, 11, 10, 9]]),
    Case([<int>[1, 2, 2, 3]]),
    Case([<int>[0]]),
    Case([<int>[100000]]),
    Case([<int>[7, 7, 7, 7]]),
    Case([<int>[0, 1]]),
    Case([<int>[1, 3]]),
    Case([<int>[5, 4, 3, 2, 1, 0]]),
    Case([<int>[2, 4, 6, 8]]),
    Case([<int>[0, 100000, 99999, 1]]),
    Case([<int>[3, 3, 2, 2, 1, 1, 10, 11, 12, 13]]),
    for (var i = 0; i < 20; i++) Case([g.ints(g.integer(1, 15), 0, 20)]),
    for (var i = 0; i < 15; i++) Case([g.ints(g.integer(1, 60), 0, 120)]),
    Case([g.ints(100000, 0, 100000)], large: true),
    Case([g.permutation(100000)], large: true),
    Case([g.ints(100000, 0, 5000)], large: true),
    Case([
      [for (var v = 0; v <= 100000; v++) if (v % 997 != 0 || v == 0) v]..shuffle(g.r),
    ], large: true),
  ],
);
