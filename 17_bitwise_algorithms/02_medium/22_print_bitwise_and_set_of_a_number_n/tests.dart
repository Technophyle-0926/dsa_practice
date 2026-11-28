import 'package:dsa_practice/testing.dart';

// Constraints (GfG "Print all bitwise subsets of a number N"): 1 <= n <= 10^4. Output in descending order.
final suite = Suite(
  seed: 170222,
  cases: (g) => [
    Case([5]),
    Case([1]),
    Case([2]),
    Case([3]),
    Case([8]),
    Case([25]),
    Case([8191]),
    Case([8192]),
    Case([10000]),
    for (var i = 0; i < 15; i++) Case([g.integer(1, 100)]),
    for (var i = 0; i < 15; i++) Case([g.integer(1, 10000)]),
    Case([8191], large: true),
    Case([10000], large: true),
    Case([9999], large: true),
  ],
);
