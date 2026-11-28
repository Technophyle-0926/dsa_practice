import 'package:dsa_practice/testing.dart';

String _sentence(Gen g, int maxLen, int maxWord) {
  final b = StringBuffer(g.str(g.integer(1, maxWord)));
  while (true) {
    final w = g.str(g.integer(1, maxWord));
    if (b.length + 1 + w.length > maxLen) break;
    b
      ..write(' ')
      ..write(w);
  }
  return b.toString();
}

// Constraints: 1 <= |s| <= 1e5, lowercase a-z words separated by single spaces, no leading/trailing space.
final suite = Suite(
  seed: 40202,
  cases: (g) => [
    Case(['i got intern at geeksforgeeks']),
    Case(['here comes the garden']),
    Case(['a']),
    Case(['hello']),
    Case(['a b c d']),
    Case(['ab cd']),
    Case(['x yz']),
    for (var i = 0; i < 30; i++) Case([_sentence(g, g.integer(1, 40), 6)]),
    Case([_sentence(g, 100000, 10)], large: true),
    Case([_sentence(g, 100000, 1)], large: true),
    Case([_sentence(g, 100000, 2000)], large: true),
  ],
);
