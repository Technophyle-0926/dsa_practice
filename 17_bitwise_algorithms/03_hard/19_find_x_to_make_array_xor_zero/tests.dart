import 'package:dsa_practice/testing.dart';

// No GfG practice page; used odd 1 <= N <= 10^5, 1 <= arr[i] <= 10^9.
// Inputs whose XOR is already 0 (answer would be X = 0) are left out: the statement asks for a positive X.
int _xor(List<int> a) => a.fold(0, (x, v) => x ^ v);

List<int> _arr(Gen g, int n, int hi) {
  while (true) {
    final a = g.ints(n, 1, hi);
    if (_xor(a) != 0) return a;
  }
}

/// An array that has a solution: pick X, build b with XOR 0 and every b[i] > X, then subtract X.
List<int> _solvable(Gen g, int n, int hi, int x) {
  while (true) {
    final b = g.ints(n - 1, x + 1, hi);
    final last = _xor(b);
    if (last > x && last <= hi + x) {
      final a = [for (final v in [...b, last]) v - x];
      if (a.every((v) => v >= 1 && v <= hi) && _xor(a) != 0) return a..shuffle(g.r);
    }
  }
}

final suite = Suite(
  seed: 170319,
  cases: (g) => [
    Case([<int>[2, 4, 5]]),
    Case([<int>[4, 5, 13]]),
    Case([<int>[1]]),
    Case([<int>[1000000000]], large: true),
    Case([<int>[1, 1, 1]]),
    Case([<int>[3, 3, 4]]),
    Case([<int>[1, 2, 4]]),
    Case([<int>[1000000000, 1000000000, 999999999]], large: true),
    for (var i = 0; i < 12; i++) Case([_arr(g, g.integer(1, 4) * 2 + 1, 30)]),
    for (var i = 0; i < 12; i++) Case([_solvable(g, g.integer(1, 5) * 2 + 1, 60, g.integer(1, 20))]),
    for (var i = 0; i < 8; i++) Case([_solvable(g, g.integer(1, 20) * 2 + 1, 300, g.integer(1, 100))]),
    for (var i = 0; i < 5; i++) Case([_solvable(g, g.integer(1, 6) * 2 + 1, 5000, g.integer(1, 2000))]),
    for (var i = 0; i < 3; i++) Case([_arr(g, g.integer(1, 6) * 2 + 1, 5000)]),
    Case([_solvable(g, 99999, 1000000000, g.integer(1, 1000000))], large: true),
    Case([_solvable(g, 99999, 1000000000, g.integer(100000000, 700000000))], large: true),
    Case([_arr(g, 99999, 1000000000)], large: true),
    Case([_solvable(g, 100001 - 2, 1000000000, 1)], large: true),
  ],
);
