import 'package:dsa_practice/testing.dart';

// Constraints (GfG Bitonic Generator Sort; standard): 1 <= n <= 1e5, 0 <= arr[i] <= 1e5.
final suite = Suite(
  seed: 120111,
  cases: (g) => [
    Case([<int>[1, 8, 2, 3, 4, 5, 6, 7]]),
    Case([<int>[3, 1, 2, 4, 5, 9, 13, 14, 12]]),
    Case([<int>[5]]),
    Case([<int>[1, 2]]),
    Case([<int>[2, 1]]),
    Case([<int>[4, 4, 4, 4, 4]]),
    Case([<int>[0, 100000, 0, 100000]]),
    Case([<int>[9, 8, 7, 6, 5, 4, 3, 2, 1, 0]]),
    for (var i = 0; i < 15; i++) Case([g.ints(g.integer(1, 30), 0, 100)]),
    for (var i = 0; i < 10; i++) Case([g.ints(g.integer(1, 15), 0, 3)]),
    Case([g.ints(100000, 0, 100000)], large: true),
    Case([g.ints(99999, 0, 10)], large: true),
    Case([List<int>.generate(100000, (i) => i)], large: true),
  ],
);
