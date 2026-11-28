import 'package:dsa_practice/testing.dart';

// Constraints (GfG "Minimum Swaps for Bracket Balancing"): 2 <= |s| <= 1e5, |s| even,
// exactly |s|/2 '[' and |s|/2 ']'.
String _shuffled(Gen g, int n) => (([for (var i = 0; i < n; i++) '['] + [for (var i = 0; i < n; i++) ']'])..shuffle(g.r)).join();

final suite = Suite(
  seed: 40320,
  cases: (g) => [
    Case(['[]][][']),
    Case(['[[][]]']),
    Case(['[]']),
    Case(['][']),
    Case(['][][']),
    Case(['[]][']),
    Case([']]][[[']),
    Case(['[[[]]]']),
    Case(['[][][]']),
    Case([']]]]][[[[[']),
    for (var i = 0; i < 30; i++) Case([_shuffled(g, g.integer(1, 6))]),
    Case([_shuffled(g, 50000)], large: true),
    Case(['${']' * 50000}${'[' * 50000}'], large: true),
    Case(['[]' * 50000], large: true),
  ],
);
