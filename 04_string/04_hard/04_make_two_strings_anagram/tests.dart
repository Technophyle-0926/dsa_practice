import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= |s1|, |s2| <= 10^5, lowercase letters a-z.

final suite = Suite(
  seed: 40404,
  cases: (g) => [
    Case(["bcadeh", "hea"]),
    Case(["cddgk", "gcda"]),
    Case(["bca", "acb"]),
    Case(["a", "a"]),
    Case(["a", "b"]),
    Case(["aaaa", "a"]),
    Case(["z", "zzzzzz"]),
    Case(["abcdefghijklmnopqrstuvwxyz", "zyxwvutsrqponmlkjihgfedcba"]),
    Case(["abc", "def"]),
    Case(["aabbcc", "abc"]),
    for (var i = 0; i < 15; i++) Case([g.str(g.integer(1, 12), 'abc'), g.str(g.integer(1, 12), 'abc')]),
    for (var i = 0; i < 15; i++) Case([g.str(g.integer(1, 40)), g.str(g.integer(1, 40))]),
    Case([g.str(100000), g.str(100000)], large: true),
    Case([g.str(100000, 'ab'), g.str(99999, 'bc')], large: true),
    Case([g.str(100000, 'a'), g.str(1, 'b')], large: true),
  ],
);
