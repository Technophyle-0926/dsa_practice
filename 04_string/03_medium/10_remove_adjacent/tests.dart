import 'package:dsa_practice/testing.dart';

// Constraints (GfG practice): 1 <= |s| <= 10^5, lowercase a-z.
// Each round removes every block of 2+ equal adjacent characters at once (README example 2).

/// Nested blocks like "a b c dd c b a" around random text, so removals cascade [depth] rounds.
String _cascade(Gen g, int depth) {
  final sb = StringBuffer();
  final letters = <String>[];
  for (var i = 0; i < depth; i++) {
    final prev = letters.isEmpty ? '' : letters.last;
    String c;
    do {
      c = g.str(1);
    } while (c == prev);
    letters.add(c);
  }
  for (final c in letters) {
    sb.write(c);
  }
  final mid = letters.last;
  sb.write(mid);
  for (final c in letters.reversed.skip(1)) {
    sb.write(c);
  }
  return sb.toString();
}

final suite = Suite(
  seed: 40310,
  cases: (g) => [
    Case(['geeksforgeek']),
    Case(['abccbccba']),
    Case(['abcd']),
    Case(['a']),
    Case(['aa']),
    Case(['aaa']),
    Case(['ab']),
    Case(['abba']),
    Case(['abbaa']),
    Case(['aabaa']),
    Case(['aabbcc']),
    Case(['abbbac']),
    Case(['azxxzy']),
    Case(['caaabbbaacdddd']),
    Case(['acaaabbbacdddd']),
    Case([_cascade(g, 10)]),
    for (var i = 0; i < 40; i++)
      Case([g.str(g.integer(1, 30), 'abcdefghijklmnopqrstuvwxyz'.substring(0, g.pick([2, 3, 4, 26])))]),
    Case([g.str(100000)], large: true),
    Case([g.str(100000, 'abc')], large: true),
    Case([
      [for (var i = 0; i < 500; i++) _cascade(g, 100)].join().substring(0, 100000),
    ], large: true),
  ],
);
