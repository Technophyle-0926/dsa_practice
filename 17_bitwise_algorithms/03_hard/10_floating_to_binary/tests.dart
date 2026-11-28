import 'package:dsa_practice/testing.dart';

// Constraints chosen (article gives none): x is 0 or a normal value that is exactly representable as a
// 32-bit float (at most 24 significant bits, 2^-60 <= |x| < 2^62), so no rounding is involved.

/// m * 2^e as a double.
double _scaled(int m, int e) {
  var x = m.toDouble();
  for (var i = 0; i < e; i++) {
    x *= 2.0;
  }
  for (var i = 0; i > e; i--) {
    x *= 0.5;
  }
  return x;
}

double _random(Gen g) {
  final x = _scaled(g.integer(1, (1 << 24) - 1), g.integer(-60, 38));
  return g.coin() ? -x : x;
}

final suite = Suite(
  seed: 170310,
  cases: (g) => [
    Case([10.75]),
    Case([0.0]),
    Case([1.0]),
    Case([-1.0]),
    Case([2.0]),
    Case([0.5]),
    Case([-10.75]),
    Case([0.375]),
    Case([3.0]),
    Case([255.5]),
    Case([-0.15625]),
    Case([16777215.0]),
    Case([16777216.0]),
    Case([_scaled(1, -60)]),
    Case([_scaled((1 << 24) - 1, 38)]),
    Case([_scaled(5, -30)]),
    Case([123456.0]),
    for (var i = 0; i < 15; i++) Case([g.integer(-1000, 1000) / 8]),
    for (var i = 0; i < 20; i++) Case([_random(g)]),
    Case([_scaled((1 << 24) - 1, 38)], large: true),
    Case([-_scaled((1 << 24) - 1, -60)], large: true),
    Case([_random(g)], large: true),
  ],
);
