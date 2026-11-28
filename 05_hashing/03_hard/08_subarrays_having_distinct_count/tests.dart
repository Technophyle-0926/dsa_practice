import 'package:dsa_practice/testing.dart';

// GfG constraints: 1 <= arr.length <= 10^5, 1 <= arr[i] <= 10^5.
final suite = Suite(
  seed: 50308,
  cases: (g) => [
    Case([<int>[2, 1, 3, 2, 3]]),
    Case([<int>[2, 4, 4, 2, 4]]),
    Case([<int>[7]]),
    Case([<int>[5, 5, 5, 5]]),
    Case([<int>[1, 2, 3, 4, 5]]),
    Case([<int>[1, 2, 1, 2, 1, 2]]),
    Case([<int>[100000, 1, 100000]]),
    for (var i = 0; i < 30; i++) Case([g.ints(g.integer(1, 40), 1, g.pick([2, 3, 5, 10, 100000]))]),
    Case([g.ints(100000, 1, 100000)], large: true),
    Case([g.ints(100000, 1, 10)], large: true),
    Case([List<int>.filled(100000, 42)], large: true),
    Case([g.permutation(100000, oneBased: true)], large: true),
  ],
);
