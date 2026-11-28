import 'package:dsa_practice/testing.dart';

// Constraints (GfG practice): 0 <= n <= 10^18 (n = 0 is not a power of two).
final suite = Suite(
  seed: 170107,
  cases: (g) => [
    Case([16]),
    Case([42]),
    Case([1]),
    Case([0]),
    Case([2]),
    Case([3]),
    Case([6]),
    Case([1023]),
    Case([1024]),
    Case([1025]),
    Case([1 << 31]),
    Case([(1 << 31) - 1]),
    Case([(1 << 31) + 1]),
    Case([1 << 32]),
    Case([1 << 59]),
    Case([(1 << 59) - 1]),
    Case([(1 << 59) + 1]),
    Case([(1 << 59) + (1 << 58)]),
    Case([1000000000000000000]),
    for (var i = 0; i < 10; i++) Case([g.integer(0, 1000)]),
    for (var i = 0; i < 10; i++) Case([1 << g.integer(0, 59)]),
    for (var i = 0; i < 10; i++) Case([g.integer(0, 1000000000000000000)]),
    Case([1 << 59], large: true),
    Case([(1 << 59) - 1], large: true),
    Case([999999999999999999], large: true),
  ],
);
