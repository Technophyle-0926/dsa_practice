import 'package:dsa_practice/testing.dart';

// Constraints: 1 <= |s| <= 200, lowercase a-z (output has |s|(|s|+1)/2 substrings, so |s| is kept small).
final suite = Suite(
  seed: 40109,
  cases: (g) => [
    Case(['abc']),
    Case(['ab']),
    Case(['a']),
    Case(['aaa']),
    Case(['abab']),
    Case(['zyxwv']),
    for (var i = 0; i < 25; i++) Case([g.str(g.integer(1, 15), 'abcd')]),
    Case([g.str(200)], large: true),
    Case([g.str(180, 'ab')], large: true),
  ],
);
