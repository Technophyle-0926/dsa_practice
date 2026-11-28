import 'package:dsa_practice/testing.dart';

// Constraints chosen (standard for the negative-numbers version): 1 <= arr.length <= 10^5,
// -10^4 <= arr[i] <= 10^4, |k| <= 10^9.

/// Accepts any 0-based [start, end] whose elements sum to k, or [-1, -1] when no subarray does.
bool _check(List<Object?> args, Object? result) {
  final arr = args[0] as List<int>;
  final k = args[1] as int;
  if (result is! List<int> || result.length != 2) return false;
  final s = result[0], e = result[1];
  if (s == -1 && e == -1) {
    // Every large case has an answer, so [-1, -1] is only verified on small inputs.
    if (arr.length > 300) return false;
    for (var i = 0; i < arr.length; i++) {
      var sum = 0;
      for (var j = i; j < arr.length; j++) {
        sum += arr[j];
        if (sum == k) return false;
      }
    }
    return true;
  }
  if (s < 0 || s > e || e >= arr.length) return false;
  var sum = 0;
  for (var i = s; i <= e; i++) {
    sum += arr[i];
  }
  return sum == k;
}

/// k = the sum of a random subarray of [arr] (so an answer exists).
Case _withAnswer(Gen g, List<int> arr, int minStart, {bool large = false}) {
  final s = g.integer(minStart, arr.length - 1), e = g.integer(s, arr.length - 1);
  var k = 0;
  for (var i = s; i <= e; i++) {
    k += arr[i];
  }
  return Case([arr, k], large: large);
}

final suite = Suite(
  seed: 50209,
  check: _check,
  cases: (g) => [
    Case([<int>[1, 4, 20, 3, 10, 5], 33]),
    Case([<int>[2, 12, -2, -20, 10], -10]),
    Case([<int>[-10, 0, 2, -2, -20, 10], 20]),
    Case([<int>[5], 5]),
    Case([<int>[5], 3]),
    Case([<int>[0], 0]),
    Case([<int>[0, 0, 0], 0]),
    Case([<int>[1, 2, 3], 0]),
    Case([<int>[1, -1, 1, -1], 0]),
    Case([<int>[-3, -4, -5], -9]),
    Case([<int>[10000, 10000, 10000], 30000]),
    Case([<int>[1, 2, 3, 4], 100]),
    for (var i = 0; i < 20; i++) Case([g.ints(g.integer(1, 12), -10, 10), g.integer(-15, 15)]),
    for (var i = 0; i < 10; i++) _withAnswer(g, g.ints(g.integer(1, 40), -100, 100), 0),
    _withAnswer(g, g.ints(100000, -10000, 10000), 0, large: true),
    _withAnswer(g, g.ints(100000, 1, 10000), 99990, large: true),
    _withAnswer(g, g.ints(100000, -10000, -1), 99000, large: true),
  ],
);
