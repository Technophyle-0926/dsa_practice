import 'package:dsa_practice/testing.dart';

// Constraints: 1 <= n <= 1e5, 1 <= entry[i] <= exit[i] <= 1e5. A guest is present on [entry, exit] inclusive.
final suite = Suite(
  seed: 120204,
  cases: (g) {
    Case random(int n, int maxT, int maxLen, {bool large = false}) {
      final en = <int>[], ex = <int>[];
      for (var i = 0; i < n; i++) {
        final s = g.integer(1, maxT);
        final e = s + g.integer(0, maxLen);
        en.add(s);
        ex.add(e > maxT ? maxT : e);
      }
      return Case([en, ex], large: large);
    }

    return [
      Case([<int>[1, 2, 9, 5, 5], <int>[4, 5, 12, 9, 12]]),
      Case([<int>[3, 1, 5, 8, 6], <int>[7, 6, 9, 10, 8]]),
      Case([<int>[2, 3, 5, 7, 8], <int>[4, 6, 8, 9, 10]]),
      Case([<int>[1, 2, 10, 5, 5], <int>[4, 5, 12, 9, 12]]),
      Case([<int>[13, 28, 29, 14, 40, 17, 3], <int>[107, 95, 111, 105, 70, 127, 74]]),
      Case([<int>[1], <int>[1]]),
      Case([<int>[5], <int>[9]]),
      Case([<int>[1, 2], <int>[1, 2]]),
      Case([<int>[1, 2], <int>[2, 3]]),
      Case([<int>[1, 3], <int>[2, 4]]),
      Case([<int>[3, 1], <int>[4, 2]]),
      Case([<int>[4, 4, 4], <int>[4, 4, 4]]),
      Case([<int>[1, 10, 10], <int>[5, 12, 11]]),
      Case([<int>[1, 1, 7, 7, 7], <int>[3, 3, 8, 8, 9]]),
      Case([<int>[1, 100000], <int>[100000, 100000]]),
      for (var i = 0; i < 20; i++) random(g.integer(1, 8), 15, 5),
      for (var i = 0; i < 10; i++) random(g.integer(1, 50), 200, 40),
      random(100000, 100000, 100000, large: true),
      random(100000, 100000, 5, large: true),
      Case([
        [for (var i = 1; i <= 100000; i++) i],
        [for (var i = 1; i <= 100000; i++) i]
      ], large: true),
    ];
  },
);
