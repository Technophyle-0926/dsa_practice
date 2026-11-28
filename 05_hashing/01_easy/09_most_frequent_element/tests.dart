import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= arr.length <= 1e5, 1 <= arr[i] <= 1e6. Ties -> largest element.
final suite = Suite(
  seed: 50109,
  cases: (g) => [
    Case([<int>[1, 3, 2, 1, 4, 1]]),
    Case([<int>[10, 20, 10, 20, 30, 20, 20]]),
    Case([<int>[1, 2, 2, 4, 1]]),
    Case([<int>[5]]),
    Case([<int>[2, 1]]),
    Case([<int>[1, 2]]),
    Case([<int>[9, 9, 9]]),
    Case([<int>[3, 1, 2, 4]]),
    Case([<int>[1000000, 1, 1, 1000000]]),
    Case([<int>[7, 7, 3, 3, 3, 9, 9]]),
    for (var i = 0; i < 30; i++) Case([g.ints(g.integer(1, 40), 1, g.pick([3, 6, 20, 1000000]))]),
    Case([g.ints(100000, 1, 1000000)], large: true),
    Case([g.distinctInts(100000, 1, 1000000)], large: true),
    Case([g.ints(100000, 1, 100)], large: true),
  ],
);
