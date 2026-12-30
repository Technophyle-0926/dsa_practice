// 16. Binomial Coefficient
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
/// Note: Return 0 when k > n.
int binomialCoefficient(int n, int k) {
  if (k > n) return 0;

  if (k > n - k) k = n - k;

  int result = 1;
  for (int i = 0; i < k; i++) {
    result = result * (n - i) ~/ (i + 1);
  }
  return result;
}

void main() {
  print(binomialCoefficient(4, 2)); // expected: 6
}
