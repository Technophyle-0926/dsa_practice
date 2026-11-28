import 'package:dsa_practice/testing.dart';

// GfG constraints: 1 <= n <= 10^6, 0 <= arr[i] <= 10^6. Returns the 1-based position of the first occurrence of the repeating element whose first occurrence is earliest, or -1 if none.
final suite = Suite(
  seed: 110205,
  cases: (g) => [
    Case([<int>[10, 5, 3, 4, 3, 5, 6]]),
    Case([<int>[6, 10, 5, 4, 9, 120, 4, 6, 10]]),
    Case([<int>[1, 2, 3, 4]]),
    Case([<int>[7]]),
    Case([<int>[7, 7]]),
    Case([<int>[0, 0, 0]]),
    Case([<int>[1, 2, 3, 2, 1]]),
    Case([<int>[1, 2, 3, 4, 5, 5]]),
    Case([<int>[1000000, 0, 1000000]]),
    Case([<int>[0, 1, 2, 1]]),
    for (var i = 0; i < 15; i++) Case([g.ints(g.integer(1, 30), 0, 20)]),
    for (var i = 0; i < 10; i++) Case([g.ints(g.integer(1, 15), 0, 1000000)]),
    for (var i = 0; i < 5; i++) Case([g.distinctInts(g.integer(1, 30), 0, 1000000)]),
    Case([g.ints(1000000, 0, 1000000)], large: true),
    Case([g.distinctInts(1000000, 0, 1000000)], large: true),
    Case([[...g.distinctInts(999999, 0, 1000000), 777]], large: true),
  ],
);
