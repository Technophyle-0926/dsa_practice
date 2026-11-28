import 'package:dsa_practice/testing.dart';

// Constraints chosen (GfG): 1 <= arr.length <= 10^6 (large cases use 5*10^5 to keep map-heavy runs well under 1 s), -10^3 <= arr[i] <= 10^3.
final suite = Suite(
  seed: 50208,
  cases: (g) => [
    Case([<int>[15, -2, 2, -8, 1, 7, 10]]),
    Case([<int>[1, 2, 3]]),
    Case([<int>[1, 0, 3]]),
    Case([<int>[0]]),
    Case([<int>[5]]),
    Case([<int>[-5]]),
    Case([<int>[0, 0, 0, 0]]),
    Case([<int>[1, -1]]),
    Case([<int>[1, -1, 1, -1, 1]]),
    Case([<int>[3, 4, -7, 3, 1, 3, 1, -4, -2, -2]]),
    Case([<int>[1000, -1000, 1000, -1000]]),
    Case([<int>[-1000, -1000, 1000, 1000]]),
    for (var i = 0; i < 20; i++) Case([g.ints(g.integer(1, 15), -5, 5)]),
    for (var i = 0; i < 15; i++) Case([g.ints(g.integer(1, 60), -1000, 1000)]),
    Case([g.ints(500000, -1000, 1000)], large: true),
    Case([List<int>.filled(500000, 1000)], large: true),
    Case([List<int>.generate(500000, (i) => i.isEven ? 7 : -7)], large: true),
    Case([g.ints(500000, -3, 1)], large: true),
  ],
);
