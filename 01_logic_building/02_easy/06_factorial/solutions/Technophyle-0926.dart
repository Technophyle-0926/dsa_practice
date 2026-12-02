// 6. Factorial
// Problem: ../README.md
// Author: Technophyle-0926

/// Required signature: keep the name and parameters, the leaderboard calls it.
int factorial(int n) {
  int value = 1;
  for (int i = 2; i <= n; i++) {
    value *= i;
  }
  return value;
}

void main() {
  print(factorial(5)); // expected: 120
}
