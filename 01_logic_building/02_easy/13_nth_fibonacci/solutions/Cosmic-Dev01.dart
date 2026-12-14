// 13. Nth Fibonacci
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
int nthFibonacci(int n) {
  if(n < 0) {
    throw ArgumentError("Input must be a non-negative integer.");
  }
  if(n == 0) return 0;
  if(n == 1) return 1;
  int a = 0, b = 1, c;
  for(int i = 2; i <= n; i++) {
    c = a + b;
    a = b;
    b = c;
  }
  return b;
}

void main() {
  print(nthFibonacci(2)); // expected: 1
}
