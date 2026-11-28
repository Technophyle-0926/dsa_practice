import 'package:dsa_practice/testing.dart';

// Constraints (GfG practice): 1 <= x <= 1e6.
final suite = Suite(
  seed: 170212,
  cases: (g) => [
    Case([72]),
    Case([12]),
    Case([1]),
    Case([2]),
    Case([3]),
    Case([5]),
    Case([6]),
    Case([21]),
    Case([22]),
    Case([699050]),
    Case([699051]),
    Case([1000000]),
    Case([524288]),
    Case([786432]),
    for (var i = 0; i < 15; i++) Case([g.integer(1, 1000)]),
    for (var i = 0; i < 15; i++) Case([g.integer(1, 1000000)]),
    Case([699050], large: true),
    Case([1000000], large: true),
  ],
);
