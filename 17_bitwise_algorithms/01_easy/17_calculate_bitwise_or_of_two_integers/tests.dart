import 'package:dsa_practice/testing.dart';

// Constraints used (article gives none; standard): x = A ^ B, y = A & B for some 1 <= A, B <= 10^9
// (so the input is always consistent: x & y == 0).
final suite = Suite(
  seed: 170117,
  cases: (g) {
    List<Object?> from(int a, int b) => [a ^ b, a & b];
    return [
      Case([5, 2]),
      Case([14, 1]),
      Case(from(1, 1)),
      Case(from(7, 7)),
      Case(from(1, 2)),
      Case(from(1000000000, 1000000000)),
      Case(from(1000000000, 1)),
      Case(from(536870911, 536870912)),
      for (var i = 0; i < 25; i++) Case(from(g.integer(1, 1000), g.integer(1, 1000))),
      for (var i = 0; i < 8; i++) Case(from(g.integer(1, 1000000000), g.integer(1, 1000000000))),
      Case(from(999999999, 1000000000), large: true),
      Case(from(g.integer(1, 1000000000), g.integer(1, 1000000000)), large: true),
    ];
  },
);
