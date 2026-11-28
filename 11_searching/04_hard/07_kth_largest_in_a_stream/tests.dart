import 'package:dsa_practice/testing.dart';

// Constraints (GfG practice): 1 <= k <= n <= 10^5, 0 <= arr[i] <= 10^6.
final suite = Suite(
  seed: 110407,
  cases: (g) => [
    Case([<int>[1, 2, 3, 4, 5, 6], 4]),
    Case([<int>[10, 20, 5, 15], 2]),
    Case([<int>[3, 4], 1]),
    Case([<int>[5], 1]),
    Case([<int>[0], 1]),
    Case([<int>[4, 4, 4, 4], 2]),
    Case([<int>[4, 4, 4, 4], 4]),
    Case([<int>[6, 5, 4, 3, 2, 1], 3]),
    Case([<int>[1, 2, 3, 4, 5, 6], 6]),
    Case([<int>[1, 2, 3, 4, 5, 6], 1]),
    Case([<int>[1000000, 0, 1000000, 0, 500000], 2]),
    Case([<int>[2, 9, 2, 9, 2, 9, 7], 3]),
    for (var i = 0; i < 20; i++) _case(g, g.integer(1, 20), 10),
    for (var i = 0; i < 10; i++) _case(g, g.integer(1, 40), 1000000),
    Case([g.ints(100000, 0, 1000000), 1], large: true),
    Case([g.ints(100000, 0, 1000000), 50000], large: true),
    Case([g.ints(100000, 0, 1000000), 100000], large: true),
    Case([[for (var i = 0; i < 100000; i++) i * 10], 1000], large: true),
  ],
);

Case _case(Gen g, int n, int m) => Case([g.ints(n, 0, m), g.integer(1, n)]);
