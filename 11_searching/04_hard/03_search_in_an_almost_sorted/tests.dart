import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= arr.length <= 1e6, 1 <= arr[i] <= 1e9, distinct; each element of the sorted
// array is at most one position away from its sorted place.

/// Sorted distinct values with random non-overlapping adjacent pairs swapped (probability [p]).
List<int> _almost(Gen g, int n, int maxV, double p) {
  final a = n > 1000 ? _ascending(g, n, 1, 1, maxV ~/ n) : (g.distinctInts(n, 1, maxV)..sort());
  for (var i = 0; i + 1 < n; i++) {
    if (g.coin(p)) {
      final t = a[i];
      a[i] = a[i + 1];
      a[i + 1] = t;
      i++;
    }
  }
  return a;
}

/// Target: an element of [arr] with probability [pIn], else a random value (usually absent).
Case _case(Gen g, List<int> arr, int maxV, double pIn, {bool large = false}) =>
    Case([arr, g.coin(pIn) ? g.pick(arr) : g.integer(1, maxV)], large: large);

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
  seed: 110403,
  cases: (g) => [
    Case([<int>[10, 3, 40, 20, 50, 80, 70], 40]),
    Case([<int>[10, 3, 40, 20, 50, 80, 70], 90]),
    Case([<int>[10, 3, 40, 20, 50, 80, 70], 10]),
    Case([<int>[10, 3, 40, 20, 50, 80, 70], 3]),
    Case([<int>[10, 3, 40, 20, 50, 80, 70], 70]),
    Case([<int>[10, 3, 40, 20, 50, 80, 70], 1]),
    Case([<int>[10, 3, 40, 20, 50, 80, 70], 45]),
    Case([<int>[5], 5]),
    Case([<int>[5], 4]),
    Case([<int>[2, 1], 1]),
    Case([<int>[2, 1], 2]),
    Case([<int>[2, 1], 3]),
    Case([<int>[1, 2, 3, 4, 5, 6], 6]),
    Case([<int>[2, 1, 4, 3, 6, 5], 5]),
    Case([<int>[2, 1, 4, 3, 6, 5], 2]),
    Case([<int>[1000000000, 1], 1000000000]),
    for (var i = 0; i < 15; i++) _case(g, _almost(g, g.integer(1, 10), 20, 0.5), 21, 0.6),
    for (var i = 0; i < 15; i++) _case(g, _almost(g, g.integer(1, 60), 1000, 0.4), 1000, 0.6),
    for (var i = 0; i < 5; i++) _case(g, _almost(g, g.integer(1, 60), 1000000000, 0.4), 1000000000, 0.6),
    (() {
      final a = _almost(g, 1000000, 1000000000, 0.4);
      return Case([a, a[999998]], large: true);
    })(),
    (() {
      final a = _almost(g, 1000000, 1000000000, 0.5);
      return Case([a, a[400001]], large: true);
    })(),
    Case([_almost(g, 1000000, 999999999, 0.3), 1000000000], large: true),
  ],
);
