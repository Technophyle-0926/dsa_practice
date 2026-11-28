import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= a.length == b.length <= 1e6, 1 <= a[i], b[i] <= 1e9, both sorted ascending.

Case _case(Gen g, int n, int maxV, {bool large = false}) =>
    Case([g.sortedInts(n, 1, maxV), g.sortedInts(n, 1, maxV)], large: large);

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
  seed: 110401,
  cases: (g) => [
    Case([<int>[1, 12, 15, 26, 38], <int>[2, 13, 17, 30, 45]]),
    Case([<int>[10], <int>[21]]),
    Case([<int>[5], <int>[5]]),
    Case([<int>[1], <int>[2]]),
    Case([<int>[1, 2, 3], <int>[4, 5, 6]]),
    Case([<int>[4, 5, 6], <int>[1, 2, 3]]),
    Case([<int>[1, 3, 5, 7], <int>[2, 4, 6, 8]]),
    Case([<int>[2, 2, 2], <int>[2, 2, 2]]),
    Case([<int>[1, 1, 1, 1], <int>[9, 9, 9, 9]]),
    Case([<int>[1000000000, 1000000000], <int>[999999999, 1000000000]]),
    Case([<int>[1, 1000000000], <int>[1, 1000000000]]),
    Case([<int>[1, 2], <int>[3, 1000000000]]),
    for (var i = 0; i < 15; i++) _case(g, g.integer(1, 6), 10),
    for (var i = 0; i < 15; i++) _case(g, g.integer(1, 50), 1000),
    for (var i = 0; i < 5; i++) _case(g, g.integer(1, 50), 1000000000),
    Case([_ascending(g, 1000000, 1, 0, 999), _ascending(g, 1000000, g.integer(1, 1000), 0, 999)], large: true),
    Case([_ascending(g, 1000000, 1, 0, 499), _ascending(g, 1000000, 500000001, 0, 499)], large: true),
    Case([_ascending(g, 1000000, 500000001, 0, 499), _ascending(g, 1000000, 1, 0, 499)], large: true),
  ],
);
