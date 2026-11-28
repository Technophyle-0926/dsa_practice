import 'package:dsa_practice/testing.dart';

// No GfG practice page; standard constraints used: 1 <= n <= 1e5, 1 <= arr[i] <= 1e9.
final suite = Suite(
  seed: 50116,
  cases: (g) => [
    Case([<int>[1, 2, 3, 4]]),
    Case([<int>[1, 2, 3, 3]]),
    Case([<int>[42]]),
    Case([<int>[7, 7, 7, 7, 7]]),
    Case([<int>[1, 2, 1, 2, 3, 3, 3]]),
    Case([<int>[1000000000, 1, 1000000000]]),
    Case([<int>[5, 4, 3, 2, 1, 1, 2]]),
    for (var i = 0; i < 15; i++) Case([g.ints(g.integer(1, 20), 1, 6)]),
    for (var i = 0; i < 10; i++) Case([g.ints(g.integer(1, 40), 1, 1000000000)]),
    for (var i = 0; i < 5; i++) Case([g.ints(g.integer(1, 40), 1, 30)]),
    Case([g.ints(100000, 1, 1000000000)], large: true),
    Case([g.ints(100000, 1, 1000)], large: true),
    Case([List<int>.filled(100000, 999999999)], large: true),
  ],
);
