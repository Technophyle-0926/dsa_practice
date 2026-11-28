import 'package:dsa_practice/testing.dart';

// Constraints (GfG article): 1 <= |str| <= 10^6, lowercase a-z, k >= 1.
const _abc = 'abcdefghijklmnopqrstuvwxyz';

/// [n] chars: letters from the first (26 - u) letters, plus the last u letters inserted once each.
String _withUniques(Gen g, int n, int u) {
  final pool = _abc.substring(0, 26 - u);
  final chars = g.str(n - u, pool).split('');
  for (var i = 0; i < u; i++) {
    chars.insert(g.integer(0, chars.length), _abc[26 - u + i]);
  }
  return chars.join();
}

final suite = Suite(
  seed: 40304,
  cases: (g) => [
    Case(['geeksforgeeks', 3]),
    Case(['geeksforgeeks', 2]),
    Case(['geeksforgeeks', 4]),
    Case(['geeksforgeeks', 1]),
    Case(['a', 1]),
    Case(['a', 2]),
    Case(['aa', 1]),
    Case(['aaaaaa', 1]),
    Case(['abc', 3]),
    Case(['abc', 4]),
    Case(['abcabc', 1]),
    Case(['abacabad', 2]),
    Case(['zyxwvutsrqponmlkjihgfedcba', 26]),
    Case(['zyxwvutsrqponmlkjihgfedcba', 13]),
    for (var i = 0; i < 30; i++)
      Case([g.str(g.integer(1, 30), _abc.substring(0, g.pick([3, 6, 12, 26]))), g.integer(1, 6)]),
    Case([_withUniques(g, 1000000, 10), 7], large: true),
    Case([_withUniques(g, 1000000, 10), 11], large: true),
    Case([_withUniques(g, 1000000, 25), 25], large: true),
  ],
);
