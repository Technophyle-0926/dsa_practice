import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= n <= 10^6, arr[i] is 0 or 1, sorted non-increasing.
List<int> _bin(int ones, int zeros) => [for (var i = 0; i < ones; i++) 1, for (var i = 0; i < zeros; i++) 0];

final suite = Suite(
  seed: 110207,
  cases: (g) => [
    Case([<int>[1, 1, 0, 0, 0, 0, 0]]),
    Case([<int>[1, 1, 1, 1, 1, 1, 1]]),
    Case([<int>[0, 0, 0, 0, 0, 0, 0]]),
    Case([<int>[1]]),
    Case([<int>[0]]),
    Case([<int>[1, 0]]),
    Case([<int>[1, 1]]),
    Case([<int>[0, 0]]),
    Case([<int>[1, 1, 1, 0]]),
    Case([<int>[1, 0, 0, 0]]),
    for (var n = 1; n <= 6; n++)
      for (var ones = 0; ones <= n; ones++) Case([_bin(ones, n - ones)]),
    for (var i = 0; i < 30; i++)
      (() {
        final n = g.integer(1, 60);
        final ones = g.integer(0, n);
        return Case([_bin(ones, n - ones)]);
      })(),
    Case([_bin(1000000, 0)], large: true),
    Case([_bin(0, 1000000)], large: true),
    Case([_bin(637251, 1000000 - 637251)], large: true),
  ],
);
