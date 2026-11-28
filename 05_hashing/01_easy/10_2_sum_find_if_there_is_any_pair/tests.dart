import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 2 <= arr.length <= 1e5, -1e5 <= arr[i] <= 1e5, -1e5 <= target <= 1e5. Pair = two different indices.
final suite = Suite(
  seed: 50110,
  cases: (g) => [
    Case([<int>[0, -1, 2, -3, 1], -2]),
    Case([<int>[1, -2, 1, 0, 5], 0]),
    Case([<int>[1, 2], 3]),
    Case([<int>[1, 2], 4]),
    Case([<int>[2, 3], 4]),
    Case([<int>[2, 2], 4]),
    Case([<int>[5, 1, 5], 10]),
    Case([<int>[0, 0], 0]),
    Case([<int>[-100000, 0, 100000], 0]),
    Case([<int>[100000, 100000], 100000]),
    Case([<int>[-50000, -50000], -100000]),
    for (var i = 0; i < 30; i++)
      (() {
        final hi = g.pick([5, 20, 100000]);
        return Case([g.ints(g.integer(2, 30), -hi, hi), g.integer(-hi, hi)]);
      })(),
    Case([[for (final v in g.distinctInts(100000, -50000, 50000)) v * 2], 1], large: true),
    Case([g.ints(100000, -100000, 100000), g.integer(-100000, 100000)], large: true),
    (() {
      final arr = [for (final v in g.distinctInts(100000, -49999, 50000)) v * 2];
      arr[arr.length - 1] = 1 - arr[0];
      return Case([arr, 1], large: true);
    })(),
  ],
);
