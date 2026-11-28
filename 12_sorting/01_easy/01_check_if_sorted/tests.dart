import 'package:dsa_practice/testing.dart';

// Constraints (GfG): 1 <= arr.length <= 1e5, |arr[i]| <= 1e9. Large cases use n = 1e4 so the recursive
// solution the GfG article teaches doesn't overflow Dart's stack.
final suite = Suite(
  seed: 120101,
  cases: (g) => [
    Case([<int>[10, 20, 30, 40, 50]]),
    Case([<int>[90, 80, 100, 70, 40, 30]]),
    Case([<int>[7]]),
    Case([<int>[5, 5, 5, 5]]),
    Case([<int>[1, 2]]),
    Case([<int>[2, 1]]),
    Case([<int>[1, 2, 2, 3, 3, 3]]),
    Case([<int>[1, 2, 3, 4, 0]]),
    Case([<int>[2, 1, 3, 4, 5]]),
    Case([<int>[-1000000000, -5, 0, 1000000000]]),
    Case([<int>[1000000000, -1000000000]]),
    for (var i = 0; i < 12; i++) Case([g.sortedInts(g.integer(1, 30), -50, 50)]),
    for (var i = 0; i < 12; i++) Case([g.ints(g.integer(1, 6), 0, 3)]),
    for (var i = 0; i < 8; i++)
      Case([
        () {
          final a = g.sortedInts(g.integer(2, 30), -50, 50);
          final j = g.integer(0, a.length - 1);
          a[j] = a[j] + (g.coin() ? 1 : -1) * g.integer(1, 60);
          return a;
        }()
      ]),
    Case([g.sortedInts(10000, -1000000000, 1000000000)], large: true),
    Case([g.sortedInts(10000, 0, 100)], large: true),
    Case([
      () {
        final a = g.sortedInts(10000, -1000000000, 1000000000);
        a[9998] = 1000000000;
        a[9999] = -1000000000;
        return a;
      }()
    ], large: true),
  ],
);
