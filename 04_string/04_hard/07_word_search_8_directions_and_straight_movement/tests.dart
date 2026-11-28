import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= n, m <= 50, 1 <= |word| <= 20 (word may be longer than the grid's sides);
// letters: lowercase a-z (examples also use uppercase). Answer: distinct start cells, sorted.

List<List<String>> _grid(Gen g, int n, int m, String alphabet) => [
      for (var i = 0; i < n; i++) [for (var j = 0; j < m; j++) g.str(1, alphabet)],
    ];

List<List<String>> _rows(List<String> rows) => [for (final r in rows) r.split('')];

final suite = Suite(
  seed: 40407,
  cases: (g) => [
    Case([_rows(['GEEKSFORGEEKS', 'GEEKSQUIZGEEK', 'IDEQAPRACTICE']), 'GEEKS']),
    Case([_rows(['abab', 'abeb', 'ebeb']), 'abe']),
    Case([_rows(['a']), 'a']),
    Case([_rows(['a']), 'b']),
    Case([_rows(['a']), 'aa']),
    Case([_rows(['aaa', 'aaa', 'aaa']), 'a']),
    Case([_rows(['aaa', 'aaa', 'aaa']), 'aaa']),
    Case([_rows(['aba', 'bab', 'aba']), 'aba']),
    Case([_rows(['abc', 'def', 'ghi']), 'abcd']),
    Case([_rows(['abc', 'def', 'ghi']), 'ihg']),
    Case([_rows(['abc', 'def', 'ghi']), 'aei']),
    Case([_rows(['abc', 'def', 'ghi']), 'gec']),
    Case([_rows(['abc', 'def', 'ghi']), 'abe']),
    Case([_rows(['abcde']), 'edc']),
    Case([_rows(['a', 'b', 'c', 'd']), 'dcb']),
    for (var i = 0; i < 15; i++)
      Case([_grid(g, g.integer(1, 6), g.integer(1, 6), 'ab'), g.str(g.integer(1, 4), 'ab')]),
    for (var i = 0; i < 10; i++)
      Case([_grid(g, g.integer(1, 10), g.integer(1, 10), 'abc'), g.str(g.integer(1, 6), 'abc')]),
    for (var i = 0; i < 5; i++)
      Case([_grid(g, g.integer(1, 12), g.integer(1, 12), 'abcdefghijklmnopqrstuvwxyz'), g.str(g.integer(1, 3), 'abcde')]),
    Case([_grid(g, 50, 50, 'a'), 'a' * 20], large: true),
    Case([_grid(g, 50, 50, 'a'), '${'a' * 19}b'], large: true),
    Case([_grid(g, 50, 50, 'ab'), g.str(20, 'ab')], large: true),
    Case([_grid(g, 50, 50, 'abcdefghijklmnopqrstuvwxyz'), 'ab'], large: true),
  ],
);
