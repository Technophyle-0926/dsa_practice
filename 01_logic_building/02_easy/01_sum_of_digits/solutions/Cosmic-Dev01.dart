// 1. Sum of Digits
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
int sumDigits(int n) {
  return n.abs().toString().split('').map(int.parse).reduce((a, b) => a + b);
}

void main() {
  print(sumDigits(687)); // expected: 21
}
