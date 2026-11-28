import 'package:dsa_practice/testing.dart';

// Constraints (GfG): s is a valid encoding of lowercase letters, digits and brackets; 1 <= k <= 100 (may have
// several digits); decoded length <= 10^5. Letters may also appear outside brackets.

/// A random valid encoding whose decoded length is at most [budget] (>= 1). Returns (text, decoded length).
(String, int) _enc(Gen g, int budget, int depth, String alphabet) {
  final sb = StringBuffer();
  var len = 0;
  final parts = g.integer(1, 4);
  for (var p = 0; p < parts && len < budget; p++) {
    final room = budget - len;
    if (depth > 0 && g.coin(0.6)) {
      final k = g.integer(1, room < 12 ? room : 12);
      final (inner, innerLen) = _enc(g, room ~/ k, depth - 1, alphabet);
      sb.write('$k[$inner]');
      len += k * innerLen;
    } else {
      final w = g.str(g.integer(1, room < 4 ? room : 4), alphabet);
      sb.write(w);
      len += w.length;
    }
  }
  return (sb.toString(), len);
}

String _random(Gen g, int budget, int depth, [String alphabet = 'abcdefghijklmnopqrstuvwxyz']) =>
    _enc(g, budget, depth, alphabet).$1;

final suite = Suite(
  seed: 40411,
  cases: (g) => [
    Case(['3[b2[ca]]']),
    Case(['3[ab]']),
    Case(['1[b]']),
    Case(['a']),
    Case(['abc']),
    Case(['10[a]']),
    Case(['100[z]']),
    Case(['2[a]3[bc]']),
    Case(['ab2[c]d']),
    Case(['3[a2[c]]']),
    Case(['2[abc]3[cd]ef']),
    Case(['1[1[1[x]]]']),
    Case(['2[2[2[ab]c]]d']),
    Case(['12[xy]']),
    for (var i = 0; i < 20; i++) Case([_random(g, g.integer(1, 40), g.integer(1, 3), 'abc')]),
    for (var i = 0; i < 10; i++) Case([_random(g, g.integer(1, 200), g.integer(1, 4))]),
    Case([_random(g, 100000, 6)], large: true),
    Case(['${'2[' * 15}abc${']' * 15}'], large: true),
    Case([List.generate(5000, (i) => '${g.integer(1, 9)}[${g.str(g.integer(1, 2))}]${g.str(2)}').join()], large: true),
    Case(['${'1[a' * 2000}${']' * 2000}'], large: true),
    Case(['100[100[9[b]]]${g.str(10000)}'], large: true),
  ],
);
