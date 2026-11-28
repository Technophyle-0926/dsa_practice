import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= arr.length <= 1e5, 1 <= arr[i], x <= 1e6, arr sorted and distinct,
// 1 <= k <= number of elements other than x.

/// Sorted distinct array of size [n] from [1, maxV], plus a k and x; x is taken from the array with
/// probability [pIn] (it is then excluded from the answer).
Case _case(Gen g, int n, int maxV, double pIn, {bool large = false, int? k}) {
  final arr = g.distinctInts(n, 1, maxV)..sort();
  final x = g.coin(pIn) ? g.pick(arr) : g.integer(1, maxV);
  final others = arr.contains(x) ? n - 1 : n;
  if (others == 0) return Case([arr, 1, x == maxV ? 1 : maxV], large: large);
  return Case([arr, k ?? g.integer(1, others), x], large: large);
}

final suite = Suite(
  seed: 110309,
  cases: (g) => [
    Case([<int>[1, 3, 4, 10, 12], 2, 4]),
    Case([<int>[10, 20, 30, 40, 50], 3, 25]),
    Case([<int>[5], 1, 5000]),
    Case([<int>[5], 1, 1]),
    Case([<int>[5, 7], 1, 5]),
    Case([<int>[5, 7], 1, 6]),
    Case([<int>[1, 2, 3, 4, 5], 4, 3]),
    Case([<int>[1, 2, 3, 4, 5], 5, 6]),
    Case([<int>[1, 2, 3, 4, 5], 4, 1]),
    Case([<int>[10, 20, 30], 3, 1]),
    Case([<int>[2, 4, 6, 8, 10], 4, 6]),
    Case([<int>[1, 1000000], 2, 500000]),
    Case([<int>[12, 16, 22, 30, 35, 39, 42, 45, 48, 50, 53, 55, 56], 4, 35]),
    for (var i = 0; i < 15; i++) _case(g, g.integer(1, 10), 20, 0.5),
    for (var i = 0; i < 15; i++) _case(g, g.integer(1, 50), 200, 0.5),
    for (var i = 0; i < 5; i++) _case(g, g.integer(1, 50), 1000000, 0.5),
    _case(g, 100000, 1000000, 1, large: true, k: 50000),
    _case(g, 100000, 1000000, 0, large: true, k: 99999),
    _case(g, 100000, 1000000, 1, large: true, k: 10),
    Case([[for (var i = 1; i <= 100000; i++) i * 10], 99999, 1000000], large: true),
  ],
);
