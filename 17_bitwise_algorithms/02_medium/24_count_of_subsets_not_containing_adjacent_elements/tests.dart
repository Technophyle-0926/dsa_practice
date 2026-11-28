import 'package:dsa_practice/testing.dart';

// Constraints (article gives none; used): 1 <= n <= 90 (so the count fits in 64 bits), 1 <= arr[i] <= 10^9.
// The empty subset counts.
final suite = Suite(
  seed: 170224,
  cases: (g) => [
    Case([<int>[2, 7]]),
    Case([<int>[3, 5, 7]]),
    Case([<int>[1]]),
    Case([<int>[4, 4, 4, 4]]),
    Case([<int>[1000000000, 1, 1000000000, 1, 5]]),
    Case([List<int>.filled(20, 9)]),
    for (var i = 0; i < 25; i++) Case([g.ints(g.integer(1, 20), 1, 1000000000)]),
    Case([g.ints(90, 1, 1000000000)], large: true),
    Case([g.ints(89, 1, 1000000000)], large: true),
    Case([List<int>.filled(90, 1)], large: true),
  ],
);
