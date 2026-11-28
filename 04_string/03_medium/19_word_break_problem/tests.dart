import 'package:dsa_practice/testing.dart';

// Constraints (GfG "Word Break"): 1 <= |s| <= 3000, 1 <= dictionary.length <= 1000,
// 1 <= |dictionary[i]| <= 100, lowercase a-z.

/// A string built by concatenating random dictionary words, optionally with one letter changed.
Case _built(Gen g, List<String> dict, int maxLen, {bool corrupt = false, bool large = false}) {
  final sb = StringBuffer();
  while (true) {
    final w = g.pick(dict);
    if (sb.length + w.length > maxLen) break;
    sb.write(w);
  }
  if (sb.isEmpty) sb.write(dict.first);
  var s = sb.toString();
  if (corrupt) {
    final p = g.integer(0, s.length - 1);
    s = s.substring(0, p) + g.str(1) + s.substring(p + 1);
  }
  return Case([s, dict], large: large);
}

List<String> _dict(Gen g, int count, int minLen, int maxLen, [String alphabet = 'abcdefghijklmnopqrstuvwxyz']) =>
    {for (var i = 0; i < count; i++) g.str(g.integer(minLen, maxLen), alphabet)}.toList();

final suite = Suite(
  seed: 40319,
  cases: (g) => [
    Case(['ilike', <String>['i', 'like', 'gfg']]),
    Case(['ilikegfg', <String>['i', 'like', 'man', 'india', 'gfg']]),
    Case(['ilikemangoes', <String>['i', 'like', 'man', 'india', 'gfg']]),
    Case(['a', <String>['a']]),
    Case(['a', <String>['b']]),
    Case(['aaaa', <String>['aa']]),
    Case(['aaaaa', <String>['aa']]),
    Case(['aaaaa', <String>['aa', 'aaa']]),
    Case(['abc', <String>['abcd']]),
    Case(['catsandog', <String>['cats', 'dog', 'sand', 'and', 'cat']]),
    Case(['applepenapple', <String>['apple', 'pen']]),
    Case(['abab', <String>['ab', 'ab']]),
    Case(['aaaaaaaaaaaaaaaaaaab', <String>['a', 'aa', 'aaa', 'aaaa']]),
    for (var i = 0; i < 12; i++) _built(g, _dict(g, g.integer(1, 5), 1, 4, 'ab'), g.integer(1, 15)),
    for (var i = 0; i < 12; i++) Case([g.str(g.integer(1, 15), 'ab'), _dict(g, g.integer(1, 6), 1, 4, 'ab')]),
    for (var i = 0; i < 8; i++) _built(g, _dict(g, g.integer(1, 6), 1, 5, 'abc'), g.integer(1, 18), corrupt: true),
    // Large: concatenation of random words (true), the same with one letter changed (usually false),
    // and a long run of 'a's broken early by a 'b' with dictionary a, aa, ..., a^100 (false).
    _built(g, _dict(g, 1000, 1, 100), 3000, large: true),
    _built(g, _dict(g, 1000, 1, 10, 'ab'), 3000, corrupt: true, large: true),
    Case([
      '${'a' * 60}b${'a' * 2939}',
      [for (var k = 1; k <= 100; k++) 'a' * k, ..._dict(g, 900, 2, 100, 'bc').where((w) => w.contains('c'))],
    ], large: true),
  ],
);
