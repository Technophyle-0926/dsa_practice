import 'package:dsa_practice/testing.dart';

// Constraints (no GfG practice page; standard): 0 <= fromIndex <= toIndex <= n <= 10^6, arr[fromIndex, toIndex)
// sorted ascending (elements outside the range may be in any order), -10^9 <= arr[i], key <= 10^9.
// The insertion point is an index of arr (between fromIndex and toIndex). Like Java, when key occurs several
// times in the range any of its indices is accepted.
final suite = Suite(
  seed: 110103,
  check: _valid,
  cases: (g) => [
    Case([<int>[10, 15, 20, 22, 35], 1, 4, 22]),
    Case([<int>[10, 20, 15, 22, 35], 2, 4, 22]),
    Case([<int>[1, 2, 3, 4, 5, 6], 1, 4, 3]),
    Case([<int>[102, 151, 220, 350], 1, 4, 150]),
    Case([<int>[10, 15, 20, 22, 35], 1, 4, 10]),
    Case([<int>[10, 15, 20, 22, 35], 1, 4, 35]),
    Case([<int>[10, 15, 20, 22, 35], 0, 5, 36]),
    Case([<int>[10, 15, 20, 22, 35], 0, 5, 1]),
    Case([<int>[10, 15, 20, 22, 35], 2, 2, 20]),
    Case([<int>[10, 15, 20, 22, 35], 5, 5, 99]),
    Case([<int>[10, 15, 20, 22, 35], 0, 0, 1]),
    Case([<int>[], 0, 0, 7]),
    Case([<int>[7], 0, 1, 7]),
    Case([<int>[7], 0, 1, 3]),
    Case([<int>[7], 0, 1, 9]),
    Case([<int>[9, 3, 3, 3, 1], 1, 4, 3]),
    Case([<int>[9, 3, 3, 3, 1], 1, 4, 2]),
    Case([<int>[9, 3, 3, 3, 1], 1, 4, 4]),
    Case([<int>[-5, -3, -3, 0, 2], 0, 3, 0]),
    Case([<int>[-1000000000, 0, 1000000000], 0, 3, 1000000000]),
    for (var i = 0; i < 25; i++) _random(g, g.integer(0, 30), -15, 15),
    for (var i = 0; i < 10; i++) _random(g, g.integer(1, 40), -1000000000, 1000000000),
    Case([g.sortedInts(1000000, -1000000000, 1000000000), 0, 1000000, g.integer(-1000000000, 1000000000)], large: true),
    Case([g.sortedInts(1000000, 0, 10), 1234, 999000, 5], large: true),
    Case([g.ints(1000000, -1000000000, 1000000000)..setRange(1000, 999000, g.sortedInts(998000, 0, 1000000000)), 1000, 999000, -1], large: true),
  ],
);

/// Random array whose range [from, to) is sorted; the rest is random. Key mostly near the range's values.
Case _random(Gen g, int n, int lo, int hi) {
  final from = g.integer(0, n), to = g.integer(from, n);
  final arr = g.ints(n, lo, hi)..setRange(from, to, g.sortedInts(to - from, lo, hi));
  final key = from < to && g.coin(0.4) ? arr[g.integer(from, to - 1)] : g.integer(lo - 2, hi + 2);
  return Case([arr, from, to, key]);
}

bool _valid(List<Object?> args, Object? result) {
  final arr = args[0] as List<int>, from = args[1] as int, to = args[2] as int, key = args[3] as int;
  if (result is! int) return false;
  if (result >= 0) return result >= from && result < to && arr[result] == key;
  final ip = -result - 1;
  if (ip < from || ip > to) return false;
  if (ip > from && arr[ip - 1] >= key) return false;
  if (ip < to && arr[ip] <= key) return false;
  return true;
}
