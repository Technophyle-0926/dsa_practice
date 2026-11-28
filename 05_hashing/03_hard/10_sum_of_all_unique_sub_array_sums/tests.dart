import 'package:dsa_practice/testing.dart';

// No GfG practice page; article expects O(n^2) with hashing. Constraints used: 1 <= n <= 1000,
// 1 <= arr[i] <= 10^5 (positive, as the statement says).
final suite = Suite(
  seed: 50310,
  cases: (g) => [
    Case([<int>[3, 4, 5]]),
    Case([<int>[2, 4, 2]]),
    Case([<int>[7]]),
    Case([<int>[1, 1]]),
    Case([<int>[1, 1, 1, 1]]),
    Case([<int>[1, 2, 3]]),
    Case([<int>[100000, 100000, 1]]),
    for (var i = 0; i < 30; i++) Case([g.ints(g.integer(1, 30), 1, g.pick([2, 5, 10, 100, 100000]))]),
    Case([g.ints(1000, 1, 100000)], large: true),
    Case([g.ints(1000, 1, 10)], large: true),
    Case([List<int>.filled(1000, 1)], large: true),
  ],
);
