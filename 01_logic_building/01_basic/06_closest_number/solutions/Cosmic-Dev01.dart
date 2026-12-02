// 6. Closest Number
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
int closestNumber(int n, int m) {
  int q = n ~/ m;
  int a = q * m;
  bool sameSign = (n > 0 && m > 0) || (n < 0 && m < 0);
  int b = (q + (sameSign ? 1 : -1)) * m;
  int diffA = (n - a).abs(), diffB = (n - b).abs();
  if (diffA != diffB) return diffA < diffB ? a : b;
  return a.abs() > b.abs() ? a : b;
}
void main() {
  print(closestNumber(13, 4)); // expected: 12
}
