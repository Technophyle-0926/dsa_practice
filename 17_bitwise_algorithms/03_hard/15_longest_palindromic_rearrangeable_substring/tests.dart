import 'package:dsa_practice/testing.dart';

// GfG constraints: 1 <= |s| <= 10^5, lowercase a-z only. Expected O(|s| * 26).
final suite = Suite(
  seed: 170315,
  memoryLimitMb: 512,
  cases: (g) => [
    Case(['aabe']),
    Case(['adbabd']),
    Case(['a']),
    Case(['ab']),
    Case(['aa']),
    Case(['abc']),
    Case(['aaaa']),
    Case(['abcdefghijklmnopqrstuvwxyz']),
    Case(['abab']),
    Case(['zyzzyx']),
    for (var i = 0; i < 15; i++) Case([g.str(g.integer(1, 12), 'abc')]),
    for (var i = 0; i < 10; i++) Case([g.str(g.integer(1, 60), 'abcde')]),
    for (var i = 0; i < 10; i++) Case([g.str(g.integer(1, 200))]),
    Case([g.str(100000)], large: true),
    Case([g.str(100000, 'abcdefgh')], large: true),
    Case(['abcdefghijklmnopqrstuvwxyz' * 3846 + 'abcd'], large: true),
    Case([g.str(100000, 'ab')], large: true),
  ],
);
