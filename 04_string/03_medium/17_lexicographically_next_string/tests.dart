import 'package:dsa_practice/testing.dart';

// Constraints (article only, assumed): 1 <= |s| <= 1e5, lowercase a-z.
// Rule from the examples: trailing 'z's are dropped and the last non-'z' letter is incremented;
// if every letter is 'z', 'a' is appended.
final suite = Suite(
  seed: 40317,
  cases: (g) => [
    Case(['geeks']),
    Case(['raavz']),
    Case(['zzz']),
    Case(['a']),
    Case(['z']),
    Case(['y']),
    Case(['az']),
    Case(['azz']),
    Case(['za']),
    Case(['zza']),
    Case(['abcdefghijklmnopqrstuvwxyz']),
    Case(['yzzzz']),
    for (var i = 0; i < 12; i++) Case([g.str(g.integer(1, 10))]),
    for (var i = 0; i < 12; i++) Case([g.str(g.integer(1, 8), 'xyz')]),
    for (var i = 0; i < 6; i++) Case([g.str(g.integer(1, 6)) + 'z' * g.integer(1, 5)]),
    Case([g.str(100000)], large: true),
    Case(['z' * 100000], large: true),
    Case([g.str(50000) + 'z' * 50000], large: true),
  ],
);
