import 'package:dsa_practice/testing.dart';

// Constraints: 1 <= |s| <= 10^5, lowercase English letters.
const _az = 'abcdefghijklmnopqrstuvwxyz';

// Every letter of [pool] appears twice (shuffled), then [unique] is inserted at a random spot.
String _pairsWith(Gen g, String pool, int pairs, String unique) {
  final cs = [for (var i = 0; i < pairs; i++) ...() { final c = g.str(1, pool); return [c, c]; }()]..shuffle(g.r);
  if (unique.isNotEmpty) cs.insert(g.integer(0, cs.length), unique);
  return cs.join();
}

final suite = Suite(
  seed: 40302,
  cases: (g) => [
    Case(['geeksforgeeks']),
    Case(['racecar']),
    Case(['aabbccc']),
    Case(['a']),
    Case(['aa']),
    Case(['ab']),
    Case(['aab']),
    Case(['abab']),
    Case(['abcabcd']),
    Case(['zzzzzy']),
    for (var i = 0; i < 10; i++) Case([_pairsWith(g, 'abcdefghijklmnopqrstuvwxy', g.integer(0, 15), g.coin() ? 'z' : '')]),
    for (var i = 0; i < 20; i++) Case([g.str(g.integer(1, 40), g.pick(['ab', 'abcde', _az]))]),
    Case([g.str(100000)], large: true),
    Case([_pairsWith(g, 'abcdefghijklmnopqrstuvwxy', 49999, 'z')], large: true),
    Case(['a' * 50000 + 'b' * 49999 + 'c'], large: true),
  ],
);
