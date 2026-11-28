import 'package:dsa_practice/testing.dart';

// Constraints (GfG practice): 1 <= |s| <= 9, uppercase A-Z. Cases use |s| <= 8 so generate-all-then-dedupe
// solutions (n! strings even when many repeat) stay within the time limit.
// Distinct permutations only, sorted ascending ("AAA" -> ["AAA"]).

String _shuffled(Gen g, String letters) => (letters.split('')..shuffle(g.r)).join();

final suite = Suite(
  seed: 40313,
  cases: (g) => [
    Case(['ABC']),
    Case(['XY']),
    Case(['AAA']),
    Case(['A']),
    Case(['BA']),
    Case(['CBA']),
    Case(['AAB']),
    Case(['ABA']),
    Case(['ZZYY']),
    Case(['DCBA']),
    for (var i = 0; i < 20; i++) Case([_shuffled(g, 'ABCDEFGHIJKLMNOPQRSTUVWXYZ').substring(0, g.integer(1, 6))]),
    for (var i = 0; i < 6; i++) Case([g.str(g.integer(2, 6), 'ABC')]),
    Case(['AAAAAAAA']),
    Case(['ABABABAB']),
    Case([_shuffled(g, 'ABCDEFGH')], large: true),
    Case([_shuffled(g, 'QWERTYUI')], large: true),
    Case([_shuffled(g, 'AABCDEFG')], large: true),
    Case([_shuffled(g, 'AAABBBCC')], large: true),
  ],
);
