import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= |s1| = |s2| <= 10^5, lowercase letters a-z (equal lengths only).

String _shuffled(Gen g, String s) => (s.split('')..shuffle(g.r)).join();

final suite = Suite(
  seed: 40405,
  cases: (g) => [
    Case(["aba", "baa"]),
    Case(["ddcf", "cedk"]),
    Case(["abc", "xyz"]),
    Case(["a", "a"]),
    Case(["a", "b"]),
    Case(["aaaa", "bbbb"]),
    Case(["abcdefghijklmnopqrstuvwxyz", "zyxwvutsrqponmlkjihgfedcba"]),
    Case(["aabbcc", "abcabc"]),
    Case(["aaab", "abbb"]),
    for (var i = 0; i < 15; i++)
      (() {
        final n = g.integer(1, 12);
        return Case([g.str(n, 'abc'), g.str(n, 'abc')]);
      })(),
    for (var i = 0; i < 15; i++)
      (() {
        final n = g.integer(1, 40);
        return Case([g.str(n), g.str(n)]);
      })(),
    for (var i = 0; i < 5; i++)
      (() {
        final s = g.str(g.integer(1, 30));
        return Case([s, _shuffled(g, s)]);
      })(),
    Case([g.str(100000), g.str(100000)], large: true),
    Case(['a' * 100000, 'b' * 100000], large: true),
    Case([g.str(100000, 'ab'), g.str(100000, 'ab')], large: true),
  ],
);
