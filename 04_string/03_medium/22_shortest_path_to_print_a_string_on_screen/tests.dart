import 'package:dsa_practice/testing.dart';

// Grid (GfG): rows "abcde", "fghij", "klmno", "pqrst", "uvwxy", "z" (z alone under u).
// Constraints (GfG practice, assumed): 1 <= |s| <= 1e5, lowercase a-z.
final suite = Suite(
  seed: 40322,
  cases: (g) => [
    Case(['abc']),
    Case(['a']),
    Case(['z']),
    Case(['zz']),
    Case(['yz']),
    Case(['zy']),
    Case(['ez']),
    Case(['ze']),
    Case(['aaaa']),
    Case(['geeksforgeeks']),
    Case(['abcdefghijklmnopqrstuvwxyz']),
    Case(['zyxwvutsrqponmlkjihgfedcba']),
    for (var i = 0; i < 15; i++) Case([g.str(g.integer(1, 20))]),
    for (var i = 0; i < 10; i++) Case([g.str(g.integer(1, 12), 'aeyzu')]),
    Case([g.str(100000)], large: true),
    Case([g.str(100000, 'ez')], large: true),
    Case(['a' * 100000], large: true),
  ],
);
