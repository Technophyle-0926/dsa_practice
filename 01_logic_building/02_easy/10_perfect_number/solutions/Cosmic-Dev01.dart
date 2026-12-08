// 10. Perfect Number
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
bool perfectNumber(int n) {
  if (n <= 1) {
    return false;
  }

  int sum = 1;

  for (int i = 2; i * i <= n; i++) {
    if (n % i == 0) {
      sum += i;
      if (i != n ~/ i) {
        sum += n ~/ i;
      }
    }
  }

  return sum == n;
}

void main() {
  print(perfectNumber(15)); // expected: false
}
