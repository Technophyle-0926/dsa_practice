import 'package:dsa_practice/testing.dart';

// Constraints (no GfG practice page; standard): 1 <= |s| <= 10^5, lowercase letters a-z.

String _palindrome(Gen g, int half, String alphabet) {
  final h = g.str(half, alphabet);
  return h + h.split('').reversed.join();
}

String _shuffled(Gen g, String s) => (s.split('')..shuffle(g.r)).join();

final suite = Suite(
  seed: 50214,
  cases: (g) => [
    Case(['geeksforgeeks']),
    Case(['aabbc']),
    Case(['a']),
    Case(['ab']),
    Case(['aa']),
    Case(['abc']),
    Case(['aaaa']),
    Case(['aaabbb']),
    Case(['abcdefghijklmnopqrstuvwxyz']),
    Case(['zzzzzzzzzzzzzzzzzzzzzzzzzzzzzzz']),
    for (var i = 0; i < 12; i++) Case([g.str(g.integer(1, 12), 'abcd')]),
    for (var i = 0; i < 10; i++) Case([g.str(g.integer(1, 60))]),
    for (var i = 0; i < 6; i++) Case([_shuffled(g, _palindrome(g, g.integer(1, 20), 'abcdef'))]),
    for (var i = 0; i < 4; i++)
      Case([_shuffled(g, _palindrome(g, g.integer(1, 20), 'abcdef') + g.str(1, 'xyz'))]),
    Case([g.str(100000)], large: true),
    Case([_shuffled(g, _palindrome(g, 50000, 'abcdefghijklmnopqrstuvwxyz'))], large: true),
    Case(['a' * 99999 + 'b'], large: true),
  ],
);
