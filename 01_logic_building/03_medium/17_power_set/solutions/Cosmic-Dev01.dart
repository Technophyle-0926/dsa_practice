// 17. Power Set
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
/// Note: Subsets keep the original character order; the list may be in any order.
List<String> powerSet(String s) {
  final result = <String>[''];

  for (var i = 0; i < s.length; i++) {
    result.addAll([for (final subset in result) subset + s[i]]);
  }

  return result;
}

void main() {
  print(powerSet("ab")); // expected: ["", "a", "b", "ab"]
}
