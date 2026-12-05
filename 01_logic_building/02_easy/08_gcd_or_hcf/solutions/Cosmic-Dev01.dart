// 8. GCD or HCF
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
int gcdOrHcf(int a, int b) {
  while (b != 0) {
    final int remainder = a % b;
    a = b;
    b = remainder;
  }
  return a;
}

void main() {
  print(gcdOrHcf(20, 28)); // expected: 4
}
