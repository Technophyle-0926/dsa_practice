import 'package:dsa_practice/testing.dart';

// Constraints (GfG "Count total set bits"): 1 <= n <= 10^8. Many large cases so an O(n log n) loop fails.
final suite = Suite(
  seed: 170219,
  cases: (g) => [
    Case([3]),
    Case([11]),
    Case([1]),
    Case([2]),
    Case([4]),
    Case([7]),
    Case([8]),
    Case([1023]),
    Case([1024]),
    Case([65535]),
    Case([100000]),
    for (var i = 0; i < 15; i++) Case([g.integer(1, 100)]),
    for (var i = 0; i < 15; i++) Case([g.integer(1, 100000)]),
    Case([100000000], large: true),
    Case([99999999], large: true),
    Case([67108864], large: true),
    Case([67108863], large: true),
    for (var i = 0; i < 22; i++) Case([g.integer(90000000, 100000000)], large: true),
  ],
);
