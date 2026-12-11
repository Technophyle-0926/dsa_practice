// 10. Perfect Number
// Problem: ../README.md
// Author: Technophyle-0926

/// Required signature: keep the name and parameters, the leaderboard calls it.
bool perfectNumber(int n) {
  if (n < 6 || n.isOdd) return false;

  int sum = 1;
  for (int i = 2; i * i <= n; i++) {
    if (n % i == 0) {
      sum += i;
      final pair = n ~/ i;
      if (pair != i) sum += pair;
      if (sum > n) return false;
    }
  }
  return sum == n;
}

void main() {
  print(perfectNumber(15)); // expected: false
}
