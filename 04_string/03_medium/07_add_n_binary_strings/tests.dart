import 'package:dsa_practice/testing.dart';

// Constraints (GfG article gives none; used): 1 <= n <= 1000, 1 <= |arr[i]| <= 10^4, total length <= 10^5.
// Each string is "0" or a binary number without leading zeros.

String _bin(Gen g, int len) => len == 1 && g.coin(0.3) ? '0' : '1${g.str(len - 1, '01')}';

final suite = Suite(
  seed: 40307,
  cases: (g) => [
    Case([<String>['1101', '111']]),
    Case([<String>['1', '10', '11']]),
    Case([<String>['0']]),
    Case([<String>['1']]),
    Case([<String>['0', '0', '0']]),
    Case([<String>['1', '1']]),
    Case([<String>['1111', '1']]),
    Case([<String>['101010']]),
    Case([<String>['1', '1', '1', '1', '1', '1', '1', '1']]),
    Case([<String>['0', '1011', '0']]),
    Case([List<String>.filled(7, '11111111')]),
    for (var i = 0; i < 30; i++)
      Case([
        [for (var j = g.integer(1, 8); j > 0; j--) _bin(g, g.integer(1, g.pick([3, 8, 20, 70])))],
      ]),
    Case([
      [for (var j = 0; j < 1000; j++) _bin(g, g.integer(1, 100))],
    ], large: true),
    Case([List<String>.generate(100, (_) => '1' * 1000)], large: true),
    Case([
      [for (var j = 0; j < 10; j++) _bin(g, g.integer(9000, 10000))],
    ], large: true),
  ],
);
