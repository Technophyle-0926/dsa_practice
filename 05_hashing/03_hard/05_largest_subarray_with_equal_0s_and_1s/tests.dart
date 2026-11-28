import 'package:dsa_practice/testing.dart';

// GfG constraints: 1 <= arr.length <= 10^5, arr[i] is 0 or 1.
final suite = Suite(
  seed: 50305,
  cases: (g) => [
    Case([<int>[1, 0, 1, 1, 1, 0, 0]]),
    Case([<int>[0, 0, 1, 1, 0]]),
    Case([<int>[0]]),
    Case([<int>[1]]),
    Case([<int>[0, 1]]),
    Case([<int>[1, 1, 1, 1]]),
    Case([<int>[0, 0, 0]]),
    Case([<int>[1, 0, 1, 0, 1, 0]]),
    Case([<int>[1, 1, 0, 0, 0, 0, 1, 1]]),
    for (var i = 0; i < 30; i++) Case([g.ints(g.integer(1, 40), 0, 1)]),
    for (var i = 0; i < 5; i++) Case([[for (var j = 0, n = g.integer(5, 40); j < n; j++) g.coin(0.8) ? 1 : 0]]),
    Case([g.ints(100000, 0, 1)], large: true),
    Case([[for (var j = 0; j < 100000; j++) j < 50000 ? 0 : 1]], large: true),
    Case([[for (var j = 0; j < 100000; j++) g.coin(0.9) ? 1 : 0]], large: true),
  ],
);
