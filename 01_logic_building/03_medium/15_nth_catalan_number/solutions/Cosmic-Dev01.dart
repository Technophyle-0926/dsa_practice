// 15. nth Catalan Number
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
int nthCatalanNumber(int n) {
  final catalan = List<int>.filled(n + 1, 0);
  catalan[0] = 1;

  for (int i = 1; i <= n; i++) {
    for (int j = 0; j < i; j++) {
      catalan[i] += catalan[j] * catalan[i - 1 - j];
    }
  }

  return catalan[n];
}

void main() {
  print(nthCatalanNumber(3)); // expected: 5
}
