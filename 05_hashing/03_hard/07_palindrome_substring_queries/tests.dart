import 'package:dsa_practice/testing.dart';

// GfG constraints: 1 <= s.length <= 10^5, 1 <= queries.length <= 10^5, 0 <= left <= right < s.length;
// s is lowercase a-z.
List<List<int>> _queries(Gen g, int n, int q) => [
      for (var i = 0; i < q; i++)
        (() {
          final a = g.integer(0, n - 1), b = g.integer(0, n - 1);
          return a <= b ? [a, b] : [b, a];
        })(),
    ];

String _palindrome(Gen g, int n, String alphabet) {
  final half = g.str((n + 1) ~/ 2, alphabet);
  final rev = half.split('').reversed.join();
  return half + (n.isEven ? rev : rev.substring(1));
}

final suite = Suite(
  seed: 50307,
  cases: (g) => [
    Case(['abaaabaaaba', [<int>[0, 10], <int>[5, 8], <int>[2, 5], <int>[5, 9]]]),
    Case(['abdcaaa', [<int>[0, 1], <int>[2, 2], <int>[4, 6]]]),
    Case(['a', [<int>[0, 0]]]),
    Case(['ab', [<int>[0, 1], <int>[0, 0], <int>[1, 1]]]),
    Case(['aa', [<int>[0, 1]]]),
    Case(['abccba', [<int>[0, 5], <int>[1, 4], <int>[2, 3], <int>[0, 4], <int>[1, 5]]]),
    Case(['racecar', [<int>[0, 6], <int>[1, 5], <int>[0, 5], <int>[3, 3]]]),
    for (var i = 0; i < 20; i++)
      (() {
        final n = g.integer(1, 30);
        return Case([g.str(n, g.pick(['ab', 'abc', 'abcdefghijklmnopqrstuvwxyz'])), _queries(g, n, g.integer(1, 30))]);
      })(),
    for (var i = 0; i < 10; i++)
      (() {
        final n = g.integer(1, 30);
        final s = _palindrome(g, n, g.pick(['ab', 'abc']));
        return Case([
          s,
          [
            for (var k = 0; k < g.integer(1, 20); k++)
              (() {
                final l = g.integer(0, (n - 1) ~/ 2);
                return g.coin() ? [l, n - 1 - l] : (_queries(g, n, 1).first);
              })(),
          ],
        ]);
      })(),
    Case([g.str(100000, 'ab'), _queries(g, 100000, 100000)], large: true),
    (() {
      final s = _palindrome(g, 100000, 'ab');
      return Case([
        s,
        [
          for (var k = 0; k < 100000; k++)
            (() {
              final l = g.integer(0, 999);
              return g.coin(0.9) ? [l, 99999 - l] : [l, 99998 - l];
            })(),
        ],
      ], large: true);
    })(),
    Case(['a' * 100000, _queries(g, 100000, 100000)], large: true),
  ],
);
