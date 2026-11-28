import 'package:dsa_practice/testing.dart';

// Constraints: 1 <= |s| <= 10^6, s consists of lowercase English letters.
String _pal(Gen g, int n, [String alphabet = 'abcdefghijklmnopqrstuvwxyz']) {
  final half = g.str(n ~/ 2, alphabet);
  final mid = n.isOdd ? g.str(1, alphabet) : '';
  return half + mid + half.split('').reversed.join();
}

String _nearPal(Gen g, int n) {
  final p = _pal(g, n, 'ab').split('');
  final i = g.integer(0, n ~/ 2 - 1);
  p[i] = p[i] == 'a' ? 'b' : 'a';
  return p.join();
}

final suite = Suite(
  seed: 40205,
  cases: (g) => [
    Case(['abba']),
    Case(['abc']),
    Case(['a']),
    Case(['aa']),
    Case(['ab']),
    Case(['aba']),
    Case(['abca']),
    Case(['aaaaaaa']),
    Case(['racecar']),
    Case(['abcdba']),
    for (var i = 0; i < 12; i++) Case([_pal(g, g.integer(1, 40), g.pick(['ab', 'abc', 'abcdefghijklmnopqrstuvwxyz']))]),
    for (var i = 0; i < 8; i++) Case([_nearPal(g, g.integer(2, 40))]),
    for (var i = 0; i < 8; i++) Case([g.str(g.integer(1, 10), 'ab')]),
    Case([_pal(g, 1000000)], large: true),
    Case([_nearPal(g, 1000000)], large: true),
    Case([_pal(g, 999999, 'ab')], large: true),
  ],
);
