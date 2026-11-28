import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= arr.length <= 1e5, 1 <= arr[i] <= 1e5, 1 <= k <= number of distinct elements.
// Answer order: by frequency (highest first), equal frequencies by value (larger first).

Case _case(Gen g, List<int> arr) => Case([arr, g.integer(1, arr.toSet().length)]);

final suite = Suite(
  seed: 110308,
  cases: (g) => [
    Case([<int>[3, 1, 4, 4, 5, 2, 6, 1], 2]),
    Case([<int>[7, 10, 11, 5, 2, 5, 5, 7, 11, 8, 9], 4]),
    Case([<int>[1], 1]),
    Case([<int>[5, 5, 5, 5], 1]),
    Case([<int>[1, 2, 3, 4, 5], 5]),
    Case([<int>[1, 2, 3, 4, 5], 2]),
    Case([<int>[2, 2, 1, 1, 3], 3]),
    Case([<int>[100000, 1, 100000, 1, 50000], 2]),
    Case([<int>[4, 4, 4, 2, 2, 2, 9, 9, 1], 4]),
    for (var i = 0; i < 15; i++) _case(g, g.ints(g.integer(1, 15), 1, 5)),
    for (var i = 0; i < 15; i++) _case(g, g.ints(g.integer(1, 60), 1, 30)),
    for (var i = 0; i < 5; i++) _case(g, g.ints(g.integer(1, 60), 1, 100000)),
    Case([g.ints(100000, 1, 100000), 1000], large: true),
    (() {
      final a = g.ints(100000, 1, 100000);
      return Case([a, a.toSet().length], large: true);
    })(),
    Case([g.ints(100000, 1, 300), 150], large: true),
    Case([g.distinctInts(100000, 1, 100000), 50000], large: true),
  ],
);
