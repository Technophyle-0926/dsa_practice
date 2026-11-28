import 'package:dsa_practice/testing.dart';

// GfG constraints: 1 <= k <= n <= 10^5, 1 <= arr[i] <= 10^6 (duplicates allowed).

Case _rand(Gen g, int n, int hi, {int? k, bool large = false}) =>
    Case([g.ints(n, 1, hi), k ?? g.integer(1, n)], large: large);

final suite = Suite(
  seed: 120212,
  cases: (g) => [
    Case([<int>[12, 5, 787, 1, 23], 2]),
    Case([<int>[1, 23, 12, 9, 30, 2, 50], 3]),
    Case([<int>[12, 23], 1]),
    Case([<int>[7], 1]),
    Case([<int>[3, 1, 2], 3]),
    Case([<int>[5, 5, 5, 5], 2]),
    Case([<int>[4, 9, 9, 2, 9], 3]),
    Case([<int>[1, 2, 3, 4, 5, 6], 6]),
    Case([<int>[1000000, 1, 1000000], 2]),
    for (var i = 0; i < 15; i++) _rand(g, g.integer(1, 10), 10),
    for (var i = 0; i < 15; i++) _rand(g, g.integer(1, 100), 1000000),
    _rand(g, 100000, 1000000, k: 100, large: true),
    _rand(g, 100000, 1000000, k: 50000, large: true),
    _rand(g, 100000, 1000000, k: 100000, large: true),
  ],
);
