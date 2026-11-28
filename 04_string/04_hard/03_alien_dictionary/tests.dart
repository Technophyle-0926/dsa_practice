import 'package:dsa_practice/testing.dart';

// Constraints (GfG "Alien Dictionary"): 1 <= words.length <= 500, 1 <= |words[i]| <= 100, lowercase a-z.

/// True if [words] are in non-decreasing order when letter c has rank [rank][c].
bool _sortedUnder(List<String> words, List<int> rank) {
  for (var i = 0; i + 1 < words.length; i++) {
    final a = words[i], b = words[i + 1];
    var k = 0;
    while (k < a.length && k < b.length && a.codeUnitAt(k) == b.codeUnitAt(k)) {
      k++;
    }
    if (k < a.length && k < b.length) {
      if (rank[a.codeUnitAt(k)] > rank[b.codeUnitAt(k)]) return false;
    } else if (a.length > b.length) {
      return false;
    }
  }
  return true;
}

/// A non-empty answer must list each letter of the words exactly once, in an order under which
/// the words are sorted. An empty answer must mean no such order exists; every case with more than
/// 8 distinct letters has one, so '' is only verified (by trying every order) on smaller alphabets.
bool _check(List<Object?> args, Object? result) {
  final words = args[0] as List<String>;
  if (result is! String) return false;
  final letters = <int>{for (final w in words) ...w.codeUnits}.toList();
  final rank = List<int>.filled(128, -1);
  if (result.isNotEmpty) {
    if (result.length != letters.length) return false;
    for (var i = 0; i < result.length; i++) {
      final c = result.codeUnitAt(i);
      if (c >= 128 || !letters.contains(c) || rank[c] != -1) return false;
      rank[c] = i;
    }
    return _sortedUnder(words, rank);
  }
  if (letters.length > 8) return false;
  final used = List<bool>.filled(letters.length, false);
  bool anyOrder(int pos) {
    if (pos == letters.length) return _sortedUnder(words, rank);
    for (var i = 0; i < letters.length; i++) {
      if (used[i]) continue;
      used[i] = true;
      rank[letters[i]] = pos;
      final ok = anyOrder(pos + 1);
      used[i] = false;
      if (ok) return true;
    }
    return false;
  }

  return !anyOrder(0);
}

/// [count] random words over [alphabet], sorted by a random order of its letters.
List<String> _sortedWords(Gen g, int count, int maxLen, String alphabet) {
  final order = alphabet.split('')..shuffle(g.r);
  final rank = {for (var i = 0; i < order.length; i++) order[i]: i};
  int cmp(String a, String b) {
    for (var k = 0; k < a.length && k < b.length; k++) {
      if (a[k] != b[k]) return rank[a[k]]! - rank[b[k]]!;
    }
    return a.length - b.length;
  }

  return [for (var i = 0; i < count; i++) g.str(g.integer(1, maxLen), alphabet)]..sort(cmp);
}

/// Sorted words plus one final word that starts with the first word's letter: a cycle.
List<String> _withCycle(Gen g, int count, int maxLen, String alphabet) {
  while (true) {
    final w = _sortedWords(g, count - 1, maxLen, alphabet);
    if (w.first[0] != w.last[0]) return [...w, w.first[0] + g.str(g.integer(0, maxLen - 1), alphabet)];
  }
}

/// Sorted words with a longer word placed right before its own prefix.
List<String> _withBadPrefix(Gen g, int count, int maxLen, String alphabet) {
  final w = _sortedWords(g, count - 2, maxLen - 1, alphabet);
  final i = g.integer(0, w.length - 1);
  return [...w.sublist(0, i + 1), w[i] + g.str(1, alphabet), w[i], ...w.sublist(i + 1)];
}

const _az = 'abcdefghijklmnopqrstuvwxyz';

final suite = Suite(
  seed: 40403,
  check: _check,
  cases: (g) => [
    Case([<String>['baa', 'abcd', 'abca', 'cab', 'cad']]),
    Case([<String>['caa', 'aaa', 'aab']]),
    Case([<String>['a']]),
    Case([<String>['abc']]),
    Case([<String>['ab', 'ab']]),
    Case([<String>['a', 'b', 'a']]),
    Case([<String>['abc', 'ab']]),
    Case([<String>['ab', 'abc']]),
    Case([<String>['z', 'x', 'z']]),
    Case([<String>['z', 'x']]),
    Case([<String>['ab', 'cd', 'ef']]),
    Case([<String>['ab', 'ba', 'ab']]),
    for (var i = 0; i < 12; i++) Case([_sortedWords(g, g.integer(1, 10), 5, _az.substring(0, g.integer(1, 8)))]),
    for (var i = 0; i < 12; i++) Case([[for (var k = g.integer(2, 6); k > 0; k--) g.str(g.integer(1, 4), 'abc')]]),
    for (var i = 0; i < 4; i++) Case([_withCycle(g, g.integer(3, 10), 4, 'abcde')]),
    for (var i = 0; i < 4; i++) Case([_withBadPrefix(g, g.integer(3, 10), 5, 'abcde')]),
    Case([_sortedWords(g, 500, 100, _az)], large: true),
    Case([_sortedWords(g, 500, 4, _az)], large: true),
    Case([_withCycle(g, 500, 100, 'abcdefgh')], large: true),
    Case([_withBadPrefix(g, 500, 100, 'abcdefgh')], large: true),
  ],
);
