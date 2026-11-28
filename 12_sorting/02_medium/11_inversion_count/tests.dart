import 'package:dsa_practice/testing.dart';

// GfG constraints: 1 <= n <= 10^5, 1 <= arr[i] <= 10^4. The answer can exceed 32 bits (up to ~5*10^9).

final suite = Suite(
  seed: 120211,
  cases: (g) => [
    Case([<int>[4, 3, 2, 1]]),
    Case([<int>[1, 2, 3, 4, 5]]),
    Case([<int>[10, 10, 10]]),
    Case([<int>[2, 4, 1, 3, 5]]),
    Case([<int>[7]]),
    Case([<int>[2, 1]]),
    Case([<int>[1, 2]]),
    Case([<int>[3, 1, 2, 3, 1]]),
    Case([<int>[10000, 1, 10000, 1]]),
    Case([<int>[5, 5, 4, 4, 3, 3]]),
    for (var i = 0; i < 15; i++) Case([g.ints(g.integer(1, 12), 1, 5)]),
    for (var i = 0; i < 15; i++) Case([g.ints(g.integer(1, 300), 1, 10000)]),
    Case([g.ints(100000, 1, 10000)], large: true),
    Case([[for (var i = 0; i < 100000; i++) 10000 - i ~/ 10]], large: true), // non-increasing: ~5*10^9 inversions
    Case([[for (var i = 0; i < 100000; i++) i.isEven ? 10000 - i % 10000 : 1 + i % 10000]], large: true),
  ],
);
