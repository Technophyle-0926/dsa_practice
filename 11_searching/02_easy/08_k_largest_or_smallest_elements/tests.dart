import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= k <= n <= 10^6 (large cases use n = 10^5 to keep Dart sorts fast), 1 <= arr[i] <= 10^6. Answer: k largest in decreasing order
// (duplicates count separately).
final suite = Suite(
  seed: 110208,
  cases: (g) => [
    Case([<int>[12, 5, 787, 1, 23], 2]),
    Case([<int>[1, 23, 12, 9, 30, 2, 50], 3]),
    Case([<int>[12, 23], 1]),
    Case([<int>[7], 1]),
    Case([<int>[3, 1, 2], 3]),
    Case([<int>[5, 5, 5, 5], 2]),
    Case([<int>[5, 5, 3, 3, 1], 3]),
    Case([<int>[1, 2, 3, 4, 5], 5]),
    Case([<int>[5, 4, 3, 2, 1], 1]),
    Case([<int>[1000000, 1, 1000000], 2]),
    for (var i = 0; i < 30; i++)
      (() {
        final n = g.integer(1, 40);
        return Case([g.ints(n, 1, g.pick([5, 100, 1000000])), g.integer(1, n)]);
      })(),
    Case([g.ints(100000, 1, 1000000), 10], large: true),
    Case([g.ints(100000, 1, 1000000), 100000], large: true),
    Case([g.ints(100000, 1, 1000), 30000], large: true),
  ],
);
