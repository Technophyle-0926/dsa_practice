import 'package:dsa_practice/testing.dart';

// Constraints: 1 <= |s1| = |s2| <= 10^5, lowercase English letters.
String _rotate(String s, int k) => s.substring(k) + s.substring(0, k);

List<Object?> _case(Gen g, int n, String alphabet) {
  final s1 = g.str(n, alphabet);
  var s2 = _rotate(s1, g.integer(0, n - 1));
  if (g.coin(0.4)) {
    final c = s2.split('');
    if (g.coin()) {
      final i = g.integer(0, n - 1), j = g.integer(0, n - 1);
      final t = c[i];
      c[i] = c[j];
      c[j] = t;
    } else {
      c[g.integer(0, n - 1)] = g.str(1, alphabet);
    }
    s2 = c.join();
  }
  return [s1, s2];
}

final suite = Suite(
  seed: 40303,
  cases: (g) => [
    Case(['abcd', 'cdab']),
    Case(['aab', 'aba']),
    Case(['abcd', 'acbd']),
    Case(['a', 'a']),
    Case(['a', 'b']),
    Case(['ab', 'ba']),
    Case(['ab', 'ab']),
    Case(['aaaa', 'aaaa']),
    Case(['aaaa', 'aaab']),
    Case(['abab', 'baba']),
    Case(['abab', 'abba']),
    Case(['abcde', 'eabcd']),
    for (var i = 0; i < 30; i++) Case(_case(g, g.integer(1, 30), g.pick(['ab', 'abc', 'abcdefghijklmnopqrstuvwxyz']))),
    (() {
      final s1 = g.str(100000);
      return Case([s1, _rotate(s1, 54321)], large: true);
    })(),
    (() {
      final s1 = g.str(100000, 'ab');
      return Case([s1, _rotate(s1, 77777)], large: true);
    })(),
    Case(_case(g, 100000, 'ab'), large: true),
    Case([g.str(100000), g.str(100000)], large: true),
  ],
);
