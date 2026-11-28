import 'package:dsa_practice/testing.dart';

// GfG constraints: 1 <= n <= 10^6, 1 <= arr[i] <= 10^6, 1 <= a <= b <= 10^6.

/// Valid when [result] is a rearrangement of the input with every element < a first,
/// then every element in [a, b], then every element > b.
bool _check(List<Object?> args, Object? result) {
  final arr = args[0] as List<int>, a = args[1] as int, b = args[2] as int;
  if (result is! List<int> || result.length != arr.length) return false;
  var part = 0;
  for (final v in result) {
    final p = v < a ? 0 : (v <= b ? 1 : 2);
    if (p < part) return false;
    part = p;
  }
  final count = <int, int>{};
  for (final v in arr) {
    count[v] = (count[v] ?? 0) + 1;
  }
  for (final v in result) {
    final c = count[v];
    if (c == null || c == 0) return false;
    count[v] = c - 1;
  }
  return true;
}

Case _rand(Gen g, int n, int hi, {bool large = false}) {
  final x = g.integer(1, hi), y = g.integer(1, hi);
  return Case([g.ints(n, 1, hi), x < y ? x : y, x < y ? y : x], large: large);
}

final suite = Suite(
  seed: 120208,
  check: _check,
  cases: (g) => [
    Case([<int>[1, 2, 3, 3, 4], 1, 2]),
    Case([<int>[1, 4, 3, 6, 2, 1], 1, 3]),
    Case([<int>[1, 14, 5, 20, 4, 2, 54, 20, 87, 98, 3, 1, 32], 10, 20]),
    Case([<int>[5], 1, 10]),
    Case([<int>[5], 6, 10]),
    Case([<int>[5], 1, 4]),
    Case([<int>[5], 5, 5]),
    Case([<int>[3, 3, 3, 3], 3, 3]),
    Case([<int>[9, 8, 7, 6, 5, 4, 3, 2, 1], 4, 6]),
    Case([<int>[1, 2, 3, 4, 5], 6, 9]), // all smaller
    Case([<int>[6, 7, 8], 1, 5]), // all greater
    Case([<int>[10, 1, 10, 1, 5, 5], 5, 5]),
    for (var i = 0; i < 15; i++) _rand(g, g.integer(1, 12), 10),
    for (var i = 0; i < 15; i++) _rand(g, g.integer(1, 100), 1000000),
    _rand(g, 1000000, 1000000, large: true),
    Case([g.ints(1000000, 1, 1000000), 333333, 666666], large: true),
    Case([[for (var i = 1000000; i >= 1; i--) i], 1, 1000000], large: true),
  ],
);
