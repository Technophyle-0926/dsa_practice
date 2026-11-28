import 'package:dsa_practice/testing.dart';

// Constraints chosen (no GfG practice page; article uses unsigned int): 0 <= n <= 2^32 - 1.
final suite = Suite(
  seed: 170209,
  cases: (g) => [
    Case([13]),
    Case([7]),
    Case([0]),
    Case([1]),
    Case([2]),
    Case([3]),
    Case([255]),
    Case([256]),
    Case([4294967295]),
    Case([4294967294]),
    Case([2147483648]),
    Case([2147483647]),
    Case([1431655765]),
    for (var i = 0; i < 15; i++) Case([g.integer(0, 1000)]),
    for (var i = 0; i < 15; i++) Case([g.integer(0, 4294967295)]),
    Case([4294967295], large: true),
    Case([g.integer(2147483648, 4294967295)], large: true),
  ],
);
