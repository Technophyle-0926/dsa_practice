import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= arr.length <= 1e6, -2^31 <= arr[i] <= 2^31 - 1, no two adjacent elements equal.

const _lo = -2147483648, _hi = 2147483647;

/// Any peak index is accepted: arr[r] must be strictly greater than its existing neighbours.
bool _check(List<Object?> args, Object? result) {
  final arr = args[0] as List<int>;
  if (result is! int || result < 0 || result >= arr.length) return false;
  if (result > 0 && arr[result - 1] >= arr[result]) return false;
  if (result < arr.length - 1 && arr[result + 1] >= arr[result]) return false;
  return true;
}

/// [n] ints in [lo, hi] with no two adjacent ones equal.
List<int> _noAdjEqual(Gen g, int n, int lo, int hi) {
  final a = <int>[];
  while (a.length < n) {
    final v = g.integer(lo, hi);
    if (a.isEmpty || a.last != v) a.add(v);
  }
  return a;
}

final suite = Suite(
  seed: 110306,
  check: _check,
  cases: (g) => [
    Case([<int>[1, 2, 4, 5, 7, 8, 3]]),
    Case([<int>[10, 20, 15, 2, 23, 90, 80]]),
    Case([<int>[5]]),
    Case([<int>[_lo]]),
    Case([<int>[1, 2]]),
    Case([<int>[2, 1]]),
    Case([<int>[_lo, _hi]]),
    Case([<int>[_hi, _lo, _hi]]),
    Case([<int>[1, 2, 3, 4, 5, 6]]),
    Case([<int>[6, 5, 4, 3, 2, 1]]),
    Case([<int>[1, 3, 1, 3, 1, 3, 1]]),
    Case([<int>[3, 1, 3, 1, 3]]),
    Case([<int>[-5, -3, -8, -1, -9]]),
    Case([<int>[1, 2, 1]]),
    for (var i = 0; i < 15; i++) Case([_noAdjEqual(g, g.integer(1, 12), 0, 3)]),
    for (var i = 0; i < 15; i++) Case([_noAdjEqual(g, g.integer(1, 60), -100, 100)]),
    for (var i = 0; i < 5; i++) Case([_noAdjEqual(g, g.integer(1, 60), _lo, _hi)]),
    Case([_noAdjEqual(g, 1000000, _lo, _hi)], large: true),
    Case([[for (var i = 0; i < 1000000; i++) i * 2000 - 1000000000]], large: true),
    Case([[for (var i = 0; i < 1000000; i++) 1000000000 - i * 2000]], large: true),
    Case([[for (var i = 0; i < 1000000; i++) i < 700000 ? i : 1400000 - i]], large: true),
  ],
);
