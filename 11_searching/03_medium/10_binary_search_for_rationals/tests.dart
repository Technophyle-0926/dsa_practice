import 'package:dsa_practice/testing.dart';

// No GfG practice page; constraints used: 1 <= n <= 1e5, 1 <= p, q <= 1e4, values strictly increasing
// (a value may be written unreduced, e.g. 2/4; equality is by value).

int _gcd(int a, int b) => b == 0 ? a : _gcd(b, a % b);

/// [n] fractions with distinct values (num/den in [1, maxV]), sorted by value; some written unreduced.
List<List<int>> _arr(Gen g, int n, int maxV) {
  final seen = <int>{};
  final out = <List<int>>[];
  while (out.length < n) {
    var p = g.integer(1, maxV), q = g.integer(1, maxV);
    final d = _gcd(p, q);
    p ~/= d;
    q ~/= d;
    if (!seen.add(p * 100000 + q)) continue;
    final c = g.coin(0.2) ? g.integer(1, maxV ~/ (p > q ? p : q)) : 1;
    out.add(<int>[p * c, q * c]);
  }
  return out..sort((a, b) => (a[0] * b[1]).compareTo(b[0] * a[1]));
}

/// A query: usually an element's value (maybe rewritten in another form), else a random fraction.
List<int> _x(Gen g, List<List<int>> arr, int maxV) {
  if (g.coin(0.6)) {
    final e = g.pick(arr);
    final d = _gcd(e[0], e[1]);
    final p = e[0] ~/ d, q = e[1] ~/ d;
    final c = g.integer(1, maxV ~/ (p > q ? p : q));
    return <int>[p * c, q * c];
  }
  return <int>[g.integer(1, maxV), g.integer(1, maxV)];
}

Case _case(Gen g, int n, int maxV, {bool large = false}) {
  final arr = _arr(g, n, maxV);
  return Case([arr, _x(g, arr, maxV)], large: large);
}

final suite = Suite(
  seed: 110310,
  cases: (g) => [
    Case([<List<int>>[[1, 5], [2, 3], [3, 2], [13, 2]], <int>[3, 2]]),
    Case([<List<int>>[[1, 5], [2, 3], [3, 2], [13, 2]], <int>[5, 1]]),
    Case([<List<int>>[[1, 2], [2, 3], [3, 4], [4, 5]], <int>[1, 2]]),
    Case([<List<int>>[[1, 2], [2, 3], [3, 4], [4, 5]], <int>[4, 5]]),
    Case([<List<int>>[[1, 2], [2, 3], [3, 4], [4, 5]], <int>[2, 4]]),
    Case([<List<int>>[[2, 4], [6, 9], [3, 4]], <int>[1, 2]]),
    Case([<List<int>>[[2, 4], [6, 9], [3, 4]], <int>[2, 3]]),
    Case([<List<int>>[[1, 1]], <int>[1, 1]]),
    Case([<List<int>>[[1, 1]], <int>[7, 7]]),
    Case([<List<int>>[[1, 1]], <int>[1, 2]]),
    Case([<List<int>>[[1, 10000], [1, 9999], [9999, 1], [10000, 1]], <int>[10000, 1]]),
    Case([<List<int>>[[1, 3], [1, 2]], <int>[5, 12]]),
    for (var i = 0; i < 15; i++) _case(g, g.integer(1, 8), 10),
    for (var i = 0; i < 15; i++) _case(g, g.integer(1, 50), 100),
    for (var i = 0; i < 5; i++) _case(g, g.integer(1, 50), 10000),
    (() {
      final arr = _arr(g, 100000, 10000);
      return Case([arr, arr[77777]], large: true);
    })(),
    (() {
      final arr = _arr(g, 100000, 10000);
      final e = arr[3];
      return Case([arr, <int>[e[0] * 2 + 1, e[1] * 2]], large: true);
    })(),
    _case(g, 100000, 10000, large: true),
  ],
);
