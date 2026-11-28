import 'package:dsa_practice/testing.dart';

// Constraints chosen (article gives none): 1 <= N <= 10^5, each string has 1..20 digits (leading zeros allowed).
// Pairs (i, j) with i < j; the concatenation must contain every digit 0-9 at least once.

String _digits(Gen g, int len, String alphabet) => g.str(len, alphabet);

final suite = Suite(
  seed: 170312,
  cases: (g) => [
    Case([<String>['123567', '098234', '14765', '19804']]),
    Case([<String>['56789', '098345', '1234']]),
    Case([<String>['0123456789']]),
    Case([<String>['0123456789', '0123456789']]),
    Case([<String>['0123456789', '5']]),
    Case([<String>['01234', '56789']]),
    Case([<String>['01234', '56789', '01234', '56789']]),
    Case([<String>['1', '2', '3']]),
    Case([<String>['0000000000', '1234567899']]),
    Case([<String>['98765432100000000000', '0', '9876543210']]),
    for (var i = 0; i < 30; i++)
      Case([
        <String>[for (var k = g.integer(1, 25); k > 0; k--) _digits(g, g.integer(1, g.pick([6, 10, 20])), '0123456789')]
      ]),
    Case([<String>[for (var k = 0; k < 100000; k++) _digits(g, g.integer(5, 10), '0123456789')]], large: true),
    Case([<String>[for (var k = 0; k < 100000; k++) _digits(g, 20, '0123456789')]], large: true),
    Case([<String>[for (var k = 0; k < 100000; k++) _digits(g, g.integer(1, 6), g.pick(['01234', '56789']))]], large: true),
  ],
);
