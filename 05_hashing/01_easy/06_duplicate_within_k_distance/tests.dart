import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= arr.length <= 1e6, 1 <= k < arr.length, 1 <= arr[i] <= 1e5. Large cases use n = 3e5 so O(n log n) solutions fit.
final suite = Suite(
  seed: 50106,
  cases: (g) => [
    Case([<int>[1, 5, 4, 5, 1], 3]),
    Case([<int>[1, 2, 3, 1, 5, 1], 2]),
    Case([<int>[10, 2, 3, 4, 10, 5], 3]),
    Case([<int>[5, 1, 3, 2, 4], 3]),
    Case([<int>[7, 7], 1]),
    Case([<int>[7, 8], 1]),
    Case([<int>[1, 2, 1], 1]),
    Case([<int>[1, 2, 1], 2]),
    Case([<int>[3, 3, 3, 3, 3], 1]),
    Case([<int>[100000, 1, 100000], 2]),
    Case([<int>[1, 2, 3, 4, 1], 4]),
    Case([<int>[1, 2, 3, 4, 1], 3]),
    for (var i = 0; i < 30; i++)
      (() {
        final n = g.integer(2, 30);
        return Case([g.ints(n, 1, g.integer(2, 40)), g.integer(1, n - 1)]);
      })(),
    Case([[for (var i = 0; i < 300000; i++) i % 100000 + 1], 99999], large: true),
    Case([[for (var i = 0; i < 300000; i++) i < 299999 ? i % 100000 + 1 : 1], 99999], large: true),
    Case([[for (var i = 0; i < 300000; i++) i % 3 + 1], 2], large: true),
    Case([[for (var i = 0; i < 300000; i++) i % 2 + 1], 1], large: true),
  ],
);
