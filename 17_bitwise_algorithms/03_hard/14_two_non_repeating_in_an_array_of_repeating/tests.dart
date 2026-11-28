import 'package:dsa_practice/testing.dart';

// GfG constraints: 2 <= arr.length <= 10^6 (even), 1 <= arr[i] <= 5 * 10^6; every other value appears exactly twice.
List<int> _make(Gen g, int pairs, int hi) {
  final vals = g.distinctInts(pairs + 2, 1, hi);
  final arr = <int>[vals[0], vals[1]];
  for (var i = 2; i < vals.length; i++) {
    arr
      ..add(vals[i])
      ..add(vals[i]);
  }
  return arr..shuffle(g.r);
}

final suite = Suite(
  seed: 170314,
  cases: (g) => [
    Case([<int>[1, 2, 3, 2, 1, 4]]),
    Case([<int>[2, 1, 3, 2]]),
    Case([<int>[2, 1, 3, 3]]),
    Case([<int>[7, 3]]),
    Case([<int>[1, 5000000]]),
    Case([<int>[5000000, 4999999, 1, 1]]),
    Case([<int>[8, 1, 9, 8]]),
    Case([<int>[4, 6, 4, 2, 2, 5]]),
    Case([<int>[1, 3, 1, 3, 2, 4, 6, 6]]),
    for (var i = 0; i < 15; i++) Case([_make(g, g.integer(0, 8), 20)]),
    for (var i = 0; i < 15; i++) Case([_make(g, g.integer(0, 40), 5000000)]),
    Case([_make(g, 499999, 5000000)], large: true),
    Case([_make(g, 499999, 1000000)], large: true),
    Case([_make(g, 300000, 5000000)], large: true),
  ],
);
