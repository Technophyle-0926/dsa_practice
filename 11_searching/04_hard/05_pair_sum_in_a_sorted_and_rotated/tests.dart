import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= arr.length <= 1e5, 1 <= arr[i] <= 1e5 (duplicates allowed), 1 <= target <= 2e5.
// A pair is two different positions (equal values allowed).

/// A sorted array of [n] values in [1, maxV], rotated by a random amount.
List<int> _rotated(Gen g, int n, int maxV) {
  final s = g.sortedInts(n, 1, maxV);
  final p = g.integer(0, n - 1);
  return [...s.sublist(p), ...s.sublist(0, p)];
}

/// Target: the sum of two different positions with probability [pYes], else random.
Case _case(Gen g, List<int> arr, int maxT, double pYes, {bool large = false}) {
  int t;
  if (arr.length >= 2 && g.coin(pYes)) {
    final i = g.integer(0, arr.length - 1);
    var j = g.integer(0, arr.length - 2);
    if (j >= i) j++;
    t = arr[i] + arr[j];
  } else {
    t = g.integer(1, maxT);
  }
  return Case([arr, t], large: large);
}

final suite = Suite(
  seed: 110405,
  cases: (g) => [
    Case([<int>[11, 15, 6, 8, 9, 10], 16]),
    Case([<int>[11, 11, 15, 26, 38, 9, 10], 35]),
    Case([<int>[9, 10, 10, 11, 15, 26, 38], 45]),
    Case([<int>[11, 15, 6, 8, 9, 10], 30]),
    Case([<int>[11, 15, 6, 8, 9, 10], 12]),
    Case([<int>[11, 15, 6, 8, 9, 10], 22]),
    Case([<int>[11, 15, 6, 8, 9, 10], 26]),
    Case([<int>[5], 10]),
    Case([<int>[5], 5]),
    Case([<int>[5, 5], 10]),
    Case([<int>[2, 1], 3]),
    Case([<int>[2, 1], 4]),
    Case([<int>[7, 7, 7, 7], 14]),
    Case([<int>[7, 7, 7, 7], 7]),
    Case([<int>[3, 4, 5, 1, 2], 2]),
    Case([<int>[3, 4, 5, 1, 2], 9]),
    Case([<int>[3, 4, 5, 1, 2], 10]),
    Case([<int>[100000, 1, 99999], 200000]),
    Case([<int>[100000, 100000, 1], 200000]),
    for (var i = 0; i < 15; i++) _case(g, _rotated(g, g.integer(1, 8), 6), 12, 0.5),
    for (var i = 0; i < 15; i++) _case(g, _rotated(g, g.integer(1, 50), 100), 200, 0.5),
    for (var i = 0; i < 5; i++) _case(g, _rotated(g, g.integer(1, 50), 100000), 200000, 0.5),
    Case([_rotated(g, 100000, 100000), 200001], large: true),
    (() {
      final s = [for (var i = 0; i < 100000; i++) 2 * (i ~/ 2) + 2];
      return Case([[...s.sublist(60000), ...s.sublist(0, 60000)], 99999], large: true);
    })(),
    _case(g, _rotated(g, 100000, 100000), 200000, 1, large: true),
    Case([[for (var i = 0; i < 100000; i++) 50000], 100000], large: true),
  ],
);
