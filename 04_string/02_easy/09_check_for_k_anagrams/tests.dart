import 'package:dsa_practice/testing.dart';

// Constraints: 1 <= |str1|, |str2| <= 10^5, lowercase English letters, 0 <= k <= |str1|.
// (Strings of different lengths are never k-anagrams.)
String _shuffled(Gen g, String s) => (s.split('')..shuffle(g.r)).join();

// str2 = a shuffle of str1 with some positions changed; k around the number of changes.
List<Object?> _case(Gen g, int n, String alphabet) {
  final s1 = g.str(n, alphabet);
  final s2 = _shuffled(g, s1).split('');
  final changes = g.integer(0, n);
  for (var i = 0; i < changes; i++) {
    s2[g.integer(0, n - 1)] = g.str(1, alphabet);
  }
  final k = g.integer(changes ~/ 2, changes < n ? changes + 1 : n);
  return [s1, s2.join(), k > n ? n : k];
}

final suite = Suite(
  seed: 40209,
  cases: (g) => [
    Case(['anagram', 'grammar', 3]),
    Case(['geeks', 'eggkf', 1]),
    Case(['anagram', 'grammar', 2]),
    Case(['geeks', 'eggkf', 2]),
    Case(['a', 'a', 0]),
    Case(['a', 'b', 0]),
    Case(['a', 'b', 1]),
    Case(['abc', 'abcd', 3]),
    Case(['abcd', 'abc', 4]),
    Case(['abc', 'cab', 0]),
    Case(['aaaa', 'bbbb', 4]),
    Case(['aaaa', 'bbbb', 3]),
    Case(['aabb', 'abab', 0]),
    for (var i = 0; i < 25; i++) Case(_case(g, g.integer(1, 30), g.pick(['ab', 'abc', 'abcdefghijklmnopqrstuvwxyz']))),
    for (var i = 0; i < 5; i++) Case([g.str(g.integer(1, 10), 'ab'), g.str(g.integer(1, 10), 'ab'), g.integer(0, 10)]),
    Case(_case(g, 100000, 'abcdefghijklmnopqrstuvwxyz'), large: true),
    Case([g.str(100000), g.str(100000), 3000], large: true),
    Case(['a' * 100000, 'b' * 100000, 100000], large: true),
  ],
);
