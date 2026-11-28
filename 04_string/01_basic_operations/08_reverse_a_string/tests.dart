import 'package:dsa_practice/testing.dart';

const _alnum = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';

// Constraints: 1 <= |s| <= 1e6, English letters and digits.
final suite = Suite(
  seed: 40108,
  cases: (g) => [
    Case(['GeeksforGeeks']),
    Case(['abdcfe']),
    Case(['a']),
    Case(['ab']),
    Case(['aaaa']),
    Case(['racecar']),
    Case(['abc123XYZ']),
    for (var i = 0; i < 25; i++) Case([g.str(g.integer(1, 50), _alnum)]),
    Case([g.str(1000000, _alnum)], large: true),
    Case([g.str(999999)], large: true),
  ],
);
