import 'package:dsa_practice/testing.dart';

// Constraints (GfG practice): s is a valid Roman numeral of a value in 1..3999 (|s| <= 15).
const _th = ['', 'M', 'MM', 'MMM'];
const _hu = ['', 'C', 'CC', 'CCC', 'CD', 'D', 'DC', 'DCC', 'DCCC', 'CM'];
const _te = ['', 'X', 'XX', 'XXX', 'XL', 'L', 'LX', 'LXX', 'LXXX', 'XC'];
const _on = ['', 'I', 'II', 'III', 'IV', 'V', 'VI', 'VII', 'VIII', 'IX'];

String _roman(Gen g) {
  final s = g.pick(_th) + g.pick(_hu) + g.pick(_te) + g.pick(_on);
  return s.isEmpty ? 'I' : s;
}

final suite = Suite(
  seed: 40311,
  cases: (g) => [
    Case(['IX']),
    Case(['XL']),
    Case(['MCMIV']),
    Case(['I']),
    Case(['III']),
    Case(['IV']),
    Case(['V']),
    Case(['X']),
    Case(['L']),
    Case(['C']),
    Case(['D']),
    Case(['M']),
    Case(['XC']),
    Case(['CD']),
    Case(['CM']),
    Case(['LVIII']),
    Case(['MCMXCIV']),
    Case(['MMMCMXCIX']),
    Case(['CDXLIV']),
    for (var i = 0; i < 50; i++) Case([_roman(g)]),
    Case(['MMMDCCCLXXXVIII'], large: true),
    Case(['MMMCMXCIX'], large: true),
    Case(['MMDCCLXXVII'], large: true),
  ],
);
