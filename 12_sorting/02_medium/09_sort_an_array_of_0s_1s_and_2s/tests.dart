import 'package:dsa_practice/testing.dart';

// GfG constraints: 1 <= n <= 10^6, arr[i] in {0, 1, 2}.

final suite = Suite(
  seed: 120209,
  cases: (g) => [
    Case([<int>[0, 1, 2, 0, 1, 2]]),
    Case([<int>[0, 1, 1, 0, 1, 2, 1, 2, 0, 0, 0, 1]]),
    Case([<int>[0]]),
    Case([<int>[1]]),
    Case([<int>[2]]),
    Case([<int>[2, 0]]),
    Case([<int>[2, 2, 2]]),
    Case([<int>[1, 1, 1, 1]]),
    Case([<int>[2, 1, 0]]),
    Case([<int>[0, 0, 1, 1, 2, 2]]),
    Case([<int>[2, 2, 0, 0]]),
    Case([<int>[1, 2, 1, 2]]),
    for (var i = 0; i < 20; i++) Case([g.ints(g.integer(1, 15), 0, 2)]),
    for (var i = 0; i < 10; i++) Case([g.ints(g.integer(16, 200), 0, 2)]),
    Case([g.ints(1000000, 0, 2)], large: true),
    Case([[for (var i = 0; i < 1000000; i++) 2 - i * 3 ~/ 1000000]], large: true),
    Case([List<int>.filled(1000000, 2)..[0] = 0], large: true),
  ],
);
