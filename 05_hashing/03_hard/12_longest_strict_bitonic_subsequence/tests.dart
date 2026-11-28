import 'package:dsa_practice/testing.dart';

// No GfG practice page; constraints used: 1 <= n <= 10^5, -10^9 <= arr[i] <= 10^9.
final suite = Suite(
  seed: 50312,
  cases: (g) => [
    Case([<int>[4, 5, 6, 5, 4, 3]]),
    Case([<int>[10, 9, 8, 7]]),
    Case([<int>[5]]),
    Case([<int>[1, 2, 3, 4]]),
    Case([<int>[3, 3, 3]]),
    Case([<int>[1, 3, 5, 7]]),
    Case([<int>[1, 2, 2, 1]]),
    Case([<int>[2, 1, 2, 3, 2, 1]]),
    Case([<int>[-2, -1, 0, -1, -2]]),
    Case([<int>[-1000000000, 1000000000, 999999999, -999999999]]),
    Case([<int>[5, 1, 6, 2, 7, 3, 4, 3, 2, 1]]),
    for (var i = 0; i < 30; i++) Case([g.ints(g.integer(1, 40), -3, g.pick([3, 6, 12, 1000]))]),
    Case([g.ints(100000, 1, 100)], large: true),
    Case([g.ints(100000, -1000000000, 1000000000)], large: true),
    Case([[for (var i = 0; i < 100000; i++) i < 50000 ? i : 100000 - i]], large: true),
    Case([g.ints(100000, -1000, 1000)], large: true),
  ],
);
