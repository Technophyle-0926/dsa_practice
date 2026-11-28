import 'package:dsa_practice/testing.dart';

// GfG constraints: 1 <= n <= 10^6, 0 <= arr[i] <= 10^6.
final suite = Suite(
  seed: 110201,
  cases: (g) => [
    Case([<int>[10, 20, 4]]),
    Case([<int>[20, 10, 20, 4, 100]]),
    Case([<int>[0]]),
    Case([<int>[1000000]]),
    Case([<int>[5, 5, 5, 5]]),
    Case([<int>[1000000, 3, 2]]),
    Case([<int>[1, 2, 3, 4, 5]]),
    Case([<int>[5, 4, 3, 2, 1]]),
    Case([<int>[0, 0, 1]]),
    for (var i = 0; i < 15; i++) Case([g.ints(g.integer(1, 30), 0, 10)]),
    for (var i = 0; i < 15; i++) Case([g.ints(g.integer(1, 60), 0, 1000000)]),
    Case([g.ints(1000000, 0, 1000000)], large: true),
    Case([g.sortedInts(1000000, 0, 1000000)], large: true),
    Case([g.sortedInts(1000000, 0, 1000000).reversed.toList()], large: true),
  ],
);
