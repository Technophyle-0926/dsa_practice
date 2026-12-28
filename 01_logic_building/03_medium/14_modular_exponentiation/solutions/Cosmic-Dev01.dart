// 14. Modular Exponentiation
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
int modularExponentiation(int x, int n, int M) {
  int result = 1 % M;
  int base = x % M;

  while (n > 0) {
    if (n.isOdd) result = result * base % M;
    base = base * base % M;
    n ~/= 2;
  }

  return result;
}

void main() {
  print(modularExponentiation(3, 2, 4)); // expected: 1
}
