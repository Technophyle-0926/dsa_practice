import 'package:dsa_practice/testing.dart';

// Constraints: 1 <= |s| <= 10^4, s consists of lowercase English letters and spaces.
const _chars = 'abcdefghijklmnopqrstuvwxyz    ';

final suite = Suite(
  seed: 40210,
  cases: (g) => [
    Case(['i love programming']),
    Case(['ab cd']),
    Case(['a']),
    Case([' ']),
    Case(['   ']),
    Case(['abc']),
    Case([' ab']),
    Case(['ab ']),
    Case(['a  b']),
    Case([' a b c ']),
    for (var i = 0; i < 25; i++) Case([g.str(g.integer(1, 40), g.pick([_chars, 'a ', 'ab  '])), ]),
    Case([g.str(10000, _chars)], large: true),
    Case([' ' * 10000], large: true),
    Case([g.str(10000)], large: true),
  ],
);
