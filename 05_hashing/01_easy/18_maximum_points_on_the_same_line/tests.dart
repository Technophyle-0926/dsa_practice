import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= n <= 300, -1e4 <= x[i], y[i] <= 1e4. Points may repeat (duplicates count as on the line).

/// [n] points (as x, y lists) from coordinates in [lo, hi].
List<Object?> _pts(Gen g, int n, int lo, int hi) => [g.ints(n, lo, hi), g.ints(n, lo, hi)];

/// [n] points where [onLine] of them lie on y = (p/q)·x + c form (via a direction vector), rest random.
List<Object?> _planted(Gen g, int n, int onLine) {
  final dx = g.integer(-30, 30), dy = g.integer(-30, 30);
  final ddx = dx == 0 && dy == 0 ? 1 : dx;
  final x0 = g.integer(-5000, 5000), y0 = g.integer(-5000, 5000);
  final xs = <int>[], ys = <int>[];
  for (var i = 0; i < onLine; i++) {
    final t = g.integer(-150, 150);
    xs.add(x0 + ddx * t);
    ys.add(y0 + dy * t);
  }
  for (var i = onLine; i < n; i++) {
    xs.add(g.integer(-10000, 10000));
    ys.add(g.integer(-10000, 10000));
  }
  final idx = g.permutation(n);
  return [
    [for (final i in idx) xs[i]],
    [for (final i in idx) ys[i]],
  ];
}

final suite = Suite(
  seed: 50118,
  cases: (g) => [
    Case([<int>[1, 2, 3], <int>[1, 2, 3]]),
    Case([<int>[1, 3, 5, 4, 2, 1], <int>[1, 2, 3, 1, 3, 4]]),
    Case([<int>[5], <int>[-7]]),
    Case([<int>[0, 1], <int>[0, 0]]),
    Case([<int>[2, 2], <int>[3, 3]]),
    Case([<int>[1, 1, 1, 2], <int>[1, 1, 1, 5]]),
    Case([<int>[0, 0, 0, 1, 2], <int>[0, 5, -3, 1, 2]]),
    Case([<int>[-3, 1, 5, 0], <int>[4, 4, 4, 7]]),
    Case([<int>[0, 1, 0, 1], <int>[0, 0, 1, 1]]),
    Case([<int>[-10000, 10000, 0, 9999], <int>[-10000, 10000, 0, -9999]]),
    Case([<int>[1, 2, 3, 1, 2, 3], <int>[2, 4, 6, 2, 4, 6]]),
    Case([<int>[10000, 9999, -10000], <int>[-10000, -9999, 9999]]),
    Case([<int>[3, 3, 1, 5], <int>[1, 1, 0, 2]]),
    for (var i = 0; i < 12; i++) Case(_pts(g, g.integer(1, 12), -3, 3)),
    for (var i = 0; i < 8; i++) Case(_pts(g, g.integer(1, 30), -10000, 10000)),
    for (var i = 0; i < 10; i++)
      (() {
        final n = g.integer(3, 30);
        return Case(_planted(g, n, g.integer(2, n)));
      })(),
    Case(_pts(g, 300, -10000, 10000), large: true),
    Case(_pts(g, 300, -6, 6), large: true),
    Case(_planted(g, 300, 120), large: true),
  ],
);
