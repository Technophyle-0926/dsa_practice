import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= n <= 10^6, arr is a permutation of 1..n.

final suite = Suite(
  seed: 120220,
  cases: (g) => [
    Case([<int>[2, 1, 5, 4, 3]]),
    Case([<int>[1, 2, 3, 4, 5, 6]]),
    Case([<int>[1]]),
    Case([<int>[2, 1]]),
    Case([<int>[5, 4, 3, 2, 1]]),
    Case([<int>[2, 3, 4, 5, 1]]),
    Case([<int>[5, 1, 2, 3, 4]]),
    for (var i = 0; i < 20; i++) Case([g.permutation(g.integer(1, 30), oneBased: true)]),
    Case([g.permutation(1000000, oneBased: true)], large: true),
    Case([[for (var i = 1000000; i >= 1; i--) i]], large: true),
    Case([[for (var i = 2; i <= 1000000; i++) i, 1]], large: true),
  ],
);
