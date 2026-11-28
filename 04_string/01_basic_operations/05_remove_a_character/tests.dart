import 'package:dsa_practice/testing.dart';

// Constraints: 1 <= |s| <= 1e5, lowercase a-z; 0 <= pos < |s|.
final suite = Suite(
  seed: 40105,
  cases: (g) => [
    Case(['abcde', 1]),
    Case(['a', 0]),
    Case(['abcde', 0]),
    Case(['abcde', 4]),
    Case(['aaaa', 2]),
    Case(['ab', 1]),
    for (var i = 0; i < 30; i++)
      () {
        final s = g.str(g.integer(1, 30), 'abcdef');
        return Case([s, g.integer(0, s.length - 1)]);
      }(),
    Case([g.str(100000), 50000], large: true),
    Case([g.str(100000), 0], large: true),
    Case([g.str(100000), 99999], large: true),
  ],
);
