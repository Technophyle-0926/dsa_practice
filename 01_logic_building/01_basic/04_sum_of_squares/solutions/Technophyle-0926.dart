// 4. Sum of Squares
// Problem: ../README.md
// Author: Technophyle-0926

/// Required signature: keep the name and parameters, the leaderboard calls it.
int sumSquares(int n) {
  if (n <= 0) return 0;
  return (n * (n + 1) * (2 * n + 1)) ~/ 6;
}

void main() {
  print(sumSquares(2)); // expected: 5
}
