// 18. Digit Root
// Problem: ../README.md
// Author: Technophyle-0926

/// Required signature: keep the name and parameters, the leaderboard calls it.
int digitRoot(int n) {
  return n < 1 ? 0 : 1 + (n-1) % 9;
}

void main() {
  print(digitRoot(1)); // expected: 1
}
