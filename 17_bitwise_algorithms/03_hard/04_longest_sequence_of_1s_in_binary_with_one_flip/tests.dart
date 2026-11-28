import 'package:dsa_practice/testing.dart';

// Constraints chosen (article gives none; it uses a 32-bit int): 0 <= n <= 2^31 - 1.
// Exactly one 0 bit (a leading zero counts) is flipped to 1.
final suite = Suite(
  seed: 170304,
  cases: (g) {
    const maxN = 2147483647;
    return [
      Case([1775]),
      Case([12]),
      Case([15]),
      Case([71]),
      Case([0]),
      Case([1]),
      Case([2]),
      Case([3]),
      Case([5]),
      Case([maxN]),
      Case([1 << 30]),
      Case([(1 << 30) - 1]),
      Case([0x55555555]),
      Case([0x2AAAAAAA]),
      Case([0x7FFF7FFF]),
      Case([0x7FFEFFFF]),
      Case([0x60000003]),
      for (var i = 0; i < 25; i++) Case([g.integer(0, 5000)]),
      for (var i = 0; i < 15; i++) Case([g.integer(0, maxN)]),
      Case([maxN], large: true),
      Case([0x6FFF7FFF], large: true),
      Case([g.integer(1 << 30, maxN)], large: true),
    ];
  },
);
