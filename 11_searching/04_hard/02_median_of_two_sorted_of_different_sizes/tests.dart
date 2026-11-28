import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 0 <= a.length, b.length <= 1e6, a.length + b.length >= 1, both sorted ascending;
// values in [-1e9, 1e9] (the statement's example has negatives).

const _m = 1000000000;

Case _case(Gen g, int n, int m, int maxV, {bool large = false}) =>
    Case([g.sortedInts(n, -maxV, maxV), g.sortedInts(m, -maxV, maxV)], large: large);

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
  seed: 110402,
  cases: (g) => [
    Case([<int>[-5, 3, 6, 12, 15], <int>[-12, -10, -6, -3, 4, 10]]),
    Case([<int>[1], <int>[2, 4, 5, 6, 7]]),
    Case([<int>[], <int>[5]]),
    Case([<int>[5], <int>[]]),
    Case([<int>[], <int>[1, 2]]),
    Case([<int>[1, 2, 3, 4], <int>[]]),
    Case([<int>[1], <int>[2]]),
    Case([<int>[3], <int>[1, 2]]),
    Case([<int>[1, 2], <int>[3]]),
    Case([<int>[7, 7, 7], <int>[7, 7]]),
    Case([<int>[-_m, -_m], <int>[-_m]]),
    Case([<int>[-_m], <int>[_m]]),
    Case([<int>[_m, _m], <int>[-_m, _m - 1, _m]]),
    Case([<int>[1, 2, 3], <int>[4, 5, 6, 7, 8, 9, 10]]),
    Case([<int>[8, 9, 10], <int>[1, 2, 3, 4, 5, 6, 7]]),
    Case([<int>[-3, -1], <int>[-2]]),
    for (var i = 0; i < 15; i++) _case(g, g.integer(0, 6), g.integer(1, 6), 5),
    for (var i = 0; i < 15; i++) _case(g, g.integer(1, 40), g.integer(0, 40), 1000),
    for (var i = 0; i < 5; i++) _case(g, g.integer(0, 40), g.integer(1, 40), _m),
    Case([_ascending(g, 1000000, -_m, 0, 1999), _ascending(g, 1000000, -_m + 5000, 0, 1999)], large: true),
    Case([_ascending(g, 999999, -_m, 0, 999), _ascending(g, 1000000, 0, 0, 999)], large: true),
    Case([<int>[123456789], _ascending(g, 1000000, -_m, 0, 1999)], large: true),
    Case([<int>[], _ascending(g, 999999, -_m, 0, 1999)], large: true),
  ],
);
