import 'package:dsa_practice/testing.dart';

// Constraints (GfG practice): 1 <= n <= 1e18.
final suite = Suite(
  seed: 170208,
  cases: (g) => [
    Case([5]),
    Case([16]),
    Case([1]),
    Case([2]),
    Case([3]),
    Case([4]),
    Case([7]),
    Case([17]),
    Case([1023]),
    Case([1024]),
    Case([1025]),
    Case([1 << 59]),
    Case([(1 << 59) + 1]),
    Case([(1 << 59) - 1]),
    Case([1000000000000000000]),
    for (var i = 0; i < 15; i++) Case([g.integer(1, 1000)]),
    for (var i = 0; i < 15; i++) Case([g.integer(1, 1000000000000000000)]),
    Case([1000000000000000000], large: true),
    Case([(1 << 59) + 1], large: true),
  ],
);
