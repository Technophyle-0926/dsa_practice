import 'package:dsa_practice/testing.dart';

// Constraints (GfG Insertion Sort for Singly Linked List): 1 <= nodes <= 1000, 1 <= data <= 1e3.
// Linked lists are passed as value lists; the runner builds a fresh ListNode chain per call.
final suite = Suite(
  seed: 120105,
  cases: (g) => [
    Case([<int>[10, 30, 20, 5]]),
    Case([<int>[20, 4, 3]]),
    Case([<int>[1]]),
    Case([<int>[2, 1]]),
    Case([<int>[1, 2]]),
    Case([<int>[5, 5, 5, 5]]),
    Case([<int>[1, 2, 3, 4, 5]]),
    Case([<int>[5, 4, 3, 2, 1]]),
    Case([<int>[3, 1, 3, 1, 2, 2]]),
    Case([<int>[1000, 1, 1000, 1]]),
    for (var i = 0; i < 15; i++) Case([g.ints(g.integer(1, 30), 1, 1000)]),
    for (var i = 0; i < 10; i++) Case([g.ints(g.integer(1, 20), 1, 4)]),
    Case([g.ints(1000, 1, 1000)], large: true),
    Case([g.sortedInts(1000, 1, 1000).reversed.toList()], large: true),
    Case([g.sortedInts(1000, 1, 1000)], large: true),
  ],
);
