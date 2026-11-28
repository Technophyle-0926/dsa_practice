import 'package:dsa_practice/testing.dart';

const _letters = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';

// Constraints: 0 <= |s| <= 1e5, English letters (both cases).
final suite = Suite(
  seed: 40101,
  cases: (g) => [
    Case(['abc']),
    Case(['GeeksforGeeks']),
    Case(['']),
    Case(['a']),
    Case(['zzzzzzzz']),
    Case(['AbCdEfGhIjKlMnOpQrStUvWxYz']),
    for (var i = 0; i < 25; i++) Case([g.str(g.integer(1, 60), _letters)]),
    Case([g.str(100000, _letters)], large: true),
    Case([g.str(99999)], large: true),
  ],
);
