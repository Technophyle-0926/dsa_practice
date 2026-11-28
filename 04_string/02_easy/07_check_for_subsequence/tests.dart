import 'package:dsa_practice/testing.dart';

// Constraints: 1 <= |s1|, |s2| <= 10^5, English letters (either case).
const _letters = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';

// s1 picked from s2 in order (so it is a subsequence), sometimes with one character changed.
List<Object?> _planted(Gen g, int n, String alphabet, {bool mutate = true}) {
  final s2 = g.str(n, alphabet);
  final keep = [for (var i = 0; i < n; i++) if (g.coin(0.3)) s2[i]];
  if (keep.isEmpty) keep.add(s2[g.integer(0, n - 1)]);
  if (mutate && g.coin(0.4)) keep[g.integer(0, keep.length - 1)] = g.str(1, alphabet);
  return [keep.join(), s2];
}

final suite = Suite(
  seed: 40207,
  cases: (g) => [
    Case(['AXY', 'ADXCPY']),
    Case(['AXY', 'YADXCP']),
    Case(['gksrek', 'geeksforgeeks']),
    Case(['a', 'a']),
    Case(['a', 'b']),
    Case(['ab', 'a']),
    Case(['abc', 'abc']),
    Case(['abc', 'acb']),
    Case(['aaa', 'aa']),
    Case(['aa', 'aaa']),
    Case(['A', 'a']),
    Case(['ba', 'ab']),
    for (var i = 0; i < 20; i++) Case(_planted(g, g.integer(1, 40), g.pick(['ab', 'abc', 'aA', _letters]))),
    for (var i = 0; i < 10; i++) Case([g.str(g.integer(1, 8), 'ab'), g.str(g.integer(1, 12), 'ab')]),
    Case(_planted(g, 100000, _letters, mutate: false), large: true),
    Case([g.str(100000, 'ab'), g.str(100000, 'ab')], large: true),
    Case(['a' * 50000 + 'b', 'a' * 100000], large: true),
  ],
);
