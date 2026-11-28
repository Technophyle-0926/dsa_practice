import 'package:dsa_practice/testing.dart';

// Constraints chosen (article gives none; its code uses a 32-bit int): 1 <= n <= 98302, so the answer
// is at most 2^31 - 1 (98302 = number of binary palindromes below 2^31).
final suite = Suite(
  seed: 170313,
  cases: (g) {
    const maxN = 98302;
    return [
      Case([1]),
      Case([9]),
      Case([8]),
      Case([2]),
      Case([3]),
      Case([4]),
      Case([5]),
      Case([6]),
      Case([10]),
      Case([11]),
      Case([1000]),
      Case([766]),
      Case([767]),
      for (var i = 0; i < 30; i++) Case([g.integer(1, 1000)]),
      Case([maxN], large: true),
      Case([maxN - 1], large: true),
      Case([g.integer(65534, maxN)], large: true),
    ];
  },
);
