import 'package:dsa_practice/testing.dart';

// Constraints (GfG Sort a String): 1 <= s.length <= 1e5, lowercase a-z.
final suite = Suite(
  seed: 120103,
  cases: (g) => [
    Case(['edcab']),
    Case(['xzy']),
    Case(['a']),
    Case(['zzzz']),
    Case(['abcdefghijklmnopqrstuvwxyz']),
    Case(['zyxwvutsrqponmlkjihgfedcba']),
    Case(['geeksforgeeks']),
    Case(['ba']),
    for (var i = 0; i < 15; i++) Case([g.str(g.integer(1, 40))]),
    for (var i = 0; i < 10; i++) Case([g.str(g.integer(1, 20), 'abc')]),
    Case([g.str(100000)], large: true),
    Case([g.str(100000, 'xyz')], large: true),
    Case([String.fromCharCodes(List<int>.generate(100000, (i) => 122 - i % 26))], large: true),
  ],
);
