import 'package:dsa_practice/testing.dart';

/// Any valid pair is accepted: 1-based indices i < j with arr[i] + arr[j] == target.
/// `[-1, -1]` is accepted only when no pair exists (checked on small inputs; every large case has a pair).
bool _check(List<Object?> args, Object? result) {
  final arr = args[0] as List<int>;
  final target = args[1] as int;
  if (result is! List<int> || result.length != 2) return false;
  final i = result[0], j = result[1];
  if (i == -1 && j == -1) {
    if (arr.length > 300) return false;
    for (var a = 0; a < arr.length; a++) {
      for (var b = a + 1; b < arr.length; b++) {
        if (arr[a] + arr[b] == target) return false;
      }
    }
    return true;
  }
  return 1 <= i && i < j && j <= arr.length && arr[i - 1] + arr[j - 1] == target;
}

// Constraints: 1 <= n <= 1e5, -1e5 <= arr[i] <= 1e5, -2e5 <= target <= 2e5, arr sorted non-decreasing.
final suite = Suite(
  seed: 120115,
  check: _check,
  cases: (g) {
    Case withPair(int n, int lo, int hi, {bool large = false}) {
      final a = g.sortedInts(n, lo, hi);
      final i = g.integer(0, n - 2), j = g.integer(i + 1, n - 1);
      return Case([a, a[i] + a[j]], large: large);
    }

    return [
      Case([<int>[2, 7, 11, 15], 9]),
      Case([<int>[1, 3, 4, 6, 8, 11], 10]),
      Case([<int>[5], 10]),
      Case([<int>[5], 5]),
      Case([<int>[1, 2], 3]),
      Case([<int>[1, 2], 4]),
      Case([<int>[3, 3], 6]),
      Case([<int>[2, 2, 2, 2], 4]),
      Case([<int>[2, 2, 2, 2], 5]),
      Case([<int>[1, 2, 3, 4, 5, 6], 7]),
      Case([<int>[-5, -3, 0, 2, 8], -8]),
      Case([<int>[-5, -3, 0, 2, 8], 0]),
      Case([<int>[-100000, 100000], 0]),
      Case([<int>[100000, 100000], 200000]),
      Case([<int>[-100000, -100000], -200000]),
      Case([<int>[1, 1, 3, 5], 2]),
      for (var i = 0; i < 15; i++) withPair(g.integer(2, 12), -10, 10),
      for (var i = 0; i < 15; i++) Case([g.sortedInts(g.integer(1, 12), -10, 10), g.integer(-20, 20)]),
      for (var i = 0; i < 5; i++) withPair(g.integer(2, 200), -100000, 100000),
      for (var i = 0; i < 5; i++) Case([[for (final v in g.sortedInts(g.integer(1, 200), -50000, 50000)) 2 * v], 2 * g.integer(-50000, 50000) + 1]),
      withPair(100000, -100000, 100000, large: true),
      Case([
        [for (var i = 0; i < 99998; i++) 2 * (i - 50000), 99999, 100000],
        199999
      ], large: true),
      Case([
        [-100000, for (var i = 0; i < 99998; i++) 2 * (i - 50000), 99999],
        -1
      ], large: true),
    ];
  },
);
