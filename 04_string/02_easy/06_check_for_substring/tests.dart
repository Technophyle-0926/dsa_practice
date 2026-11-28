import 'package:dsa_practice/testing.dart';

// Constraints: 1 <= |txt|, |pat| <= 100, English letters (either case).
const _letters = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';

// A pattern cut from txt (so it occurs), sometimes with one character changed.
List<Object?> _planted(Gen g, int n, String alphabet) {
  final txt = g.str(n, alphabet);
  final start = g.integer(0, n - 1);
  final end = g.integer(start + 1, n);
  var pat = txt.substring(start, end);
  if (g.coin(0.3)) {
    final k = g.integer(0, pat.length - 1);
    pat = pat.substring(0, k) + g.str(1, alphabet) + pat.substring(k + 1);
  }
  return [txt, pat];
}

final suite = Suite(
  seed: 40206,
  cases: (g) => [
    Case(['GeeksForGeeks', 'Fr']),
    Case(['GeeksForGeeks', 'For']),
    Case(['GeeksForGeeks', 'gr']),
    Case(['GeeksForGeeks', 'Geeks']),
    Case(['GeeksForGeeks', 'geeks']),
    Case(['GeeksForGeeks', 'GeeksForGeeks']),
    Case(['GeeksForGeeks', 'GeeksForGeeksX']),
    Case(['a', 'a']),
    Case(['a', 'b']),
    Case(['a', 'aa']),
    Case(['aaaaa', 'aa']),
    Case(['aaaab', 'aab']),
    Case(['abcabcabd', 'abcabd']),
    Case(['xyz', 'z']),
    for (var i = 0; i < 20; i++) Case(_planted(g, g.integer(1, 30), g.pick(['ab', 'aB', 'abc', _letters]))),
    for (var i = 0; i < 10; i++) Case([g.str(g.integer(1, 30), 'ab'), g.str(g.integer(1, 4), 'ab')]),
    Case(['a' * 99 + 'b', 'a' * 49 + 'b'], large: true),
    Case(_planted(g, 100, 'ab'), large: true),
    Case([g.str(100, _letters), g.str(100, _letters)], large: true),
  ],
);
