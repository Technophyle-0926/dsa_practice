import 'package:dsa_practice/testing.dart';

// GfG constraints: 2 <= n <= 10^6, 1 <= arr[i] <= n; exactly one value of 1..n is missing and one appears twice.
// Answer: [repeating, missing].
final suite = Suite(
  seed: 110206,
  cases: (g) => [
    Case([<int>[3, 1, 3]]),
    Case([<int>[4, 3, 6, 2, 1, 1]]),
    Case([<int>[1, 1]]),
    Case([<int>[2, 2]]),
    Case([<int>[1, 2, 2]]),
    Case([<int>[2, 3, 3]]),
    Case([<int>[1, 2, 3, 4, 4]]),
    Case([<int>[5, 5, 4, 3, 2]]),
    for (var i = 0; i < 30; i++) _random(g, g.integer(2, 40)),
    _random(g, 1000000, large: true),
    _random(g, 1000000, large: true),
    Case([[for (var v = 1; v < 1000000; v++) v, 1]], large: true),
  ],
);

/// A shuffled permutation of 1..n where one value is replaced by another value of 1..n.
Case _random(Gen g, int n, {bool large = false}) {
  final p = g.permutation(n, oneBased: true);
  final i = g.integer(0, n - 1);
  var j = g.integer(0, n - 2);
  if (j >= i) j++;
  p[i] = p[j];
  return Case([p], large: large);
}
