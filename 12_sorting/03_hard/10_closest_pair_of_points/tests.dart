import 'package:dsa_practice/testing.dart';

// GfG constraints (as remembered): 2 <= n <= 10^5, -10^6 <= x, y <= 10^6, points distinct.
// The answer is a double, compared rounded to 6 decimals.

/// [n] distinct points with x in [x0, x1] and y in [y0, y1].
List<List<int>> _points(Gen g, int n, int x0, int x1, int y0, int y1) {
  final seen = <int>{};
  final pts = <List<int>>[];
  while (pts.length < n) {
    final x = g.integer(x0, x1), y = g.integer(y0, y1);
    if (seen.add(x * 4000003 + y)) pts.add(<int>[x, y]);
  }
  return pts;
}

const _m = 1000000;

final suite = Suite(
  seed: 120310,
  cases: (g) => [
    Case([<List<int>>[<int>[-1, -2], <int>[0, 0], <int>[1, 2], <int>[2, 3]]]),
    Case([<List<int>>[<int>[-2, -2], <int>[1, 2], <int>[-1, 0], <int>[3, 3]]]),
    Case([<List<int>>[<int>[0, 0], <int>[3, 4]]]),
    Case([<List<int>>[<int>[-_m, -_m], <int>[_m, _m]]]),
    Case([<List<int>>[<int>[-_m, _m], <int>[_m, -_m], <int>[_m, _m]]]),
    Case([<List<int>>[<int>[0, 0], <int>[0, 1], <int>[0, 2], <int>[0, 3]]]),
    Case([<List<int>>[<int>[5, 0], <int>[1, 0], <int>[9, 0], <int>[2, 0]]]),
    Case([<List<int>>[<int>[0, 0], <int>[1, 1], <int>[2, 2], <int>[3, 3], <int>[10, 0]]]),
    Case([<List<int>>[<int>[0, 0], <int>[2, 0], <int>[1, 1], <int>[1, -1], <int>[1, 0]]]),
    Case([<List<int>>[<int>[-1, 5], <int>[1, 5], <int>[0, 100], <int>[0, -100]]]),
    for (var i = 0; i < 12; i++) Case([_points(g, g.integer(2, 8), -5, 5, -5, 5)]),
    for (var i = 0; i < 10; i++) Case([_points(g, g.integer(2, 60), -_m, _m, -_m, _m)]),
    for (var i = 0; i < 6; i++) Case([_points(g, g.integer(20, 300), -30, 30, -30, 30)]),
    for (var i = 0; i < 4; i++) Case([_points(g, g.integer(20, 300), -2, 2, -_m, _m)]),
    Case([_points(g, 100000, -_m, _m, -_m, _m)], large: true),
    Case([_points(g, 100000, -200, 200, -200, 200)], large: true),
    Case([_points(g, 100000, -1, 1, -_m, _m)], large: true),
    Case([_points(g, 100000, -_m, _m, -1, 1)], large: true),
  ],
);
