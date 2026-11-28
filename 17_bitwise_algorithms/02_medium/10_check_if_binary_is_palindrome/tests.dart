import 'package:dsa_practice/testing.dart';

// Constraints (GfG practice): 1 <= x <= 1e18.
int _pal(Gen g, int bits) {
  // Random binary palindrome with exactly [bits] bits (top bit 1).
  final b = List<int>.filled(bits, 0);
  for (var i = 0; i < (bits + 1) ~/ 2; i++) {
    b[i] = b[bits - 1 - i] = g.integer(0, 1);
  }
  b[0] = b[bits - 1] = 1;
  var v = 0;
  for (final x in b) {
    v = (v << 1) | x;
  }
  return v;
}

final suite = Suite(
  seed: 170210,
  cases: (g) => [
    Case([9]),
    Case([10]),
    Case([1]),
    Case([2]),
    Case([3]),
    Case([4]),
    Case([5]),
    Case([6]),
    Case([7]),
    Case([8]),
    Case([17]),
    Case([255]),
    Case([256]),
    Case([(1 << 59) + 1]),
    Case([1 << 59]),
    Case([(1 << 60) - 1]),
    Case([1000000000000000000]),
    for (var i = 0; i < 10; i++) Case([g.integer(1, 1000)]),
    for (var i = 0; i < 10; i++) Case([_pal(g, g.integer(1, 59))]),
    for (var i = 0; i < 10; i++) Case([g.integer(1, 1000000000000000000)]),
    Case([_pal(g, 59)], large: true),
    Case([(1 << 59) + 1], large: true),
    Case([999999999999999999], large: true),
  ],
);
