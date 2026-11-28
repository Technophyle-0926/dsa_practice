import 'package:dsa_practice/testing.dart';

const _all = '0123456789abcdefghijklmnopqrstuvwxyz';

// Constraints: 1 <= |s| <= 1e5, digits and lowercase a-z.
final suite = Suite(
  seed: 40201,
  cases: (g) => [
    Case(['01010101010']),
    Case(['1' * 70]),
    Case(['10' * 40]),
    Case(['geeks101']),
    Case(['0']),
    Case(['1']),
    Case(['2']),
    Case(['a']),
    Case(['0000']),
    Case(['1111']),
    Case(['101012']),
    Case(['210101']),
    Case(['1o1']),
    for (var i = 0; i < 30; i++)
      () {
        final s = g.str(g.integer(1, 30), '01');
        if (i % 2 == 0) return Case([s]);
        final p = g.integer(0, s.length - 1);
        return Case([s.substring(0, p) + g.str(1, '23456789ab') + s.substring(p + 1)]);
      }(),
    Case([g.str(100000, '01')], large: true),
    Case(['${g.str(99999, '01')}2'], large: true),
    Case([g.str(100000, _all)], large: true),
  ],
);
