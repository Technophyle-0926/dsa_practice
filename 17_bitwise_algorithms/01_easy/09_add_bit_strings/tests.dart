import 'package:dsa_practice/testing.dart';

// Constraints (GfG practice): 1 <= s1.length, s2.length <= 10^6; characters '0'/'1', leading zeros allowed.
String bits(Gen g, int n, {bool leadOne = false}) {
  final s = g.str(n, '01');
  return leadOne && n > 0 ? '1${s.substring(1)}' : s;
}

final suite = Suite(
  seed: 170109,
  cases: (g) => [
    Case(['1101', '111']),
    Case(['00100', '010']),
    Case(['0', '0']),
    Case(['000', '0000']),
    Case(['1', '0']),
    Case(['0', '1']),
    Case(['1', '1']),
    Case(['11111', '1']),
    Case(['1', '11111']),
    Case(['0001', '0001']),
    Case(['1010', '0101']),
    Case(['00000000011', '1']),
    for (var i = 0; i < 15; i++) Case([bits(g, g.integer(1, 6)), bits(g, g.integer(1, 6))]),
    for (var i = 0; i < 15; i++) Case([bits(g, g.integer(1, 60)), bits(g, g.integer(1, 60))]),
    Case([bits(g, 1000000, leadOne: true), bits(g, 1000000, leadOne: true)], large: true),
    Case(['1' * 1000000, '1'], large: true),
    Case(['0' * 999999 + '1', '0' * 500000 + '1' * 500000], large: true),
  ],
);
