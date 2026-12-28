// 11. All Factor (Or Divisors)
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
List<int> allFactorOrDivisors(int n) {
  final List<int> small = [];
  final List<int> large = [];

  for (int i = 1; i * i <= n; i++) {
    if (n % i == 0) {
      small.add(i);
      if (i != n ~/ i) large.add(n ~/ i);
    }
  }

  return [...small, ...large.reversed];
}

void main() {
  print(allFactorOrDivisors(10)); // expected: [1, 2, 5, 10]
}
