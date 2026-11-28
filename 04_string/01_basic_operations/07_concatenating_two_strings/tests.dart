import 'package:dsa_practice/testing.dart';

const _letters = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';

// Constraints: 0 <= |s1|, |s2| <= 1e5, English letters (both cases).
final suite = Suite(
  seed: 40107,
  cases: (g) => [
    Case(['Hello', 'World']),
    Case(['Good', 'Morning']),
    Case(['', '']),
    Case(['abc', '']),
    Case(['', 'abc']),
    Case(['a', 'a']),
    for (var i = 0; i < 25; i++) Case([g.str(g.integer(0, 30), _letters), g.str(g.integer(0, 30), _letters)]),
    Case([g.str(100000, _letters), g.str(100000, _letters)], large: true),
    Case([g.str(100000), g.str(1)], large: true),
  ],
);
