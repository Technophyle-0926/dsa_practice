// 17. Palindrome Number
// Problem: ../README.md
// Author: Technophyle-0926

/// Required signature: keep the name and parameters, the leaderboard calls it.
bool palindromeNumber(int n) {
  final reverse = int.parse(n.abs().toString().split('').reversed.join(''));
  return n.abs() == reverse;
}

void main() {
  print(palindromeNumber(12321)); // expected: true
}
