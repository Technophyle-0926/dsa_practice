import 'package:dsa_practice/testing.dart';

// Constraints (GfG practice, assumed): 1 <= |s1|, |s2| <= 100, lowercase a-z.
// Each (insert position, character) pair counts as one way.
final suite = Suite(
  seed: 40402,
  cases: (g) => [
    Case(['abab', 'abc']),
    Case(['abcabc', 'abcd']),
    Case(['a', 'a']),
    Case(['a', 'b']),
    Case(['a', 'aa']),
    Case(['abc', 'abc']),
    Case(['aaa', 'aaaa']),
    Case(['xyz', 'abc']),
    Case(['abc', 'z']),
    Case(['z', 'abcdefghijklmnopqrstuvwxyz']),
    for (var i = 0; i < 15; i++) Case([g.str(g.integer(1, 8), 'ab'), g.str(g.integer(1, 8), 'ab')]),
    for (var i = 0; i < 15; i++) Case([g.str(g.integer(1, 12), 'abcd'), g.str(g.integer(1, 12), 'abcd')]),
    for (var i = 0; i < 6; i++) Case([g.str(g.integer(1, 15)), g.str(g.integer(1, 15))]),
    Case([g.str(100), g.str(100)], large: true),
    Case([g.str(100, 'ab'), g.str(100, 'ab')], large: true),
    Case(['a' * 100, g.str(100, 'abc')], large: true),
  ],
);
