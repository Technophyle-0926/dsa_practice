import 'package:dsa_practice/testing.dart';

// Binary strings of length 1..31 (lengths may differ, leading zeros allowed); the product fits in an int.

String _bits(Gen g, int n) => g.str(n, '01');

final suite = Suite(
  seed: 170302,
  cases: (g) => [
    Case(['1100', '1010']),
    Case(['0', '0']),
    Case(['1', '1']),
    Case(['1', '0']),
    Case(['0000', '1111']),
    Case(['1', '1111111']),
    Case(['101', '11']),
    Case(['0001', '0001']),
    Case(['111', '111']),
    Case(['1000000000000000000000000000000', '1000000000000000000000000000000']),
    Case(['1111111111111111111111111111111', '1']),
    for (var i = 0; i < 30; i++) Case([_bits(g, g.integer(1, 31)), _bits(g, g.integer(1, 31))]),
    Case(['1111111111111111111111111111111', '1111111111111111111111111111111'], large: true),
    Case([_bits(g, 31), _bits(g, 31)], large: true),
    Case([_bits(g, 31), _bits(g, 17)], large: true),
  ],
);
