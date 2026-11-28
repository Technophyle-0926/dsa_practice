import 'package:dsa_practice/testing.dart';

const _letters = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';

String _flipLast(String s) {
  final c = s[s.length - 1];
  final f = c.toUpperCase() == c ? c.toLowerCase() : c.toUpperCase();
  return s.substring(0, s.length - 1) + f;
}

// Constraints: 0 <= |s1|, |s2| <= 1e5, English letters (both cases); comparison is case-sensitive.
final suite = Suite(
  seed: 40102,
  cases: (g) => [
    Case(['abc', 'abc']),
    Case(['', '']),
    Case(['GeeksforGeeks', 'Geeks']),
    Case(['Geeks', 'GeeksforGeeks']),
    Case(['abc', 'ABC']),
    Case(['abc', 'abd']),
    Case(['a', '']),
    Case(['', 'a']),
    Case(['a', 'a']),
    Case(['ab', 'ba']),
    for (var i = 0; i < 30; i++)
      () {
        final s = g.str(g.integer(1, 30), _letters);
        return switch (i % 3) {
          0 => Case([s, s]),
          1 => Case([s, _flipLast(s)]),
          _ => Case([s, g.str(g.integer(1, 30), 'ab')]),
        };
      }(),
    () {
      final s = g.str(100000, _letters);
      return Case([s, String.fromCharCodes(s.codeUnits)], large: true);
    }(),
    () {
      final s = g.str(100000, _letters);
      return Case([s, _flipLast(s)], large: true);
    }(),
    Case([g.str(100000), g.str(99999)], large: true),
  ],
);
