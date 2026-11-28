import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= n, m <= 6, 1 <= |word| <= 15; letters: lowercase a-z here (examples uppercase).

List<List<String>> _grid(Gen g, int n, int m, String alphabet) => [
      for (var i = 0; i < n; i++) [for (var j = 0; j < m; j++) g.str(1, alphabet)],
    ];

List<List<String>> _rows(List<String> rows) => [for (final r in rows) r.split('')];

/// A word read along a random self-avoiding walk in the grid (so it is present).
String _walk(Gen g, List<List<String>> grid, int len) {
  final n = grid.length, m = grid[0].length;
  var r = g.integer(0, n - 1), c = g.integer(0, m - 1);
  final used = {r * m + c};
  final sb = StringBuffer(grid[r][c]);
  while (sb.length < len) {
    final next = [
      for (final d in const [[0, 1], [0, -1], [1, 0], [-1, 0]])
        if (r + d[0] >= 0 && r + d[0] < n && c + d[1] >= 0 && c + d[1] < m && !used.contains((r + d[0]) * m + c + d[1]))
          [r + d[0], c + d[1]],
    ];
    if (next.isEmpty) break;
    final p = g.pick(next);
    r = p[0];
    c = p[1];
    used.add(r * m + c);
    sb.write(grid[r][c]);
  }
  return sb.toString();
}

final suite = Suite(
  seed: 40408,
  cases: (g) => [
    Case([_rows(['TEE', 'SGK', 'TEL']), 'GEEK']),
    Case([_rows(['TEU', 'SGK', 'TEL']), 'GEEK']),
    Case([_rows(['a']), 'a']),
    Case([_rows(['a']), 'b']),
    Case([_rows(['a']), 'aa']),
    Case([_rows(['ab']), 'aba']),
    Case([_rows(['aa', 'aa']), 'aaaa']),
    Case([_rows(['aa', 'aa']), 'aaaaa']),
    Case([_rows(['abc', 'def', 'ghi']), 'aei']),
    Case([_rows(['abc', 'def', 'ghi']), 'abcfedghi']),
    Case([_rows(['abce', 'sfcs', 'adee']), 'abcced']),
    Case([_rows(['abce', 'sfcs', 'adee']), 'see']),
    Case([_rows(['abce', 'sfcs', 'adee']), 'abcb']),
    for (var i = 0; i < 12; i++)
      Case([_grid(g, g.integer(1, 4), g.integer(1, 4), 'ab'), g.str(g.integer(1, 8), 'ab')]),
    for (var i = 0; i < 12; i++)
      (() {
        final grid = _grid(g, g.integer(1, 4), g.integer(1, 4), 'abc');
        return Case([grid, _walk(g, grid, g.integer(1, 10))]);
      })(),
    for (var i = 0; i < 6; i++)
      Case([_grid(g, g.integer(1, 4), g.integer(1, 4), 'abcdefghijklmnopqrstuvwxyz'), g.str(g.integer(1, 4), 'abcde')]),
    Case([_grid(g, 6, 6, 'a'), '${'a' * 13}b'], large: true),
    Case([_grid(g, 6, 6, 'ab'), g.str(15, 'ab')], large: true),
    Case([_grid(g, 6, 6, 'a'), 'a' * 15], large: true),
    (() {
      final grid = _grid(g, 6, 6, 'ab');
      return Case([grid, _walk(g, grid, 15)], large: true);
    })(),
  ],
);
