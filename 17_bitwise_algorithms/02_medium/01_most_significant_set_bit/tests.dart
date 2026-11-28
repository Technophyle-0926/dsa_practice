import 'package:dsa_practice/testing.dart';

// Constraints used (article gives none; 32-bit int as in the article): 0 <= n <= 2^31 - 1.
// Answer = value of the most significant set bit (n itself if n is a power of 2); 0 for n = 0.
final suite = Suite(
  seed: 170201,
  cases: (g) {
    const maxN = 2147483647;
    return [
      Case([10]),
      Case([18]),
      Case([0]),
      Case([1]),
      Case([2]),
      Case([3]),
      Case([16]),
      Case([17]),
      Case([1 << 30]),
      Case([(1 << 30) - 1]),
      Case([maxN]),
      for (var k = 0; k < 31; k += 4) Case([1 << k]),
      for (var i = 0; i < 25; i++) Case([g.integer(1, 5000)]),
      for (var i = 0; i < 8; i++) Case([g.integer(1, maxN)]),
      Case([maxN], large: true),
      Case([1 << 30], large: true),
      Case([g.integer(1, maxN)], large: true),
    ];
  },
);
