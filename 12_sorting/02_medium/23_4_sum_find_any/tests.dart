import 'package:dsa_practice/testing.dart';

// No GfG practice page; assumed constraints: 1 <= n <= 500, -10^6 <= arr[i] <= 10^6, |target| <= 4*10^6.
// The four elements must be at different indices; any valid quadruplet (in any order) is accepted,
// and [] when none exists.

/// Valid if [result] is 4 values from distinct positions of arr summing to target, or [] when none exists.
bool _check(List<Object?> args, Object? result) {
  final arr = args[0] as List<int>, target = args[1] as int;
  if (result is! List<int>) return false;
  if (result.isEmpty) {
    if (arr.length <= 60) {
      final n = arr.length;
      for (var i = 0; i < n; i++) {
        for (var j = i + 1; j < n; j++) {
          for (var k = j + 1; k < n; k++) {
            for (var l = k + 1; l < n; l++) {
              if (arr[i] + arr[j] + arr[k] + arr[l] == target) return false;
            }
          }
        }
      }
      return true;
    }
    // Large no-answer cases are all-even arrays with an odd target.
    return target.isOdd && arr.every((v) => v.isEven);
  }
  if (result.length != 4 || result.fold<int>(0, (s, v) => s + v) != target) return false;
  final count = <int, int>{};
  for (final v in arr) {
    count[v] = (count[v] ?? 0) + 1;
  }
  for (final v in result) {
    final c = count[v] ?? 0;
    if (c == 0) return false;
    count[v] = c - 1;
  }
  return true;
}

/// A target reached by four random distinct positions.
Case _hit(Gen g, List<int> arr, {bool large = false}) {
  final idx = g.distinctInts(4, 0, arr.length - 1);
  return Case([arr, idx.fold<int>(0, (s, i) => s + arr[i])], large: large);
}

final suite = Suite(
  seed: 120223,
  check: _check,
  cases: (g) => [
    Case([<int>[2, 4, 6, 8, 1, 3], 15]),
    Case([<int>[1, 2, 3, 4, 10], 20]),
    Case([<int>[1], 1]),
    Case([<int>[1, 2, 3], 6]),
    Case([<int>[1, 2, 3, 4], 10]),
    Case([<int>[1, 2, 3, 4], 11]),
    Case([<int>[2, 2, 2, 2], 8]),
    Case([<int>[2, 2, 2, 5], 8]), // an element can't be reused
    Case([<int>[0, 0, 0, 0, 0], 0]),
    Case([<int>[-1, -2, -3, -4, 5], -10]),
    Case([<int>[1, 0, -1, 0, -2, 2], 0]),
    Case([<int>[1000000, 1000000, 1000000, 1000000], 4000000]),
    Case([<int>[-1000000, -1000000, -1000000, -1000000], -4000000]),
    for (var i = 0; i < 12; i++) Case([g.ints(g.integer(1, 10), -10, 10), g.integer(-30, 30)]),
    for (var i = 0; i < 10; i++) _hit(g, g.ints(g.integer(4, 50), -1000000, 1000000)),
    for (var i = 0; i < 8; i++) Case([g.ints(g.integer(4, 50), -1000000, 1000000), g.integer(-4000000, 4000000)]),
    // Even values only, odd target: no quadruplet (full search).
    Case([[for (var i = 0; i < 500; i++) 2 * g.integer(-500000, 500000)], 1000001], large: true),
    _hit(g, g.distinctInts(500, -1000000, 1000000), large: true),
    _hit(g, g.ints(500, 0, 1000), large: true),
  ],
);
