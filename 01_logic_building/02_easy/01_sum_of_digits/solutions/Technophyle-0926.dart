// 1. Sum of Digits
// Problem: ../README.md
// Author: Technophyle-0926

/// Required signature: keep the name and parameters, the leaderboard calls it.
int sumDigits(int n) {
  final list = n.toString().split('');
  final sum = list.map((e) => int.parse(e)).reduce((a, b) => a + b);
  return sum;
}

void main() {
  print(sumDigits(687)); // expected: 21
}
