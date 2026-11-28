import 'package:dsa_practice/testing.dart';

// Constraints (GfG practice): 1 <= |s| <= 15; characters: ' ', '+', '-', digits, lowercase letters, '.'.

String _atoiInput(Gen g) {
  final b = StringBuffer();
  b.write(' ' * g.pick([0, 0, 1, 3]));
  final signs = g.pick(['', '', '', '-', '+', '-', '+-', '-+', '--']);
  b.write(signs);
  if (g.coin(0.15)) b.write(' ');
  b.write('0' * g.pick([0, 0, 0, 1, 3]));
  final digits = g.pick([0, 1, 3, 6, 9, 10, 11, 13]);
  if (digits > 0) b.write(g.integer(1, 9));
  b.write(g.str(digits > 0 ? digits - 1 : 0, '0123456789'));
  b.write(g.str(g.pick([0, 0, 1, 3]), 'ab .-+0123456789'));
  var s = b.toString();
  if (s.isEmpty) s = g.str(1, '0123456789 -+a');
  return s.length > 15 ? s.substring(0, 15) : s;
}

final suite = Suite(
  seed: 40305,
  cases: (g) => [
    Case(['-123']),
    Case(['   -']),
    Case(['  1231231231311133']),
    Case(['-999999999999']),
    Case(['  -0012gfg4']),
    Case(['0']),
    Case(['-0']),
    Case(['+0']),
    Case([' ']),
    Case(['+']),
    Case(['a']),
    Case(['a123']),
    Case(['12a3']),
    Case(['1 23']),
    Case(['- 1']),
    Case(['+-12']),
    Case(['-+12']),
    Case(['+123']),
    Case(['   +45.6']),
    Case(['2147483647']),
    Case(['2147483648']),
    Case(['-2147483648']),
    Case(['-2147483649']),
    Case(['0002147483647']),
    Case(['-0002147483648']),
    Case(['999999999999999']),
    Case(['   000000000012']),
    for (var i = 0; i < 40; i++) Case([_atoiInput(g)]),
    Case(['  -000123456789']),
    Case(['+99999999999999'], large: true),
    Case(['   -00000000001'], large: true),
    Case(['  21474836470ab'], large: true),
  ],
);
