import 'package:dsa_practice/testing.dart';

// No GfG practice page; assumed constraints: 4 <= n <= 300, |arr[i]| <= 10^9, |target| <= 4 * 10^9.
// Any closest quadruplet is accepted: it must be 4 elements of arr (distinct positions), sorted
// ascending, with |sum - target| as small as possible.

/// Smallest possible |sum - target|. Small inputs are searched exhaustively; every large case is
/// built so the best value is known from simple facts (an exact hit is planted, parity rules out
/// 0, or the target lies outside the reachable range).
int? _bestDiff(List<int> arr, int target, List<int> answer) {
  final n = arr.length;
  if (n <= 60) {
    int? best;
    for (var i = 0; i < n; i++) {
      for (var j = i + 1; j < n; j++) {
        for (var k = j + 1; k < n; k++) {
          for (var l = k + 1; l < n; l++) {
            final d = (arr[i] + arr[j] + arr[k] + arr[l] - target).abs();
            if (best == null || d < best) best = d;
          }
        }
      }
    }
    return best;
  }
  final s = [...arr]..sort();
  final low = s[0] + s[1] + s[2] + s[3];
  final high = s[n - 1] + s[n - 2] + s[n - 3] + s[n - 4];
  if (target <= low) return low - target;
  if (target >= high) return target - high;
  final sum = answer.fold<int>(0, (a, b) => a + b);
  if (sum == target) return 0;
  if (arr.every((v) => v.isEven) && target.isOdd) return 1;
  return null;
}

bool _check(List<Object?> args, Object? result) {
  final arr = args[0] as List<int>;
  final target = args[1] as int;
  if (result is! List<int> || result.length != 4) return false;
  for (var i = 1; i < 4; i++) {
    if (result[i - 1] > result[i]) return false;
  }
  // The four values must be available in arr with multiplicity.
  final count = <int, int>{};
  for (final v in arr) {
    count[v] = (count[v] ?? 0) + 1;
  }
  for (final v in result) {
    final c = count[v] ?? 0;
    if (c == 0) return false;
    count[v] = c - 1;
  }
  final best = _bestDiff(arr, target, result);
  if (best == null) return false;
  return (result.fold<int>(0, (a, b) => a + b) - target).abs() == best;
}

/// [n] values with a quadruple at random positions near the end summing exactly to the target.
Case _planted(Gen g, int n, int m, {bool large = false}) {
  final a = g.ints(n, -m, m);
  final idx = g.distinctInts(4, n ~/ 2, n - 1);
  final target = idx.fold<int>(0, (s, i) => s + a[i]);
  return Case([a, target], large: large);
}

final suite = Suite(
  seed: 120305,
  check: _check,
  cases: (g) => [
    Case([<int>[4, 5, 3, 4, 1, 2], 13]),
    Case([<int>[1, 2, 3, 4, 10], 20]),
    Case([<int>[1, 2, 3, 4], 0]),
    Case([<int>[1, 2, 3, 4], 100]),
    Case([<int>[1, 2, 3, 4], 10]),
    Case([<int>[5, 5, 5, 5, 5], 21]),
    Case([<int>[0, 0, 0, 0], 0]),
    Case([<int>[-1, 2, 1, -4, 3], 1]),
    Case([<int>[1, 1, 1, 3, 3, 3], 9]), // sums 6, 8, 10, 12: ties at distance 1
    Case([<int>[1000000000, 1000000000, 1000000000, 1000000000, -1000000000], 4000000000]),
    Case([<int>[-1000000000, -1000000000, -1000000000, -1000000000, 1000000000], -4000000000]),
    Case([<int>[1000000000, -1000000000, 999999999, -999999999, 7], 3]),
    for (var i = 0; i < 12; i++) Case([g.ints(g.integer(4, 10), -10, 10), g.integer(-45, 45)]),
    for (var i = 0; i < 10; i++) Case([g.ints(g.integer(4, 40), -1000, 1000), g.integer(-4000, 4000)]),
    for (var i = 0; i < 6; i++)
      Case([g.ints(g.integer(4, 40), -1000000000, 1000000000), g.integer(-4000000000, 4000000000)]),
    for (var i = 0; i < 4; i++) _planted(g, g.integer(8, 40), 1000000000),
    _planted(g, 300, 1000000000, large: true),
    Case([[for (var i = 0; i < 300; i++) 2 * g.integer(-1000000, 1000000)], 2 * g.integer(-100000, 100000) + 1],
        large: true),
    Case([g.ints(300, -1000000000, 1000000000), 4000000000], large: true),
  ],
);
