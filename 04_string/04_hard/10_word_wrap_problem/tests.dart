import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= n <= 500, 1 <= arr[i] <= 1000, max(arr) <= k <= 2000.
// Cost = sum over all lines except the last of (k - characters used, single spaces between words)^2.

List<int> _words(Gen g, int n, int maxLen) => g.ints(n, 1, maxLen);

int _max(List<int> a) => a.reduce((x, y) => x > y ? x : y);

final suite = Suite(
  seed: 40410,
  cases: (g) => [
    Case([<int>[3, 2, 2, 5], 6]),
    Case([<int>[3, 2, 2], 4]),
    Case([<int>[5], 5]),
    Case([<int>[1], 2000]),
    Case([<int>[2, 2], 5]),
    Case([<int>[2, 2], 4]),
    Case([<int>[4, 4, 4, 4], 4]),
    Case([<int>[1, 1, 1, 1, 1, 1], 3]),
    Case([<int>[1000, 1000, 1000], 1000]),
    Case([<int>[1000, 999, 1], 2000]),
    for (var i = 0; i < 15; i++)
      (() {
        final a = _words(g, g.integer(1, 10), 6);
        return Case([a, g.integer(_max(a), 15)]);
      })(),
    for (var i = 0; i < 10; i++)
      (() {
        final a = _words(g, g.integer(1, 12), 1000);
        return Case([a, g.integer(_max(a), 2000)]);
      })(),
    Case([_words(g, 500, 1000), 2000], large: true),
    Case([_words(g, 500, 10), 2000], large: true),
    Case([List<int>.filled(500, 1), 2000], large: true),
    (() {
      final a = _words(g, 500, 1000);
      return Case([a, _max(a)], large: true);
    })(),
  ],
);
