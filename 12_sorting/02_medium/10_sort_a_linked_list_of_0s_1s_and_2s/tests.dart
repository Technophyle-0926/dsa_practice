import 'package:dsa_practice/testing.dart';

// GfG constraints: 1 <= number of nodes <= 10^6, node values in {0, 1, 2}.
// Lists are given as values; the harness builds a fresh ListNode chain for every call.

final suite = Suite(
  seed: 120210,
  cases: (g) => [
    Case([<int>[1, 2, 2, 1, 2, 0, 2, 2]]),
    Case([<int>[2, 2, 0, 1]]),
    Case([<int>[0]]),
    Case([<int>[1]]),
    Case([<int>[2]]),
    Case([<int>[2, 1]]),
    Case([<int>[0, 0, 0]]),
    Case([<int>[2, 2, 2, 2]]),
    Case([<int>[2, 1, 0]]),
    Case([<int>[0, 1, 2]]),
    Case([<int>[1, 0, 1, 0]]),
    Case([<int>[2, 0, 2, 0, 2]]),
    for (var i = 0; i < 20; i++) Case([g.ints(g.integer(1, 15), 0, 2)]),
    for (var i = 0; i < 10; i++) Case([g.ints(g.integer(16, 200), 0, 2)]),
    Case([g.ints(1000000, 0, 2)], large: true),
    Case([[for (var i = 0; i < 1000000; i++) 2 - i * 3 ~/ 1000000]], large: true),
    Case([g.ints(1000000, 1, 2)], large: true),
  ],
);
