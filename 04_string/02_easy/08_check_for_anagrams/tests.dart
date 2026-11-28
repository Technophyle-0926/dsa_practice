import 'package:dsa_practice/testing.dart';

// Constraints: 1 <= |s1|, |s2| <= 10^5, lowercase English letters.
String _shuffled(Gen g, String s) => (s.split('')..shuffle(g.r)).join();

List<Object?> _pair(Gen g, int n, String alphabet) {
  final s1 = g.str(n, alphabet);
  var s2 = _shuffled(g, s1);
  final kind = g.integer(0, 3);
  if (kind == 1) {
    final k = g.integer(0, n - 1);
    s2 = s2.substring(0, k) + g.str(1, alphabet) + s2.substring(k + 1);
  } else if (kind == 2) {
    s2 = _shuffled(g, s2 + g.str(1, alphabet));
  }
  return [s1, s2];
}

final suite = Suite(
  seed: 40208,
  cases: (g) => [
    Case(['geeks', 'kseeg']),
    Case(['allergy', 'allergyy']),
    Case(['allergyy', 'allergy']),
    Case(['a', 'a']),
    Case(['a', 'b']),
    Case(['ab', 'ba']),
    Case(['aab', 'abb']),
    Case(['aaaa', 'aaaa']),
    Case(['abc', 'abcd']),
    Case(['listen', 'silent']),
    for (var i = 0; i < 25; i++) Case(_pair(g, g.integer(1, 30), g.pick(['ab', 'abc', 'abcdefghijklmnopqrstuvwxyz']))),
    (() {
      final s1 = g.str(100000);
      return Case([s1, _shuffled(g, s1)], large: true);
    })(),
    Case(_pair(g, 100000, 'abcdefghijklmnopqrstuvwxyz'), large: true),
    Case(_pair(g, 100000, 'ab'), large: true),
  ],
);
