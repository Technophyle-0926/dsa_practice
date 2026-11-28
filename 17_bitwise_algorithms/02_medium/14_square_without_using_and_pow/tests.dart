import 'package:dsa_practice/testing.dart';

// Constraints chosen (no GfG practice page): -1e9 <= n <= 1e9 (n^2 fits in 64 bits).
final suite = Suite(
  seed: 170214,
  cases: (g) => [
    Case([5]),
    Case([7]),
    Case([12]),
    Case([0]),
    Case([1]),
    Case([-1]),
    Case([2]),
    Case([-5]),
    Case([-12]),
    Case([1024]),
    Case([1000000000]),
    Case([-1000000000]),
    Case([999999999]),
    for (var i = 0; i < 15; i++) Case([g.integer(-1000, 1000)]),
    for (var i = 0; i < 10; i++) Case([g.integer(-1000000000, 1000000000)]),
    Case([1000000000], large: true),
    Case([-999999999], large: true),
    Case([g.integer(500000000, 1000000000)], large: true),
  ],
);
