import 'package:dsa_practice/testing.dart';

// Constraints chosen (no GfG practice page): 1 <= |data| <= 1e4, 2 <= |key| <= 32, both binary strings,
// key starts with '1'.
String _key(Gen g, int k) => '1${g.str(k - 1, '01')}';

final suite = Suite(
  seed: 170215,
  cases: (g) => [
    Case(['100100', '1101']),
    Case(['100000', '1101']),
    Case(['1', '11']),
    Case(['0', '11']),
    Case(['1', '10']),
    Case(['000', '101']),
    Case(['11', '1011']),
    Case(['1101011011', '10011']),
    Case(['11010011101100', '1011']),
    Case(['1111111', '1111']),
    Case(['1010101010', '10']),
    for (var i = 0; i < 15; i++)
      Case([g.str(g.integer(1, 12), '01'), _key(g, g.integer(2, 6))]),
    for (var i = 0; i < 10; i++)
      Case([g.str(g.integer(1, 200), '01'), _key(g, g.integer(2, 32))]),
    Case([g.str(10000, '01'), _key(g, 32)], large: true),
    Case(['1${'0' * 9999}', '1${'0' * 30}1'], large: true),
    Case([g.str(10000, '01'), '1101'], large: true),
  ],
);
