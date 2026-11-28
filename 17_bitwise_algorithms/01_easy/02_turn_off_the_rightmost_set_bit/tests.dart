import 'package:dsa_practice/testing.dart';

// Constraints chosen (no GfG practice page): 0 <= n <= 2^63 - 1 (Dart int max).
final suite = Suite(
  seed: 170102,
  cases: (g) => [
    Case([12]),
    Case([7]),
    Case([0]),
    Case([1]),
    Case([2]),
    Case([3]),
    Case([8]),
    Case([1 << 31]),
    Case([(1 << 31) - 1]),
    Case([(1 << 32) + (1 << 31)]),
    Case([1 << 62]),
    for (var i = 0; i < 15; i++) Case([g.integer(0, 1000)]),
    for (var i = 0; i < 10; i++) Case([g.integer(0, (1 << 31) - 1) << g.integer(0, 32)]),
    for (var i = 0; i < 5; i++) Case([g.integer(0, 1 << 30) << 30 | g.integer(0, (1 << 30) - 1)]),
    Case([9223372036854775807], large: true),
    Case([1 << 62], large: true),
    Case([(1 << 62) + (1 << 40)], large: true),
  ],
);
