import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= n <= 1e6, 1 <= k <= 1e6, 0 <= arr[i] <= 1e6 (large cases use n = 2e5 to keep hash-map timing fair).
final suite = Suite(
  seed: 50112,
  cases: (g) => [
    Case([<int>[1, 4, 1, 4, 5], 3]),
    Case([<int>[8, 16, 12, 16, 4, 0], 4]),
    Case([<int>[7], 1]),
    Case([<int>[3, 3, 3], 1]),
    Case([<int>[0, 1000000], 1000000]),
    Case([<int>[1000000, 0, 0, 1000000], 1000000]),
    Case([<int>[1, 2, 3, 4, 5], 10]),
    Case([<int>[5, 4, 3, 2, 1], 1]),
    Case([<int>[2, 2, 4, 4, 6, 6], 2]),
    for (var i = 0; i < 15; i++) Case([g.ints(g.integer(1, 30), 0, 10), g.integer(1, 6)]),
    for (var i = 0; i < 15; i++) Case([g.ints(g.integer(1, 40), 0, 1000000), g.integer(1, 1000000)]),
    for (var i = 0; i < 5; i++) Case([g.ints(g.integer(1, 40), 0, 200), g.integer(1, 50)]),
    Case([g.ints(200000, 0, 1000000), 12345], large: true),
    Case([g.ints(200000, 0, 100), 1], large: true),
    Case([g.ints(200000, 0, 1000000), 1], large: true),
  ],
);
