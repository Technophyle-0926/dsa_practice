// 9. Compute nCr
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
int computeNcr(int n, int r) {
  if (n < 0 || r < 0 || r > n) {
    return 0;
  }
  if (r == 0 || r == n) {
    return 1;
  }

  final k = r < n - r ? r : n - r;
  var result = 1;

  for (var i = 1; i <= k; i++) {
    result = result * (n - k + i) ~/ i;
  }

  return result;
}

void main() {
  print(computeNcr(5, 2)); // expected: 10
}
