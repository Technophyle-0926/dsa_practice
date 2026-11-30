// 2. Reverse Digits
// Problem: ../README.md
// Author: Technophyle-0926

/// Required signature: keep the name and parameters, the leaderboard calls it.
int reverseDigits(int n) {
  return int.parse(n.toString().split('').reversed.join());
}

void main() {
  print(reverseDigits(122)); // expected: 221
}
