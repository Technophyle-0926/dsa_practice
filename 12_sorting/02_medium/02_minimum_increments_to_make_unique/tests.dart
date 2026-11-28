import 'package:dsa_practice/testing.dart';

// Constraints: 1 <= n <= 1e6, 0 <= arr[i] <= 1e6 (large cases use n = 5e5).
final suite = Suite(
  seed: 120202,
  cases: (g) => [
    Case([<int>[3, 2, 1, 2, 1, 7]]),
    Case([<int>[1, 2, 2]]),
    Case([<int>[5, 4, 3, 2, 1]]),
    Case([<int>[0]]),
    Case([<int>[0, 0]]),
    Case([<int>[4, 4, 4, 4, 4]]),
    Case([<int>[1000000, 1000000]]),
    Case([<int>[0, 0, 1, 1, 2, 2]]),
    Case([<int>[10, 0, 10, 0]]),
    for (var i = 0; i < 20; i++) Case([g.ints(g.integer(1, 10), 0, 6)]),
    for (var i = 0; i < 10; i++) Case([g.ints(g.integer(1, 40), 0, 30)]),
    Case([g.ints(500000, 0, 1000000)], large: true),
    Case([List<int>.filled(500000, 1000000)], large: true),
    Case([g.ints(500000, 0, 1000)], large: true),
  ],
);
