// 12. Prime Factorization
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
List<int> primeFactorization(int n) {
  final List<int> factors = [];

  for (int p = 2; p * p <= n; p++) {
    if (n % p == 0) {
      factors.add(p);
      while (n % p == 0) {
        n ~/= p;
      }
    }
  }

  if (n > 1) factors.add(n);
  return factors;
}

void main() {
  print(primeFactorization(100)); // expected: [2, 5]
}
