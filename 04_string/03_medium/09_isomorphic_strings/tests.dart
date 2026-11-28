import 'package:dsa_practice/testing.dart';

// Constraints (GfG practice): 1 <= |s1| = |s2| <= 10^5, lowercase a-z.
const _abc = 'abcdefghijklmnopqrstuvwxyz';

/// s1 and an isomorphic image of it under a random one-to-one letter map.
(String, String) _pair(Gen g, int n, int letters) {
  final s1 = g.str(n, _abc.substring(0, letters));
  final perm = g.permutation(26);
  final s2 = String.fromCharCodes([for (final c in s1.codeUnits) 97 + perm[c - 97]]);
  return (s1, s2);
}

String _setAt(String s, int i, String ch) => s.substring(0, i) + ch + s.substring(i + 1);

List<Object?> _random(Gen g, int n) {
  final (s1, s2) = _pair(g, n, g.pick([2, 3, 5, 26]));
  return switch (g.integer(0, 2)) {
    0 => [s1, s2],
    1 => [s1, _setAt(s2, g.integer(0, n - 1), g.str(1))],
    _ => [_setAt(s1, g.integer(0, n - 1), g.str(1)), s2],
  };
}

final suite = Suite(
  seed: 40309,
  cases: (g) {
    final (b1, b2) = _pair(g, 100000, 26);
    final (c1, c2) = _pair(g, 100000, 26);
    return [
      Case(['aab', 'xxy']),
      Case(['aab', 'xyz']),
      Case(['abc', 'xxz']),
      Case(['a', 'a']),
      Case(['a', 'z']),
      Case(['ab', 'aa']),
      Case(['aa', 'ab']),
      Case(['abc', 'abc']),
      Case(['abc', 'bca']),
      Case(['abab', 'baba']),
      Case(['abab', 'baab']),
      Case(['paper', 'title']),
      Case(['foo', 'bar']),
      Case(['badc', 'baba']),
      Case([_abc, _abc.split('').reversed.join()]),
      for (var i = 0; i < 35; i++) Case(_random(g, g.integer(1, 25))),
      Case([b1, b2], large: true),
      Case([c1, _setAt(c2, 99999, c2[99999] == 'a' ? 'b' : 'a')], large: true),
      Case(['a' * 50000 + 'b' * 50000, 'z' * 99999 + 'y'], large: true),
    ];
  },
);
