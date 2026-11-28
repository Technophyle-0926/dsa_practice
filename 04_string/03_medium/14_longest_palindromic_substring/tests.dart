import 'package:dsa_practice/testing.dart';

// Constraints (GfG practice): 1 <= |s| <= 10^3, lowercase a-z (plus the README's "Geeks").
// Ties: the first (leftmost) longest palindrome.

final suite = Suite(
  seed: 40314,
  cases: (g) => [
    Case(['forgeeksskeegfor']),
    Case(['Geeks']),
    Case(['abc']),
    Case(['a']),
    Case(['aa']),
    Case(['ab']),
    Case(['aaaa']),
    Case(['abacdfgdcaba']),
    Case(['abaxcdc']),
    Case(['xyzabba']),
    Case(['abbacddc']),
    Case(['babad']),
    Case(['cbbd']),
    Case(['racecar']),
    Case(['abcdcbae']),
    for (var i = 0; i < 35; i++)
      Case([g.str(g.integer(1, 40), 'abcdefghijklmnopqrstuvwxyz'.substring(0, g.pick([1, 2, 3, 5, 26])))]),
    Case(['a' * 1000], large: true),
    Case([g.str(1000, 'ab')], large: true),
    Case([g.str(1000)], large: true),
    Case(['ab' * 250 + 'c' + 'ba' * 249 + 'x'], large: true),
  ],
);
