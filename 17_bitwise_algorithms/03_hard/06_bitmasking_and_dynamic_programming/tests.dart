import 'package:dsa_practice/testing.dart';

// Constraints chosen (article gives none): 1 <= rows, cols <= 20, exactly one 'o', 0 <= houses <= 10.
// No return to the start is needed; 0 when there are no houses; -1 if some house is unreachable.

List<List<String>> _parse(List<String> rows) => <List<String>>[for (final r in rows) r.split('')];

List<List<String>> _random(Gen g, int rows, int cols, int houses, double blocked) {
  final grid = <List<String>>[
    for (var i = 0; i < rows; i++) <String>[for (var j = 0; j < cols; j++) g.coin(blocked) ? 'x' : '.'],
  ];
  final cells = g.permutation(rows * cols);
  for (var k = 0; k <= houses; k++) {
    grid[cells[k] ~/ cols][cells[k] % cols] = k == 0 ? 'o' : '*';
  }
  return grid;
}

final suite = Suite(
  seed: 170306,
  cases: (g) => [
    Case([
      _parse(['.......', '.o...*.', '.......', '.*...*.', '.......'])
    ]),
    Case([
      _parse(['*.x*', '.ox.', '..x.', '....'])
    ]),
    Case([_parse(['o'])]),
    Case([_parse(['o*'])]),
    Case([_parse(['*o*'])]),
    Case([_parse(['ox*'])]),
    Case([_parse(['o..', 'xxx', '..*'])]),
    Case([_parse(['o.*', 'x.x', '*.*'])]),
    Case([_parse(['o', '.', '*', 'x', '*'])]),
    Case([_parse(['....', '.o..', '....'])]),
    Case([_parse(['*.*.*', '.....', '*.o.*', '.....', '*.*.*'])]),
    Case([_parse(['o*.', '**.', '...'])]),
    Case([_parse(['o.x*', '..x.', 'xxx.', '*...'])]),
    for (var i = 0; i < 30; i++)
      (() {
        final r = g.integer(1, 7), c = g.integer(1, 7);
        final h = g.integer(0, r * c - 1 < 6 ? r * c - 1 : 6);
        return Case([_random(g, r, c, h, g.pick([0.0, 0.15, 0.3]))]);
      })(),
    Case([_random(g, 20, 20, 10, 0.0)], large: true),
    Case([_random(g, 20, 20, 10, 0.25)], large: true),
    Case([
      (() {
        final grid = _random(g, 20, 20, 10, 0.1);
        for (var j = 0; j < 20; j++) {
          if (grid[10][j] == '.') grid[10][j] = 'x';
        }
        return grid;
      })()
    ], large: true),
  ],
);
