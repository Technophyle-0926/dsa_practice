import 'package:dsa_practice/testing.dart';

// Constraints (GfG "Mr Modulo and Pairs"): 1 <= n <= 10^5, distinct values 1 <= arr[i] <= 10^5,
// 1 <= k <= 10^5. Large cases use n <= 5 * 10^4 so the O(n * sqrt(max)) divisor method stays well under 1 s.

final suite = Suite(
  seed: 50216,
  cases: (g) => [
    Case([<int>[2, 3, 5, 4, 7], 3]),
    Case([<int>[1, 2], 3]),
    Case([<int>[5], 2]),
    Case([<int>[3], 3]),
    Case([<int>[3, 4], 3]),
    Case([<int>[1, 2, 3, 4, 5, 6, 7, 8, 9, 10], 1]),
    Case([<int>[1, 2, 3, 4, 5, 6, 7, 8, 9, 10], 9]),
    Case([<int>[1, 2, 3, 4, 5, 6, 7, 8, 9, 10], 10]),
    Case([<int>[100000, 99999, 1], 1]),
    Case([<int>[100000, 50001, 2, 3], 49999]),
    for (var i = 0; i < 15; i++)
      (() {
        final m = g.integer(1, 30);
        return Case([g.distinctInts(g.integer(1, m), 1, m), g.integer(1, 12)]);
      })(),
    for (var i = 0; i < 15; i++)
      (() {
        final n = g.integer(10, 200);
        return Case([g.distinctInts(n, 1, g.pick([n, 2 * n, 1000])), g.integer(1, 20)]);
      })(),
    Case([g.distinctInts(50000, 1, 100000), 1], large: true),
    Case([g.distinctInts(40000, 1, 100000), 37], large: true),
    Case([g.distinctInts(100000, 1, 100000), 50000], large: true),
  ],
);
