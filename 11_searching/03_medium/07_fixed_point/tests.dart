import 'package:dsa_practice/testing.dart';

// No GfG practice page; standard constraints used: 1 <= n <= 1e6, -1e9 <= arr[i] <= 1e9, distinct, ascending.

/// Distinct ascending array: arr[i] = i + d[i] with d non-decreasing (d starts at [start],
/// grows by 0..[step] with probability [p] at each index). Fixed points are where d[i] == 0.
List<int> _arr(Gen g, int n, int start, int step, double p) {
  final a = <int>[];
  var d = start;
  for (var i = 0; i < n; i++) {
    if (i > 0 && g.coin(p)) d += g.integer(1, step);
    a.add(i + d);
  }
  return a;
}

final suite = Suite(
  seed: 110307,
  cases: (g) => [
    Case([<int>[-10, -5, 0, 3, 7]]),
    Case([<int>[0, 2, 5, 8, 17]]),
    Case([<int>[-10, -5, 3, 4, 7, 9]]),
    Case([<int>[0]]),
    Case([<int>[5]]),
    Case([<int>[-1]]),
    Case([<int>[0, 1, 2, 3, 4]]),
    Case([<int>[-3, -1, 2, 3, 4, 5, 9]]),
    Case([<int>[1, 2, 3, 4]]),
    Case([<int>[-4, -3, -2, -1]]),
    Case([<int>[-1, 1]]),
    Case([<int>[-1000000000, 1000000000]]),
    for (var i = 0; i < 30; i++)
      (() {
        final n = g.integer(1, 40);
        return Case([_arr(g, n, g.integer(-n, 1), g.pick([1, 2, 5]), g.pick([0.1, 0.3, 0.7]))]);
      })(),
    Case([_arr(g, 1000000, -600000, 1, 0.5)], large: true),
    Case([_arr(g, 1000000, -900000000, 1000, 0.5)], large: true),
    Case([_arr(g, 1000000, -1000, 1, 0.002)], large: true),
  ],
);
