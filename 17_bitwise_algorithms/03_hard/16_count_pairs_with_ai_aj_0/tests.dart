import 'package:dsa_practice/testing.dart';

// GfG constraints: 1 <= n <= 10^4, 1 <= A[i] <= 10^4.
final suite = Suite(
  seed: 170316,
  cases: (g) => [
    Case([<int>[3, 4, 2]]),
    Case([<int>[5, 4, 1, 6]]),
    Case([<int>[1]]),
    Case([<int>[10000]]),
    Case([<int>[7, 7, 7]]),
    Case([<int>[1, 2]]),
    Case([<int>[1, 1, 2, 2]]),
    Case([<int>[3, 3, 5, 6]]),
    Case([<int>[8191, 8192, 10000, 1, 6383]]),
    Case([<int>[1, 2, 4, 8, 16, 32, 64, 128, 256, 512, 1024, 2048, 4096, 8192]]),
    for (var i = 0; i < 15; i++) Case([g.ints(g.integer(1, 10), 1, 16)]),
    for (var i = 0; i < 15; i++) Case([g.ints(g.integer(1, 200), 1, 10000)]),
    Case([g.ints(10000, 1, 10000)], large: true),
    Case([[for (var i = 0; i < 10000; i++) 1 << g.integer(0, 13)]], large: true),
    Case([g.distinctInts(10000, 1, 10000)], large: true),
  ],
);
