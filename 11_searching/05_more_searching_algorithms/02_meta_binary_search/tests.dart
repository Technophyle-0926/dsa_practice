import 'package:dsa_practice/testing.dart';

// Constraints (no GfG practice page; standard): 1 <= n <= 10^6, arr sorted ascending (duplicates allowed),
// -10^9 <= arr[i], key <= 10^9. When key occurs several times, any of its indices is accepted.
// Tiny cases where the searched value repeats are marked large: they are graded only by the checker.
final suite = Suite(
  seed: 110502,
  check: _valid,
  cases: (g) => [
    Case([<int>[-10, -5, 4, 6, 8, 10, 11], 10]),
    Case([<int>[-2, 10, 100, 250, 32315], -2]),
    Case([<int>[7], 7]),
    Case([<int>[7], 3]),
    Case([<int>[7], 9]),
    Case([<int>[-5, -3, 0, 2, 9], -3]),
    Case([<int>[-5, -3, 0, 2, 9], -4]),
    Case([<int>[-5, -3, 0, 2, 9], 10]),
    Case([<int>[-5, -3, 0, 2, 9], -6]),
    Case([<int>[-1000000000, 0, 1000000000], 1000000000]),
    Case([<int>[-1000000000, 0, 1000000000], -1000000000]),
    Case([<int>[-1000000000, 0, 1000000000], 999999999]),
    // Every position and every gap of small arrays 0, 2, 4, ...
    for (final n in [2, 3, 4, 5, 8, 9, 13])
      for (var t = -1; t <= 2 * n - 1; t++) Case([<int>[for (var j = 0; j < n; j++) 2 * j], t]),
    for (var i = 0; i < 25; i++) _distinct(g, g.integer(1, 40), 1000000000),
    for (var i = 0; i < 10; i++) _distinct(g, g.integer(1, 20), 30),
    Case([<int>[3, 3, 3, 3], 2]),
    Case([<int>[3, 3, 3, 3], 4]),
    Case([<int>[1, 1, 2, 4, 4], 3]),
    Case([<int>[3, 3, 3, 3], 3], large: true),
    Case([<int>[-5, -3, -3, -3, 0, 2], -3], large: true),
    for (var i = 0; i < 10; i++) Case([g.sortedInts(g.integer(2, 30), -5, 5), g.integer(-5, 5)], large: true),
    _distinct(g, 1000000, 1000000000, large: true),
    _distinct(g, 1000000, 1000000000, large: true, present: false),
    Case([<int>[for (var j = 0; j < 1000000; j++) j - 500000], 499999], large: true),
    Case([g.sortedInts(1000000, 0, 10), 5], large: true),
  ],
);

/// Sorted distinct array of [n] values in [-m, m]; the key is one of them, or (mostly) a value that is not.
Case _distinct(Gen g, int n, int m, {bool large = false, bool? present}) {
  final arr = g.distinctInts(n, -m, m)..sort();
  final p = present ?? g.coin();
  var key = g.pick(arr);
  if (!p) key = g.integer(-m, m);
  return Case([arr, key], large: large);
}

bool _valid(List<Object?> args, Object? result) {
  final arr = args[0] as List<int>, key = args[1] as int;
  if (result is! int) return false;
  if (result == -1) return !arr.contains(key);
  return result >= 0 && result < arr.length && arr[result] == key;
}
