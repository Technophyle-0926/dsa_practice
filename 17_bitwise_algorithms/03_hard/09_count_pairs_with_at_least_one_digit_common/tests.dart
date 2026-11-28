import 'package:dsa_practice/testing.dart';

// Constraints chosen (article gives none): 1 <= n <= 10^5, 1 <= arr[i] <= 10^18. Pairs (i, j) with i < j.

int _num(Gen g, String digits, int len) {
  final s = g.str(len, digits);
  final v = int.parse(s);
  return v == 0 ? 1 : v;
}

final suite = Suite(
  seed: 170309,
  cases: (g) => [
    Case([<int>[10, 12, 24]]),
    Case([<int>[11, 19]]),
    Case([<int>[36, 48]]),
    Case([<int>[7]]),
    Case([<int>[5, 5, 5, 5]]),
    Case([<int>[1, 2, 3, 4, 5, 6, 7, 8, 9]]),
    Case([<int>[1000000000000000000, 1, 10, 100]]),
    Case([<int>[123456789, 1000000000000000000, 987654321]]),
    Case([<int>[13, 31, 113, 24, 42, 5]]),
    for (var i = 0; i < 30; i++)
      Case([
        (() {
          final digits = g.pick(['0123456789', '123', '05', '13579', '2468']);
          final maxLen = g.pick([1, 2, 3, 18]);
          return <int>[for (var k = g.integer(1, 30); k > 0; k--) _num(g, digits, g.integer(1, maxLen))];
        })()
      ]),
    Case([g.ints(100000, 1, 1000000000000000000)], large: true),
    Case([<int>[for (var k = 0; k < 100000; k++) _num(g, '0123456789', g.integer(1, 3))]], large: true),
    Case([g.ints(100000, 1, 9)], large: true),
  ],
);
