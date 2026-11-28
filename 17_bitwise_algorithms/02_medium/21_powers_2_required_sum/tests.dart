import 'package:dsa_practice/testing.dart';

// Constraints (article gives none; used): 1 <= n <= 2^31 - 1.
final suite = Suite(
  seed: 170221,
  cases: (g) => [
    Case([71307]),
    Case([1213]),
    Case([1]),
    Case([2]),
    Case([3]),
    Case([1 << 30]),
    Case([2147483647]),
    Case([1073741825]),
    for (var i = 0; i < 15; i++) Case([g.integer(1, 1000)]),
    for (var i = 0; i < 15; i++) Case([g.integer(1, 2147483647)]),
    Case([2147483647], large: true),
    Case([1431655765], large: true),
    Case([g.integer(1 << 30, 2147483647)], large: true),
  ],
);
