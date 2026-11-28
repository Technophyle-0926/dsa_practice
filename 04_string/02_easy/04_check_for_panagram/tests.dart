import 'package:dsa_practice/testing.dart';

// Constraints: 1 <= |s| <= 10^5, s consists of English letters (either case) and spaces.
const _letters = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
const _chars = '${_letters}    ';

String _pangram(Gen g, int extra) {
  final cs = [
    for (var i = 0; i < 26; i++) g.coin() ? String.fromCharCode(97 + i) : String.fromCharCode(65 + i),
    for (var i = 0; i < extra; i++) g.pick(_chars.split('')),
  ]..shuffle(g.r);
  return cs.join();
}

String _missing(Gen g, int n) {
  final skip = g.integer(0, 25);
  final alpha = [
    for (var i = 0; i < 26; i++)
      if (i != skip) ...[String.fromCharCode(97 + i), String.fromCharCode(65 + i)],
    ' ',
  ];
  return [for (var i = 0; i < n; i++) g.pick(alpha)].join();
}

final suite = Suite(
  seed: 40204,
  cases: (g) => [
    Case(['The quick brown fox jumps over the lazy dog']),
    Case(['The quick brown fox jumps over the dog']),
    Case(['a']),
    Case([' ']),
    Case(['abcdefghijklmnopqrstuvwxyz']),
    Case(['ABCDEFGHIJKLMNOPQRSTUVWXYZ']),
    Case(['abcdefghijklmnopqrstuvwxy']),
    Case(['bcdefghijklmnopqrstuvwxyz']),
    Case(['aBcDeFgHiJkLmNoPqRsTuVwXyZ']),
    Case(['abcdefghijklm NOPQRSTUVWXYZ']),
    Case(['zzzzzzzzzzzzzzzzzzzzzzzzzzzzzz']),
    for (var i = 0; i < 12; i++) Case([_pangram(g, g.integer(0, 30))]),
    for (var i = 0; i < 12; i++) Case([_missing(g, g.integer(1, 80))]),
    for (var i = 0; i < 8; i++) Case([g.str(g.integer(1, 120), _chars)]),
    Case([g.str(100000, _chars)], large: true),
    Case([_missing(g, 100000)], large: true),
    Case(['a' * 100000], large: true),
  ],
);
