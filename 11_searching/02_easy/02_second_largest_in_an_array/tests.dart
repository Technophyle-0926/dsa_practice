import 'package:dsa_practice/testing.dart';

// GfG constraints: 2 <= n <= 10^5, 1 <= arr[i] <= 10^5. Returns -1 when no second largest distinct value exists.
final suite = Suite(
  seed: 110202,
  cases: (g) => [
    Case([<int>[12, 35, 1, 10, 34, 1]]),
    Case([<int>[10, 5, 10]]),
    Case([<int>[10, 10, 10]]),
    Case([<int>[1, 2]]),
    Case([<int>[2, 1]]),
    Case([<int>[7, 7]]),
    Case([<int>[1, 100000]]),
    Case([<int>[100000, 100000, 99999]]),
    Case([<int>[5, 4, 3, 2, 1]]),
    Case([<int>[1, 2, 3, 4, 5]]),
    Case([<int>[3, 3, 1, 1]]),
    Case([<int>[1, 1, 1, 2]]),
    for (var i = 0; i < 15; i++) Case([g.ints(g.integer(2, 30), 1, 4)]),
    for (var i = 0; i < 15; i++) Case([g.ints(g.integer(2, 60), 1, 100000)]),
    Case([g.ints(100000, 1, 100000)], large: true),
    Case([List<int>.filled(100000, 100000)], large: true),
    Case([g.sortedInts(100000, 1, 100000)], large: true),
  ],
);
