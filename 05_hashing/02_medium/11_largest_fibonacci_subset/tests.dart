import 'package:dsa_practice/testing.dart';

// Constraints chosen (GfG, from memory): 1 <= arr.length <= 10^3, 0 <= arr[i] <= 10^9.
// Answer: the Fibonacci elements in their original order, duplicates kept.

const _fibs = [0, 1, 2, 3, 5, 8, 13, 21, 34, 55, 89, 144, 233, 377, 610, 987, 1597, 2584, 4181, 6765,
  10946, 17711, 28657, 46368, 75025, 121393, 196418, 317811, 514229, 832040, 1346269, 2178309,
  3524578, 5702887, 9227465, 14930352, 24157817, 39088169, 63245986, 102334155, 165580141,
  267914296, 433494437, 701408733];

/// [n] values, each a Fibonacci number with probability [p], else random in [0, hi].
List<int> _mix(Gen g, int n, int hi, double p) =>
    [for (var i = 0; i < n; i++) g.coin(p) ? g.pick(_fibs.where((f) => f <= hi).toList()) : g.integer(0, hi)];

final suite = Suite(
  seed: 50211,
  cases: (g) => [
    Case([<int>[1, 4, 3, 9, 10, 13, 7]]),
    Case([<int>[0, 2, 8, 5, 2, 1, 4, 13, 23]]),
    Case([<int>[0]]),
    Case([<int>[1]]),
    Case([<int>[4]]),
    Case([<int>[4, 6, 7, 9, 10]]),
    Case([<int>[1, 1, 1, 1]]),
    Case([<int>[701408733, 1000000000, 999999999, 433494437]]),
    Case([<int>[701408732, 701408734, 102334156]]),
    Case([<int>[144, 143, 145, 89, 90, 88]]),
    for (var i = 0; i < 20; i++) Case([g.ints(g.integer(1, 15), 0, 30)]),
    for (var i = 0; i < 15; i++) Case([_mix(g, g.integer(1, 40), 1000000000, 0.4)]),
    Case([_mix(g, 1000, 1000000000, 0.5)], large: true),
    Case([g.ints(1000, 0, 1000000000)], large: true),
    Case([_mix(g, 1000, 1000000000, 1.0)], large: true),
  ],
);
