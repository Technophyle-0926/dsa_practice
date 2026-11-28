import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= n <= 10^6, 0 <= arr[i] <= 10^6 (n = 1 -> -1, as in the README; values may repeat,
// as in the README example).
final suite = Suite(
  seed: 110303,
  cases: (g) => [
    Case([<int>[12, 34, 10, 6, 40]]),
    Case([<int>[10, 10, 10]]),
    Case([<int>[10]]),
    Case([<int>[0]]),
    Case([<int>[0, 0]]),
    Case([<int>[1, 2]]),
    Case([<int>[2, 1]]),
    Case([<int>[5, 5]]),
    Case([<int>[1, 9, 9, 3]]),
    Case([<int>[9, 1, 2, 3, 8]]),
    Case([<int>[1000000, 1000000, 999999]]),
    for (var i = 0; i < 35; i++) Case([g.ints(g.integer(1, 40), 0, g.pick([3, 100, 1000000]))]),
    Case([g.ints(1000000, 0, 1000000)], large: true),
    Case([[for (var i = 0; i < 1000000; i++) i]], large: true),
    Case([[for (var i = 1000000; i > 0; i--) i]], large: true),
  ],
);
