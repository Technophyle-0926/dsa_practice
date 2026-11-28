import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= arr.length <= 1e6, 1 <= arr[i] <= 1e9. Large cases use n = 3e5 so O(n log n) solutions fit.
final suite = Suite(
  seed: 50105,
  cases: (g) => [
    Case([<int>[1, 1, 2, 2, 2, 1]]),
    Case([<int>[3, 2, 1, 2, 1, 4, 5, 8, 6, 7, 4, 2]]),
    Case([<int>[1, 2, 3, 6, 5, 4]]),
    Case([<int>[7]]),
    Case([<int>[7, 7]]),
    Case([<int>[7, 8]]),
    Case([<int>[5, 5, 5, 5, 5]]),
    Case([<int>[1, 2, 3, 1, 2, 3]]),
    Case([<int>[1000000000, 1, 1000000000]]),
    for (var i = 0; i < 30; i++) Case([g.ints(g.integer(1, 40), 1, g.pick([3, 10, 50, 1000000000]))]),
    Case([g.ints(300000, 1, 1000000000)], large: true),
    Case([g.distinctInts(300000, 1, 1000000000)], large: true),
    Case([g.ints(300000, 1, 1000)], large: true),
  ],
);
