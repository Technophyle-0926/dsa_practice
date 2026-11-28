import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= n <= 10^4, 0 <= arr[i] <= n^2 - 1 (duplicates allowed).

Case _rand(Gen g, int n, {bool large = false}) => Case([g.ints(n, 0, n * n - 1)], large: large);

final suite = Suite(
  seed: 120219,
  cases: (g) => [
    Case([<int>[40, 12, 45, 32, 33, 1, 22]]),
    Case([<int>[24, 12, 0, 15, 8]]),
    Case([<int>[0]]),
    Case([<int>[3, 0]]),
    Case([<int>[0, 3]]),
    Case([<int>[8, 8, 8]]),
    Case([<int>[8, 7, 6, 5, 4, 3, 2, 1, 0]]),
    Case([<int>[0, 15, 1, 14]]),
    for (var i = 0; i < 25; i++) _rand(g, g.integer(1, 30)),
    _rand(g, 10000, large: true),
    Case([[for (var i = 9999; i >= 0; i--) i * 10000 + (9999 - i)]], large: true),
    Case([g.ints(10000, 0, 99)], large: true),
  ],
);
