import 'package:dsa_practice/testing.dart';

// Constraints used (article gives none; standard): 0 <= a, b <= 10^9 (product fits in 64 bits).
final suite = Suite(
  seed: 170115,
  cases: (g) => [
    Case([2, 5]),
    Case([6, 9]),
    Case([8, 8]),
    Case([0, 0]),
    Case([0, 7]),
    Case([7, 0]),
    Case([1, 1]),
    Case([1, 123456]),
    Case([123456, 1]),
    Case([1024, 1024]),
    for (var i = 0; i < 30; i++) Case([g.integer(0, 1000), g.integer(0, 1000)]),
    for (var i = 0; i < 5; i++) Case([g.integer(0, 1000000), g.integer(0, 1000)]),
    Case([1000000000, 1000000000], large: true),
    Case([g.integer(0, 1000000000), g.integer(0, 1000000000)], large: true),
    Case([1, 999999999], large: true),
  ],
);
