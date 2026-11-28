import 'package:dsa_practice/testing.dart';

// Constraints (no GfG practice page; standard): 1 <= n <= 10^6, arr sorted ascending (duplicates allowed),
// -10^9 <= arr[i], x <= 10^9.
final suite = Suite(
  seed: 110503,
  cases: (g) => [
    Case([<int>[1, 2, 3, 4, 6], 6]),
    Case([<int>[1, 3, 4, 5, 6], 2]),
    Case([<int>[7], 7]),
    Case([<int>[7], 3]),
    Case([<int>[7], 9]),
    Case([<int>[3, 3, 3, 3], 3]),
    Case([<int>[3, 3, 3, 3], 2]),
    Case([<int>[3, 3, 3, 3], 4]),
    Case([<int>[-5, -3, -3, 0, 2], -3]),
    Case([<int>[-5, -3, -3, 0, 2], -4]),
    Case([<int>[-1000000000, 0, 1000000000], 1000000000]),
    Case([<int>[-1000000000, 0, 1000000000], -1000000000]),
    Case([<int>[-1000000000, 0, 1000000000], 999999999]),
    // Every position and every gap of small arrays 0, 2, 4, ...
    for (final n in [2, 3, 4, 5, 6, 7, 10])
      for (var t = -1; t <= 2 * n - 1; t++) Case([<int>[for (var j = 0; j < n; j++) 2 * j], t]),
    for (var i = 0; i < 20; i++) Case([g.sortedInts(g.integer(1, 30), -15, 15), g.integer(-16, 16)]),
    for (var i = 0; i < 10; i++) _case(g, g.integer(1, 40), 1000000000),
    _case(g, 1000000, 1000000000, large: true, present: true),
    _case(g, 1000000, 1000000000, large: true, present: false),
    Case([g.sortedInts(1000000, 0, 10), 5], large: true),
  ],
);

Case _case(Gen g, int n, int m, {bool large = false, bool? present}) {
  final arr = g.sortedInts(n, -m, m);
  final key = (present ?? g.coin()) ? g.pick(arr) : g.integer(-m, m);
  return Case([arr, key], large: large);
}
