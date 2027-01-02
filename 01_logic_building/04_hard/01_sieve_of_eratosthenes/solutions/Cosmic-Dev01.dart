// 1. Sieve of Eratosthenes
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
List<int> sieveEratosthenes(int n) {
  final primes = List<bool>.filled(n + 1, true);
  primes[0] = false;
  primes[1] = false;

  for (var i = 2; i * i <= n; i++) {
    if (primes[i]) {
      for (var j = i * i; j <= n; j += i) {
        primes[j] = false;
      }
    }
  }

  return [for (var i = 2; i <= n; i++) if (primes[i]) i];
}

void main() {
  print(sieveEratosthenes(10)); // expected: [2, 3, 5, 7]
}
