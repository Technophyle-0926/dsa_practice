// 13. Largest Prime factor
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
int largestPrimeFactor(int n) {
  int largest = 1;

  while (n % 2 == 0) {
    largest = 2;
    n ~/= 2;
  }

  for (int p = 3; p * p <= n; p += 2) {
    while (n % p == 0) {
      largest = p;
      n ~/= p;
    }
  }

  return n > 1 ? n : largest;
}

void main() {
  print(largestPrimeFactor(6)); // expected: 3
}
