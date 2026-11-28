import 'package:dsa_practice/testing.dart';

// Constraints chosen (GfG): 1 <= arr.length <= 10^6 (large cases use 5*10^5 to keep map-heavy runs well under 1 s), 1 <= arr[i] <= 10^6, 0 <= k <= 10^6.
final suite = Suite(
  seed: 50206,
  cases: (g) => [
    Case([<int>[1, 2, 3, 4, 1], 2]),
    Case([<int>[6, 5, 3, 4], 2]),
    Case([<int>[5], 4]),
    Case([<int>[5], 5]),
    Case([<int>[1, 1, 1, 1], 1]),
    Case([<int>[1, 1, 1, 1], 0]),
    Case([<int>[3, 1], 2]),
    Case([<int>[1, 3, 1, 3, 1, 3], 2]),
    Case([<int>[1, 1, 3, 3, 3, 1, 1], 2]),
    Case([<int>[500000, 1, 1000000], 999999]),
    Case([<int>[500000, 1000000], 1000000]),
    for (var i = 0; i < 20; i++) Case([g.ints(g.integer(1, 15), 1, 10), g.integer(0, 10)]),
    for (var i = 0; i < 15; i++) Case([g.ints(g.integer(1, 60), 1, 100), g.integer(30, 70)]),
    Case([g.ints(500000, 1, 1000000), 500000], large: true),
    Case([g.ints(500000, 1, 1000000), 520000], large: true),
    Case([g.ints(500000, 1, 1000000), 1000000], large: true),
    Case([List<int>.generate(500000, (i) => i % 3 == 0 ? 7 : 2), 5], large: true),
  ],
);
