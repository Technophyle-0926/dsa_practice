import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= n <= 1e5, 1 <= arr[i] <= 1e5, 1 <= low <= high <= 1e5.

Case _random(Gen g, int n, int maxV, int maxRange) {
  final low = g.integer(1, maxV);
  final high = (low + g.integer(0, maxRange)).clamp(low, maxV);
  return Case([g.ints(n, 1, maxV), low, high]);
}

final suite = Suite(
  seed: 50114,
  cases: (g) => [
    Case([<int>[10, 12, 11, 15], 10, 15]),
    Case([<int>[1, 4, 11, 51, 15], 50, 55]),
    Case([<int>[5], 5, 5]),
    Case([<int>[5], 4, 4]),
    Case([<int>[1, 2, 3, 4, 5], 1, 5]),
    Case([<int>[3, 3, 3, 1, 1], 1, 4]),
    Case([<int>[100000], 99998, 100000]),
    Case([<int>[1, 100000], 1, 1]),
    Case([<int>[7, 8, 9], 1, 6]),
    for (var i = 0; i < 15; i++) _random(g, g.integer(1, 20), 30, 15),
    for (var i = 0; i < 10; i++) _random(g, g.integer(1, 40), 100000, 60),
    Case([g.ints(100000, 1, 100000), 1, 100000], large: true),
    Case([g.ints(100000, 1, 100000), 30000, 70000], large: true),
    Case([g.distinctInts(100000, 1, 100000), 1, 100000], large: true),
  ],
);
