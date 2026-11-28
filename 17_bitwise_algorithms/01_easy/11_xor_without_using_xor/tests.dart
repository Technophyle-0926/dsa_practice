import 'package:dsa_practice/testing.dart';

// Constraints chosen (no GfG practice page): 0 <= x, y <= 2^31 - 1 (non-negative 32-bit ints).
final suite = Suite(
  seed: 170111,
  cases: (g) => [
    Case([1, 2]),
    Case([3, 5]),
    Case([0, 0]),
    Case([0, 7]),
    Case([7, 0]),
    Case([9, 9]),
    Case([1, 1]),
    Case([2147483647, 0]),
    Case([2147483647, 2147483647]),
    Case([2147483647, 1 << 30]),
    Case([1 << 30, (1 << 30) - 1]),
    for (var i = 0; i < 15; i++) Case([g.integer(0, 64), g.integer(0, 64)]),
    for (var i = 0; i < 15; i++) Case([g.integer(0, 2147483647), g.integer(0, 2147483647)]),
    Case([2147483647, 1431655765], large: true),
    Case([1 << 30, 1], large: true),
    Case([g.integer(0, 2147483647), g.integer(0, 2147483647)], large: true),
  ],
);
