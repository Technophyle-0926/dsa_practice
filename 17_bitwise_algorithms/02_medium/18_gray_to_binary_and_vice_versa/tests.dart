import 'package:dsa_practice/testing.dart';

// Constraints (GfG "Gray to Binary equivalent"): 0 <= n <= 10^8.
final suite = Suite(
  seed: 170218,
  cases: (g) => [
    Case([4]),
    Case([7]),
    Case([0]),
    Case([1]),
    Case([2]),
    Case([3]),
    Case([8]),
    Case([15]),
    Case([1 << 20]),
    Case([(1 << 20) - 1]),
    Case([100000000]),
    Case([67108863]),
    for (var i = 0; i < 15; i++) Case([g.integer(0, 1000)]),
    for (var i = 0; i < 15; i++) Case([g.integer(0, 100000000)]),
    Case([100000000], large: true),
    Case([99999999], large: true),
    Case([g.integer(50000000, 100000000)], large: true),
  ],
);
