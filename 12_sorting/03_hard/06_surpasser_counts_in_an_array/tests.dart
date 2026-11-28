import 'package:dsa_practice/testing.dart';

// GfG constraints (as remembered): 1 <= n <= 10^5, distinct values, |arr[i]| <= 10^9.

final suite = Suite(
  seed: 120306,
  cases: (g) => [
    Case([<int>[2, 7, 5, 3, 8, 1]]),
    Case([<int>[4, 5, 1]]),
    Case([<int>[1]]),
    Case([<int>[-5]]),
    Case([<int>[1, 2]]),
    Case([<int>[2, 1]]),
    Case([<int>[1, 2, 3, 4, 5]]),
    Case([<int>[5, 4, 3, 2, 1]]),
    Case([<int>[-1000000000, 1000000000, 0]]),
    Case([<int>[3, -1, 4, -5, 9, -2, 6]]),
    for (var i = 0; i < 15; i++) Case([g.distinctInts(g.integer(1, 10), -15, 15)]),
    for (var i = 0; i < 10; i++) Case([g.distinctInts(g.integer(10, 200), -1000000000, 1000000000)]),
    for (var i = 0; i < 5; i++) Case([g.permutation(g.integer(50, 300), oneBased: true)]),
    Case([g.distinctInts(100000, -1000000000, 1000000000)], large: true),
    Case([g.permutation(100000, oneBased: true)], large: true),
    Case([<int>[for (var i = 0; i < 100000; i++) i * 3 - 150000]], large: true),
    Case([<int>[for (var i = 100000; i > 0; i--) i * 7]], large: true),
  ],
);
