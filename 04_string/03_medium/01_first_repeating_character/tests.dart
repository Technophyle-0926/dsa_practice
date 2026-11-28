import 'package:dsa_practice/testing.dart';

// Constraints: 1 <= |s| <= 10^5, lowercase English letters (the README example also has a space).
String _distinct(Gen g, int n) => ('abcdefghijklmnopqrstuvwxyz'.split('')..shuffle(g.r)).take(n).join();

final suite = Suite(
  seed: 40301,
  cases: (g) => [
    Case(['geeksforgeeks']),
    Case(['hello geeks']),
    Case(['a b c']),
    Case([' a a']),
    Case(['ab ba ']),
    for (var i = 0; i < 8; i++) Case([g.str(g.integer(2, 12), 'abcde ')]),
    Case(['a']),
    Case(['aa']),
    Case(['ab']),
    Case(['abba']),
    Case(['abcabc']),
    Case(['abcdefghijklmnopqrstuvwxyz']),
    Case(['abcdefghijklmnopqrstuvwxyza']),
    Case(['abccba']),
    Case(['aaaaa']),
    for (var i = 0; i < 6; i++) Case([_distinct(g, g.integer(1, 26))]),
    for (var i = 0; i < 24; i++) Case([g.str(g.integer(1, 40), g.pick(['ab', 'abcde', 'abcdefghijklmnopqrstuvwxyz']))]),
    Case([g.str(100000)], large: true),
    Case(['abcdefghijklmnopqrstuvwxyz' + 'z' * 99974], large: true),
    Case(['a' * 100000], large: true),
  ],
);
