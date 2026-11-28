import 'package:dsa_practice/testing.dart';

// No GfG practice page or stated limits; used 1 <= x <= 10^9.
final suite = Suite(
  seed: 170318,
  cases: (g) => [
    Case([5]),
    Case([20]),
    Case([1]),
    Case([2]),
    Case([3]),
    Case([4]),
    Case([6]),
    Case([7]),
    Case([8]),
    for (var x = 9; x <= 40; x++) Case([x]),
    for (var i = 0; i < 15; i++) Case([g.integer(41, 100000)]),
    for (var i = 0; i < 5; i++) Case([g.integer(100000, 3000000)]),
    Case([1000000000], large: true),
    Case([g.integer(900000000, 1000000000)], large: true),
    Case([536870912], large: true),
  ],
);
