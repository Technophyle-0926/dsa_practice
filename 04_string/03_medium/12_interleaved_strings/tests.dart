import 'package:dsa_practice/testing.dart';

// Constraints (GfG practice): 1 <= |s1|, |s2| <= 300, 1 <= |s3| <= 600; uppercase letters
// (small alphabets like "AB" so that many interleavings must be explored).

String _interleave(Gen g, String a, String b) {
  final sb = StringBuffer();
  var i = 0, j = 0;
  while (i < a.length || j < b.length) {
    if (j == b.length || (i < a.length && g.coin())) {
      sb.write(a[i++]);
    } else {
      sb.write(b[j++]);
    }
  }
  return sb.toString();
}

/// Swaps two different characters of [s] (keeps the letter counts, usually breaks the order).
String _swap(Gen g, String s) {
  final c = s.split('');
  for (var t = 0; t < 20; t++) {
    final i = g.integer(0, c.length - 1), j = g.integer(0, c.length - 1);
    if (c[i] != c[j]) {
      final x = c[i];
      c[i] = c[j];
      c[j] = x;
      break;
    }
  }
  return c.join();
}

List<Object?> _random(Gen g, int maxLen, String alphabet) {
  final a = g.str(g.integer(1, maxLen), alphabet), b = g.str(g.integer(1, maxLen), alphabet);
  final s3 = _interleave(g, a, b);
  return switch (g.integer(0, 5)) {
    0 || 1 => [a, b, s3],
    2 || 3 => [a, b, _swap(g, s3)],
    4 => [a, b, s3.substring(0, s3.length - 1)],
    _ => [a, b, s3 + g.str(1, alphabet)],
  };
}

final suite = Suite(
  seed: 40312,
  cases: (g) {
    final a1 = g.str(300, 'AB'), b1 = g.str(300, 'AB');
    final a2 = g.str(300, 'AAAAB'), b2 = g.str(300, 'AAAAB');
    final big2 = _interleave(g, a2, b2);
    return [
      Case(['AAB', 'AAC', 'AAAABC']),
      Case(['YX', 'X', 'XXY']),
      Case(['YX', 'X', 'YXX']),
      Case(['YX', 'X', 'XYX']),
      Case(['A', 'B', 'AB']),
      Case(['A', 'B', 'BA']),
      Case(['A', 'B', 'AA']),
      Case(['A', 'A', 'AA']),
      Case(['A', 'A', 'AAA']),
      Case(['A', 'A', 'A']),
      Case(['ABC', 'DEF', 'ADBECF']),
      Case(['ABC', 'DEF', 'ABCDEF']),
      Case(['ABC', 'DEF', 'ADBFCE']),
      Case(['XXY', 'XXZ', 'XXZXXY']),
      Case(['XY', 'WZ', 'WZXY']),
      Case(['AABCC', 'DBBCA', 'AADBBCBCAC']),
      Case(['AABCC', 'DBBCA', 'AADBBBACCC']),
      for (var i = 0; i < 30; i++) Case(_random(g, g.pick([3, 6, 8]), g.pick(['A', 'AB', 'ABC']))),
      Case([a1, b1, _interleave(g, a1, b1)], large: true),
      Case([a1, b1, _swap(g, _interleave(g, a1, b1))], large: true),
      Case([a2, b2, big2], large: true),
      Case(['A' * 300, 'A' * 299 + 'B', 'A' * 599 + 'C'], large: true),
    ];
  },
);
