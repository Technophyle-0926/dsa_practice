import 'package:dsa_practice/testing.dart';

// Constraints (GfG, standard): 1 <= n <= 10^5, 0 <= a[i], b[i] <= 10^9, 1 <= k <= 10^9.

/// b[i] is set so that pairing a's i-th smallest with b's i-th largest just reaches k;
/// with [fail], one b value is lowered by 1 so no permutation works.
Case _tight(Gen g, int n, int k, {bool fail = false, bool large = false}) {
  final a = g.ints(n, 0, k);
  final b = [for (final v in a) k - v];
  if (fail) {
    final i = g.integer(0, n - 1);
    if (b[i] == 0) {
      a[i] = 0;
      b[i] = k - 1;
      // the pair (a[i] = 0) needs some b >= k; every b < k now.
      for (var j = 0; j < n; j++) {
        if (b[j] >= k) b[j] = k - 1;
      }
    } else {
      b[i]--;
    }
  } else {
    for (var j = 0; j < n; j++) {
      if (g.coin(0.3)) b[j] += g.integer(0, 5);
    }
  }
  b.shuffle(g.r);
  return Case([a, b, k], large: large);
}

final suite = Suite(
  seed: 120222,
  cases: (g) => [
    Case([<int>[2, 1, 3], <int>[7, 8, 9], 10]),
    Case([<int>[1, 2, 2, 1], <int>[3, 3, 3, 4], 5]),
    Case([<int>[5], <int>[5], 10]),
    Case([<int>[5], <int>[4], 10]),
    Case([<int>[0, 0], <int>[0, 0], 1]),
    Case([<int>[1000000000], <int>[1000000000], 1000000000]),
    Case([<int>[1, 9], <int>[1, 9], 10]),
    Case([<int>[1, 9], <int>[2, 8], 11]),
    for (var i = 0; i < 12; i++)
      (() {
        final n = g.integer(1, 7);
        return Case([g.ints(n, 0, 10), g.ints(n, 0, 10), g.integer(1, 20)]);
      })(),
    for (var i = 0; i < 8; i++) _tight(g, g.integer(1, 7), g.integer(1, 30)),
    for (var i = 0; i < 8; i++) _tight(g, g.integer(1, 7), g.integer(1, 30), fail: true),
    _tight(g, 100000, 1000000000, large: true),
    _tight(g, 100000, 1000000000, fail: true, large: true),
    _tight(g, 100000, 1000, large: true),
  ],
);
