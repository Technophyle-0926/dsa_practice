import 'package:dsa_practice/testing.dart';

// Constraints (GfG "Split the string"): 1 <= |s| <= 1000, lowercase a-z.
final suite = Suite(
  seed: 40318,
  cases: (g) => [
    Case(['geeksforgeeks']),
    Case(['aaabb']),
    Case(['a']),
    Case(['ab']),
    Case(['abc']),
    Case(['abcd']),
    Case(['aaaa']),
    Case(['aaaaaaaaa']),
    Case(['aaaaaaaaaa']),
    Case(['aabb']),
    Case(['abab']),
    Case(['aaab']),
    Case(['aaaab']),
    Case(['abaab']),
    for (var i = 0; i < 20; i++) Case([g.str(g.integer(1, 12), 'ab')]),
    for (var i = 0; i < 8; i++) Case([g.str(g.integer(1, 9), 'a') + g.str(g.integer(0, 2), 'b')]),
    for (var i = 0; i < 8; i++) Case([g.str(g.integer(1, 15))]),
    Case([g.str(1000)], large: true),
    Case(['a' * 1000], large: true),
    Case([g.str(1000, 'ab')], large: true),
  ],
);
