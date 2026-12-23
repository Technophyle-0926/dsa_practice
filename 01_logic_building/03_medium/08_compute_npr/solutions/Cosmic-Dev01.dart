// 8. Compute nPr
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
int computeNpr(int n, int r) {
  if (n < 0 || r < 0 || r > n) {
    throw ArgumentError('Invalid values for n and r. Ensure that n >= 0, r >= 0, and r <= n.');
  }

  int result = 1;
  for (int i = 0; i < r; i++) {
    result *= (n - i);
  }
  return result;
}

void main() {
  print(computeNpr(5, 2)); // expected: 20
}
