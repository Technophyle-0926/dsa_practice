// 18. Digit Root
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
int digitRoot(int n) {
  if (n == 0) return 0;
  return 1 + ((n - 1) % 9);
}


void main() {
  print(digitRoot(1)); // expected: 1
}
