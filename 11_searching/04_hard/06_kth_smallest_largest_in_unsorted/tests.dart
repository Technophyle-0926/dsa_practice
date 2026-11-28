import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 2 <= arr.length <= 1e5, 1 <= arr[i] <= 1e6, distinct; 1 <= k < arr.length (as the note says).

Case _case(Gen g, int n, int maxV, {bool large = false, int? k}) =>
    Case([g.distinctInts(n, 1, maxV), k ?? g.integer(1, n - 1)], large: large);

final suite = Suite(
  seed: 110406,
  cases: (g) => [
    Case([<int>[7, 10, 4, 3, 20, 15], 3]),
    Case([<int>[12, 3, 5, 7, 19], 2]),
    Case([<int>[1, 5, 2, 8, 3], 4]),
    Case([<int>[2, 1], 1]),
    Case([<int>[1, 2], 1]),
    Case([<int>[1000000, 1], 1]),
    Case([<int>[5, 4, 3, 2, 1], 1]),
    Case([<int>[5, 4, 3, 2, 1], 4]),
    Case([<int>[1, 2, 3, 4, 5, 6, 7], 6]),
    Case([<int>[1, 2, 3, 4, 5, 6, 7], 4]),
    Case([<int>[9, 1, 8, 2, 7, 3, 6, 4, 5], 5]),
    for (var i = 0; i < 15; i++) _case(g, g.integer(2, 10), 20),
    for (var i = 0; i < 15; i++) _case(g, g.integer(2, 80), 1000),
    for (var i = 0; i < 5; i++) _case(g, g.integer(2, 80), 1000000),
    _case(g, 100000, 1000000, large: true, k: 50000),
    _case(g, 100000, 1000000, large: true, k: 1),
    _case(g, 100000, 1000000, large: true, k: 99999),
    Case([[for (var i = 100000; i >= 1; i--) i * 10], 70000], large: true),
  ],
);
