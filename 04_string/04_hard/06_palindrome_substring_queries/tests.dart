import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= |s| <= 10^5, 1 <= queries.length <= 10^5, 0 <= left <= right < |s|,
// lowercase letters a-z.

List<List<int>> _queries(Gen g, int n, int q) => [
      for (var i = 0; i < q; i++)
        (() {
          final a = g.integer(0, n - 1), b = g.integer(0, n - 1);
          return a <= b ? [a, b] : [b, a];
        })(),
    ];

/// Mostly symmetric queries (left + right == n - 1): long palindromes when s is a palindrome.
List<List<int>> _centred(Gen g, int n, int q) => [
      for (var i = 0; i < q; i++)
        (() {
          final l = g.integer(0, (n - 1) ~/ 2);
          return [l, g.coin(0.8) ? n - 1 - l : g.integer(l, n - 1)];
        })(),
    ];

String _palindrome(Gen g, int n, String alphabet) {
  final half = g.str((n + 1) ~/ 2, alphabet);
  final rev = half.split('').reversed.join();
  return half + (n.isEven ? rev : rev.substring(1));
}

final suite = Suite(
  seed: 40406,
  cases: (g) => [
    Case(['abaaabaaaba', <List<int>>[[0, 10], [5, 8], [2, 5], [5, 9]]]),
    Case(['abdcaaa', <List<int>>[[0, 1], [2, 2], [4, 6]]]),
    Case(['a', <List<int>>[[0, 0]]]),
    Case(['ab', <List<int>>[[0, 0], [1, 1], [0, 1]]]),
    Case(['aa', <List<int>>[[0, 1], [0, 0]]]),
    Case(['racecar', <List<int>>[[0, 6], [1, 5], [2, 4], [0, 5], [3, 3], [1, 6]]]),
    Case(['abba', <List<int>>[[0, 3], [1, 2], [0, 2], [0, 3]]]),
    for (var i = 0; i < 15; i++)
      (() {
        final n = g.integer(1, 15);
        return Case([g.str(n, 'ab'), _queries(g, n, g.integer(1, 20))]);
      })(),
    for (var i = 0; i < 8; i++)
      (() {
        final n = g.integer(1, 30);
        return Case([_palindrome(g, n, 'abc'), _centred(g, n, g.integer(1, 20))]);
      })(),
    for (var i = 0; i < 7; i++)
      (() {
        final n = g.integer(1, 40);
        return Case([g.str(n), _queries(g, n, g.integer(1, 20))]);
      })(),
    Case(['a' * 100000, _queries(g, 100000, 100000)], large: true),
    Case([_palindrome(g, 100000, 'ab'), _centred(g, 100000, 100000)], large: true),
    Case([_palindrome(g, 99999, 'abc'), _centred(g, 99999, 100000)], large: true),
    Case([g.str(100000, 'ab'), _queries(g, 100000, 100000)], large: true),
  ],
);
