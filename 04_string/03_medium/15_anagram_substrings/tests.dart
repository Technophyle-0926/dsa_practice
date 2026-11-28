import 'package:dsa_practice/testing.dart';

// Constraints (article only, no GfG practice page; assumed): 1 <= |s| <= 300, lowercase a-z.
final suite = Suite(
  seed: 40315,
  cases: (g) => [
    Case(['xyyx']),
    Case(['geeg']),
    Case(['aba']),
    Case(['a']),
    Case(['z']),
    Case(['ab']),
    Case(['aa']),
    Case(['aaaa']),
    Case(['abcd']),
    Case(['abab']),
    Case(['abcba']),
    Case(['abcdefghijklmnopqrstuvwxyz']),
    for (var i = 0; i < 15; i++) Case([g.str(g.integer(1, 12), 'ab')]),
    for (var i = 0; i < 10; i++) Case([g.str(g.integer(1, 25), 'abc')]),
    for (var i = 0; i < 10; i++) Case([g.str(g.integer(1, 30))]),
    Case([g.str(300)], large: true),
    Case(['a' * 300], large: true),
    Case([g.str(300, 'ab')], large: true),
  ],
);
