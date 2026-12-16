// 13. Nth Fibonacci
// Problem: ../README.md
// Author: Technophyle-0926

/// Required signature: keep the name and parameters, the leaderboard calls it.
int nthFibonacci(int n) {
  if (n <= 0) return 0;
  if (n == 1) return 1;

  int a = 0;
  int b = 1;
  int current;

  for (int i = 2; i <= n; i++) {
    current = a + b;
    a = b;
    b = current;
  }

  return b;
}

void main() {
  print(nthFibonacci(2)); // expected: 1
}
