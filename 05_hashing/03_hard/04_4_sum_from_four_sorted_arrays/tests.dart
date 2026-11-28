import 'package:dsa_practice/testing.dart';

// Constraints (no GfG practice page; assumed): 1 <= n <= 500, each array sorted with distinct
// values in [1, 10^4], 4 <= x <= 4 * 10^4.

List<int> _arr(Gen g, int n, int m) => g.distinctInts(n, 1, m)..sort();

Case _case(Gen g, int n, int m, {bool large = false}) {
  final a = [for (var t = 0; t < 4; t++) _arr(g, n, m)];
  final x = a.fold<int>(0, (s, l) => s + l[g.integer(0, n - 1)]);
  return Case([a[0], a[1], a[2], a[3], n, g.coin(0.1) ? g.integer(4, 4 * m) : x], large: large);
}

final suite = Suite(
  seed: 50304,
  cases: (g) => [
    Case([<int>[1, 4, 5, 6], <int>[2, 3, 7, 8], <int>[1, 4, 6, 10], <int>[2, 4, 7, 8], 4, 30]),
    Case([<int>[1, 4, 5, 6], <int>[2, 3, 7, 8], <int>[1, 4, 6, 10], <int>[2, 4, 7, 8], 4, 25]),
    Case([<int>[1], <int>[1], <int>[1], <int>[1], 1, 4]),
    Case([<int>[1], <int>[2], <int>[3], <int>[4], 1, 9]),
    Case([<int>[1, 2], <int>[1, 2], <int>[1, 2], <int>[1, 2], 2, 6]),
    Case([<int>[1, 2], <int>[1, 2], <int>[1, 2], <int>[1, 2], 2, 100]),
    Case([<int>[1, 2, 3], <int>[4, 5, 6], <int>[7, 8, 9], <int>[10, 11, 12], 3, 3]),
    Case([<int>[10000], <int>[10000], <int>[10000], <int>[10000], 1, 40000]),
    for (var i = 0; i < 15; i++) _case(g, g.integer(1, 6), g.integer(6, 15)),
    for (var i = 0; i < 15; i++) _case(g, g.integer(5, 30), g.pick([40, 100, 10000])),
    _case(g, 500, 10000, large: true),
    _case(g, 500, 1000, large: true),
    Case([
      [for (var i = 1; i <= 500; i++) i],
      [for (var i = 1; i <= 500; i++) i],
      [for (var i = 1; i <= 500; i++) i],
      [for (var i = 1; i <= 500; i++) i],
      500,
      1002
    ], large: true),
  ],
);
