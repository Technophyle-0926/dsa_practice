import 'package:dsa_practice/testing.dart';

// Constraints (no GfG practice page; standard): 1 <= n <= 10^5, 1 <= k <= n, 0 <= arr[i] <= 10^9.

final suite = Suite(
  seed: 50215,
  cases: (g) => [
    Case([<int>[1, 1, 2, 2, 3, 3, 4, 5], 3]),
    Case([<int>[1, 2, 2, 3], 2]),
    Case([<int>[1, 1, 2, 1, 2], 3]),
    Case([<int>[7], 1]),
    Case([<int>[7], 2]),
    Case([<int>[4, 4, 4, 4], 1]),
    Case([<int>[4, 4, 4, 4], 2]),
    Case([<int>[1, 2, 3, 4, 5], 5]),
    Case([<int>[1, 2, 3, 4, 5], 1]),
    Case([<int>[1, 2, 1, 3, 1, 2], 3]),
    Case([<int>[5, 5, 1, 2, 2, 2, 3, 1, 4], 3]),
    Case([<int>[1000000000, 0, 1000000000, 0], 2]),
    for (var i = 0; i < 15; i++)
      (() {
        final n = g.integer(1, 12);
        return Case([g.ints(n, 0, 4), g.integer(1, 6)]);
      })(),
    for (var i = 0; i < 15; i++)
      (() {
        final n = g.integer(5, 80);
        final m = g.integer(1, 20);
        return Case([g.ints(n, 0, m), g.integer(1, m + 2)]);
      })(),
    Case([g.ints(100000, 0, 1000000000), 50000], large: true),
    Case([g.ints(100000, 0, 1000), 1000], large: true),
    Case([g.ints(100000, 0, 50), 40], large: true),
    Case([[for (var i = 0; i < 100000; i++) i ~/ 3], 30000], large: true),
  ],
);
