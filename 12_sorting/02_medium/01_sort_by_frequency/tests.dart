import 'package:dsa_practice/testing.dart';

// Constraints: 1 <= n <= 1e5, 1 <= arr[i] <= 1e5. Higher frequency first; equal frequency: smaller value first.
final suite = Suite(
  seed: 120201,
  cases: (g) => [
    Case([<int>[5, 5, 4, 6, 4]]),
    Case([<int>[9, 9, 9, 2, 5]]),
    Case([<int>[1]]),
    Case([<int>[7, 7, 7, 7]]),
    Case([<int>[5, 4, 3, 2, 1]]),
    Case([<int>[1, 2, 2, 3, 3, 3]]),
    Case([<int>[3, 1, 3, 2, 1, 3, 2, 1]]),
    Case([<int>[100000, 1, 100000, 1]]),
    Case([<int>[2, 3, 2, 4, 5, 12, 2, 3, 3, 3, 12]]),
    for (var i = 0; i < 20; i++) Case([g.ints(g.integer(1, 15), 1, 5)]),
    for (var i = 0; i < 10; i++) Case([g.ints(g.integer(1, 80), 1, 30)]),
    Case([g.ints(100000, 1, 100000)], large: true),
    Case([g.ints(100000, 1, 300)], large: true),
    Case([
      [for (var v = 1; v <= 446; v++) for (var c = 0; c < v; c++) v]..shuffle(g.r)
    ], large: true),
  ],
);
