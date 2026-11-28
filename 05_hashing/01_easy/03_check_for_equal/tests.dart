import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= a.length == b.length <= 1e5, 1 <= a[i], b[i] <= 1e9 (duplicates allowed).
final suite = Suite(
  seed: 50103,
  cases: (g) => [
    Case([<int>[1, 2, 5, 4, 0], <int>[2, 4, 5, 0, 1]]),
    Case([<int>[1, 2, 5], <int>[2, 4, 15]]),
    Case([<int>[1], <int>[1]]),
    Case([<int>[1], <int>[2]]),
    Case([<int>[1, 1, 2], <int>[1, 2, 2]]),
    Case([<int>[1, 1, 2], <int>[2, 1, 1]]),
    Case([<int>[3, 3, 3], <int>[3, 3, 3]]),
    Case([<int>[1000000000, 1], <int>[1, 1000000000]]),
    Case([<int>[1, 2, 3, 4], <int>[1, 2, 3, 3]]),
    // Same sum (and xor / sum of squares) but different elements.
    Case([<int>[1, 6], <int>[2, 5]]),
    Case([<int>[1, 1], <int>[2, 2]]),
    Case([<int>[1, 5, 6], <int>[2, 3, 7]]),
    for (var i = 0; i < 30; i++)
      (() {
        final n = g.integer(1, 30);
        final a = g.ints(n, 1, g.pick([3, 10, 1000000000]));
        final b = List<int>.of(a)..shuffle(g.r);
        if (g.coin()) b[g.integer(0, n - 1)] = g.integer(1, 4);
        // Sum-preserving change: b[i] += d, b[j] -= d (values stay >= 1).
        if (n >= 2 && g.coin()) {
          final i = g.integer(0, n - 1);
          var j = g.integer(0, n - 2);
          if (j >= i) j++;
          if (b[j] > 1) {
            final d = g.integer(1, b[j] - 1);
            b[i] += d;
            b[j] -= d;
          }
        }
        return Case([a, b]);
      })(),
    (() {
      final a = g.ints(100000, 1, 1000000000);
      return Case([a, List<int>.of(a)..shuffle(g.r)], large: true);
    })(),
    (() {
      final a = g.ints(100000, 1, 1000);
      final b = List<int>.of(a)..shuffle(g.r);
      b[g.integer(0, 99999)] = 1001;
      return Case([a, b], large: true);
    })(),
    (() {
      final a = g.ints(100000, 2, 999999999);
      final b = List<int>.of(a)..shuffle(g.r);
      final x = g.integer(0, 49999), y = g.integer(50000, 99999);
      b[x]++;
      b[y]--;
      return Case([a, b], large: true);
    })(),
    (() {
      final a = g.ints(100000, 1, 5);
      return Case([a, List<int>.of(a)..shuffle(g.r)], large: true);
    })(),
  ],
);
