import 'package:dsa_practice/testing.dart';

// GfG constraints (as remembered): 1 <= n <= 10^5, 1 <= arr[i] <= 10^5, values distinct.

/// Runs of consecutive values with random gaps, shuffled.
List<int> _runs(Gen g, int maxRun, int maxGap, int hi) {
  final a = <int>[];
  var v = g.integer(1, maxGap);
  while (v <= hi) {
    for (var len = g.integer(1, maxRun); len > 0 && v <= hi; len--) {
      a.add(v++);
    }
    v += g.integer(1, maxGap);
  }
  return a..shuffle(g.r);
}

final suite = Suite(
  seed: 120307,
  cases: (g) => [
    Case([<int>[100, 56, 5, 6, 102, 58, 101, 57, 7, 103, 59]]),
    Case([<int>[10, 100, 105]]),
    Case([<int>[1]]),
    Case([<int>[100000]]),
    Case([<int>[1, 2]]),
    Case([<int>[2, 1]]),
    Case([<int>[1, 3]]),
    Case([<int>[5, 4, 3, 2, 1]]),
    Case([<int>[1, 3, 5, 7, 9]]),
    Case([<int>[1, 100000, 99999, 2]]),
    for (var i = 0; i < 15; i++) Case([g.distinctInts(g.integer(1, 10), 1, 15)]),
    for (var i = 0; i < 10; i++) Case([_runs(g, 6, 4, g.integer(5, 200))]),
    for (var i = 0; i < 5; i++) Case([g.distinctInts(g.integer(10, 300), 1, 100000)]),
    Case([g.permutation(100000, oneBased: true)], large: true),
    Case([g.distinctInts(50000, 1, 100000)], large: true),
    Case([_runs(g, 50, 30, 100000)], large: true),
  ],
);
