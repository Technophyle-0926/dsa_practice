import 'package:dsa_practice/testing.dart';

// Constraints (GfG "Consecutive 1's not allowed"): 1 <= n <= 44, so the count fits in 32 bits (no modulo).
final suite = Suite(
  seed: 40316,
  cases: (g) => [
    Case([3]),
    Case([2]),
    for (var n = 1; n <= 44; n++) Case([n]),
    for (var i = 0; i < 10; i++) Case([g.integer(1, 44)]),
    Case([44], large: true),
    Case([43], large: true),
    Case([42], large: true),
  ],
);
