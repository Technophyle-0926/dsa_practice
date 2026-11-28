import 'package:dsa_practice/testing.dart';

// Constraints (GfG practice): 1 <= |s1|, |s2| <= 10^3 (length includes an optional leading '-');
// digits 0-9, leading zeros allowed. Answer: no leading zeros, zero is "0" (never "-0").

String _num(Gen g, int len) {
  final neg = len > 1 && g.coin(0.3);
  final body = len - (neg ? 1 : 0);
  final zeros = g.coin(0.25) ? g.integer(0, body - 1) : 0;
  final digits = '0' * zeros + (body - zeros > 0 ? '${g.integer(1, 9)}' : '') + g.str(body - zeros - 1, '0123456789');
  return (neg ? '-' : '') + (digits.isEmpty ? '0' : digits);
}

final suite = Suite(
  seed: 40308,
  cases: (g) => [
    Case(['0033', '2']),
    Case(['11', '23']),
    Case(['123', '0']),
    Case(['0', '0']),
    Case(['-0', '5']),
    Case(['-5', '0']),
    Case(['000', '-000']),
    Case(['-1', '1']),
    Case(['-1', '-1']),
    Case(['1', '1']),
    Case(['9', '9']),
    Case(['-12', '34']),
    Case(['12', '-34']),
    Case(['-0012', '-0034']),
    Case(['99999', '99999']),
    Case(['100000', '0001']),
    Case(['123456789', '987654321']),
    Case(['-9223372036854775807', '9223372036854775807']),
    for (var i = 0; i < 30; i++) Case([_num(g, g.integer(1, g.pick([3, 10, 30]))), _num(g, g.integer(1, g.pick([3, 10, 30])))]),
    Case([_num(g, 1000), _num(g, 1000)], large: true),
    Case(['9' * 1000, '-${'9' * 999}'], large: true),
    Case(['-${'0' * 500}${g.str(499, '123456789')}', _num(g, 1000)], large: true),
  ],
);
