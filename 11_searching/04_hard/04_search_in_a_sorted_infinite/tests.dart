import 'package:dsa_practice/testing.dart';

// No GfG practice page; constraints used: 1 <= arr.length <= 1e6, 1 <= arr[i], k <= 1e9,
// arr strictly increasing (distinct). The "infinite" array is given as a finite list.

Case _case(Gen g, int n, int maxV, double pIn, {bool large = false}) {
  final arr = g.distinctInts(n, 1, maxV)..sort();
  return Case([arr, g.coin(pIn) ? g.pick(arr) : g.integer(1, maxV)], large: large);
}

/// [n] ascending ints from [start], consecutive gaps in [minGap, maxGap] (built in O(n), no sort).
List<int> _ascending(Gen g, int n, int start, int minGap, int maxGap) {
  final a = List<int>.filled(n, 0);
  var v = start;
  for (var i = 0; i < n; i++) {
    if (i > 0) v += g.integer(minGap, maxGap);
    a[i] = v;
  }
  return a;
}

final suite = Suite(
  seed: 110404,
  cases: (g) => [
    Case([<int>[3, 5, 7, 9, 10, 90, 100, 130, 140, 160, 170], 10]),
    Case([<int>[2, 5, 7, 9], 3]),
    Case([<int>[3, 5, 7, 9, 10, 90, 100, 130, 140, 160, 170], 3]),
    Case([<int>[3, 5, 7, 9, 10, 90, 100, 130, 140, 160, 170], 170]),
    Case([<int>[3, 5, 7, 9, 10, 90, 100, 130, 140, 160, 170], 1000]),
    Case([<int>[3, 5, 7, 9, 10, 90, 100, 130, 140, 160, 170], 1]),
    Case([<int>[4], 4]),
    Case([<int>[4], 5]),
    Case([<int>[4], 3]),
    Case([<int>[1, 2], 2]),
    Case([<int>[1, 2], 1]),
    Case([<int>[1, 2, 3, 4, 5, 6, 7, 8], 8]),
    Case([<int>[1, 2, 3, 4, 5, 6, 7, 8, 9], 9]),
    Case([<int>[1, 1000000000], 1000000000]),
    for (var i = 0; i < 15; i++) _case(g, g.integer(1, 10), 20, 0.6),
    for (var i = 0; i < 15; i++) _case(g, g.integer(1, 70), 1000, 0.6),
    for (var i = 0; i < 5; i++) _case(g, g.integer(1, 70), 1000000000, 0.6),
    (() {
      final a = _ascending(g, 1000000, 1, 1, 999);
      return Case([a, a[999999]], large: true);
    })(),
    (() {
      final a = _ascending(g, 1000000, 1, 1, 999);
      return Case([a, a[12345]], large: true);
    })(),
    Case([[for (var i = 1; i <= 1000000; i++) i * 999], 1000000000], large: true),
  ],
);
