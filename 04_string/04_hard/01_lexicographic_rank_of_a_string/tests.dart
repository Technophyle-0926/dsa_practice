import 'package:dsa_practice/testing.dart';

// Constraints: 1 <= |s| <= 20, distinct lowercase letters. 20! < 2^63, so the rank is returned
// exactly (no modulo).
String _distinct(Gen g, int n) => String.fromCharCodes(g.distinctInts(n, 97, 122));

final suite = Suite(
  seed: 40401,
  cases: (g) => [
    Case(['acb']),
    Case(['string']),
    Case(['cba']),
    Case(['a']),
    Case(['ab']),
    Case(['ba']),
    Case(['abcdefgh']),
    Case(['hgfedcba']),
    Case(['zyx']),
    Case(['azby']),
    for (var i = 0; i < 30; i++) Case([_distinct(g, g.integer(1, 8))]),
    Case(['tsrqponmlkjihgfedcba'], large: true),
    Case(['zyxwvutsrqponmlkjihg'], large: true),
    Case([_distinct(g, 20)], large: true),
    Case([_distinct(g, 20)], large: true),
  ],
);
