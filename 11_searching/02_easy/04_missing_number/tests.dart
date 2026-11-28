import 'package:dsa_practice/testing.dart';

// GfG constraints: 1 <= arr.length <= 10^6 (n = arr.length + 1), arr holds 1..n except one value, distinct, any order.
final suite = Suite(
  seed: 110204,
  cases: (g) => [
    Case([<int>[8, 2, 4, 5, 3, 7, 1]]),
    Case([<int>[1, 2, 3, 5]]),
    Case([<int>[1]]),
    Case([<int>[2]]),
    Case([<int>[2, 3, 4, 5]]),
    Case([<int>[1, 2, 3, 4]]),
    Case([<int>[4, 3, 1]]),
    for (var i = 0; i < 30; i++) _missing(g, g.integer(2, 40)),
    _missing(g, 1000001, large: true),
    Case([[for (var v = 1; v <= 1000000; v++) v]], large: true),
    Case([[for (var v = 1000001; v >= 2; v--) v]], large: true),
  ],
);

/// A shuffled permutation of 1..n with one random value removed.
Case _missing(Gen g, int n, {bool large = false}) {
  final p = g.permutation(n, oneBased: true)..removeLast();
  return Case([p], large: large);
}
