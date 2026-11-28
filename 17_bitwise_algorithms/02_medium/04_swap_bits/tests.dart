import 'package:dsa_practice/testing.dart';

// Constraints used (GfG practice, 32-bit): 0 <= x <= 2^31 - 1, n >= 1, 0 <= p1, p2,
// p1 + n <= 31, p2 + n <= 31, blocks non-overlapping (p1 may be larger than p2).
final suite = Suite(
  seed: 170204,
  cases: (g) {
    const maxX = 2147483647;
    List<Object?> rnd(int x) {
      final n = g.integer(1, 15);
      while (true) {
        final p1 = g.integer(0, 31 - n), p2 = g.integer(0, 31 - n);
        if (p1 + n <= p2 || p2 + n <= p1) return [x, p1, p2, n];
      }
    }

    return [
      Case([47, 1, 5, 3]),
      Case([28, 0, 3, 2]),
      Case([0, 0, 5, 5]),
      Case([1, 0, 1, 1]),
      Case([2, 1, 0, 1]),
      Case([5, 0, 2, 1]),
      Case([maxX, 0, 15, 15]),
      Case([maxX, 15, 0, 15]),
      Case([maxX ^ 0xFF, 16, 0, 15]),
      Case([1 << 30, 0, 30, 1]),
      Case([0x0000FFFF, 0, 16, 15]),
      Case([0x0000FFFF, 15, 0, 15]),
      Case([0x7FFF0000, 15, 0, 15]),
      for (var i = 0; i < 25; i++) Case(rnd(g.integer(0, 5000))),
      for (var i = 0; i < 10; i++) Case(rnd(g.integer(0, maxX))),
      Case([maxX ^ 0x5555, 0, 16, 15], large: true),
      Case(rnd(g.integer(0, maxX)), large: true),
      Case(rnd(g.integer(0, maxX)), large: true),
    ];
  },
);
