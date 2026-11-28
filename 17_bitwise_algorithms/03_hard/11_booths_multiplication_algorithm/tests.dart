import 'package:dsa_practice/testing.dart';

// Constraints chosen (article gives none): both inputs have the same length n, 2 <= n <= 31, and the
// multiplicand is never the most negative value 100...0 (its negation would overflow the n-bit AC
// register). Output: AC followed by QR, 2n bits.

String _bits(Gen g, int n) => g.str(n, '01');

String _multiplicand(Gen g, int n) {
  while (true) {
    final s = _bits(g, n);
    if (s != '1${'0' * (n - 1)}') return s;
  }
}

final suite = Suite(
  seed: 170311,
  cases: (g) => [
    Case(['0110', '0010']),
    Case(['00', '00']),
    Case(['01', '01']),
    Case(['11', '11']),
    Case(['01', '10']),
    Case(['11', '10']),
    Case(['0111', '0111']),
    Case(['1001', '1000']),
    Case(['0111', '1000']),
    Case(['1111', '1111']),
    Case(['0101', '1011']),
    Case(['1101', '0011']),
    Case(['0000', '1011']),
    Case(['01111111', '10000000']),
    Case(['0${'1' * 30}', '1${'0' * 30}']),
    Case(['1${'0' * 29}1', '1${'0' * 30}']),
    for (var i = 0; i < 30; i++)
      (() {
        final n = g.integer(2, g.pick([4, 8, 31]));
        return Case([_multiplicand(g, n), _bits(g, n)]);
      })(),
    Case([_multiplicand(g, 31), _bits(g, 31)], large: true),
    Case(['1' * 31, '1' * 31], large: true),
    Case(['0${'1' * 30}', '1${'0' * 30}'], large: true),
  ],
);
