import 'dart:math';

import 'package:dsa_practice/testing.dart';

// Constraints (LeetCode 380 style; the GfG article has no practice page): up to 2 * 10^5 operations,
// -2^31 <= x <= 2^31 - 1, getRandom is only called when the set is non-empty.

/// Replays the operations on a set: insert/remove/search answers must be exact, and every getRandom
/// answer must be an element present at that moment. A long run of getRandom calls on a big set must
/// also return a spread of elements (a fixed pick such as "always the last element" is not random).
/// Its number of distinct values must also be close to what uniform draws give (within 5·√len of the
/// mean), so round-robin or "only part of the set" picks fail.
bool _check(List<Object?> args, Object? result) {
  final ops = args[0] as List<String>;
  final a = args[1] as List<List<int>>;
  if (result is! List<int> || result.length != ops.length) return false;
  final set = <int>{};
  var runStart = -1;
  final runValues = <int>{};
  for (var i = 0; i <= ops.length; i++) {
    final isRandom = i < ops.length && ops[i] == 'getRandom';
    if (!isRandom && runStart >= 0) {
      final len = i - runStart;
      if (len >= 200 && set.length >= 50) {
        final need = (len < set.length ? len : set.length) ~/ 4;
        if (runValues.length < need) return false;
        final m = set.length;
        final mean = m * (1 - pow(1 - 1 / m, len));
        if ((runValues.length - mean).abs() > 5 * sqrt(len)) return false;
      }
      runStart = -1;
      runValues.clear();
    }
    if (i == ops.length) break;
    final r = result[i];
    switch (ops[i]) {
      case 'insert':
        if (r != (set.add(a[i][0]) ? 1 : 0)) return false;
      case 'remove':
        if (r != (set.remove(a[i][0]) ? 1 : 0)) return false;
      case 'search':
        if (r != (set.contains(a[i][0]) ? 1 : 0)) return false;
      case 'getRandom':
        if (!set.contains(r)) return false;
        if (runStart < 0) runStart = i;
        runValues.add(r);
    }
  }
  return true;
}

/// [n] random operations on values in [lo, hi]; getRandom only when the set is non-empty.
Case _ops(Gen g, int n, int lo, int hi, {double pRandom = 0.2, bool large = false}) {
  final ops = <String>[];
  final args = <List<int>>[];
  final set = <int>{};
  for (var i = 0; i < n; i++) {
    final roll = g.r.nextDouble();
    if (set.isNotEmpty && roll < pRandom) {
      ops.add('getRandom');
      args.add(<int>[]);
      continue;
    }
    final x = g.integer(lo, hi);
    final op = g.pick(const ['insert', 'insert', 'remove', 'search']);
    if (op == 'insert') set.add(x);
    if (op == 'remove') set.remove(x);
    ops.add(op);
    args.add(<int>[x]);
  }
  return Case([ops, args], large: large);
}

/// Inserts [m] values, then [r] getRandom calls in a row, then removes half and [r] more calls.
Case _randomRuns(Gen g, int m, int r, {bool large = false}) {
  final vals = g.distinctInts(m, -2147483648, 2147483647);
  final ops = <String>[];
  final args = <List<int>>[];
  for (final v in vals) {
    ops.add('insert');
    args.add(<int>[v]);
  }
  for (var i = 0; i < r; i++) {
    ops.add('getRandom');
    args.add(<int>[]);
  }
  for (var i = 0; i < m ~/ 2; i++) {
    ops.add('remove');
    args.add(<int>[vals[i]]);
  }
  for (var i = 0; i < r; i++) {
    ops.add('getRandom');
    args.add(<int>[]);
  }
  return Case([ops, args], large: large);
}

final suite = Suite(
  seed: 50213,
  check: _check,
  cases: (g) => [
    Case([
      <String>['insert', 'insert', 'search', 'remove', 'search', 'getRandom'],
      <List<int>>[[10], [20], [10], [10], [10], []],
    ]),
    Case([<String>[], <List<int>>[]]),
    Case([<String>['search'], <List<int>>[[5]]]),
    Case([<String>['remove'], <List<int>>[[5]]]),
    Case([<String>['insert', 'getRandom'], <List<int>>[[7], []]]),
    Case([
      <String>['insert', 'insert', 'insert', 'remove', 'insert', 'getRandom'],
      <List<int>>[[1], [1], [2], [1], [1], []],
    ]),
    Case([
      <String>['insert', 'remove', 'remove', 'insert', 'search', 'getRandom'],
      <List<int>>[[-5], [-5], [-5], [-5], [-5], []],
    ]),
    Case([
      <String>['insert', 'insert', 'insert', 'remove', 'search', 'search', 'search', 'getRandom', 'remove', 'getRandom'],
      <List<int>>[[1], [2], [3], [1], [1], [2], [3], [], [3], []],
    ]),
    Case([
      <String>['insert', 'insert', 'remove', 'remove', 'remove', 'search'],
      <List<int>>[[-2147483648], [2147483647], [2147483647], [-2147483648], [0], [2147483647]],
    ]),
    for (var i = 0; i < 20; i++) _ops(g, g.integer(1, 30), 0, 8),
    for (var i = 0; i < 10; i++) _ops(g, g.integer(20, 200), -50, 50, pRandom: 0.3),
    _randomRuns(g, 100, 300),
    _ops(g, 200000, -2147483648, 2147483647, large: true),
    _ops(g, 200000, 0, 1000, pRandom: 0.25, large: true),
    _randomRuns(g, 60000, 40000, large: true),
  ],
);
