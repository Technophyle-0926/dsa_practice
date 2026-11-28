import 'package:dsa_practice/testing.dart';

// GfG constraints: 1 <= n <= 100.
final suite = Suite(
  seed: 50311,
  cases: (g) => [
    Case([6]),
    Case([17]),
    Case([1]),
    Case([2]),
    Case([3]),
    Case([25]),
    for (var i = 0; i < 20; i++) Case([g.integer(1, 100)]),
    Case([100], large: true),
    Case([99], large: true),
  ],
);
