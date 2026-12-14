// 17. Palindrome Number
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
bool palindromeNumber(int n) {
  n = n.abs();
  if (n % 10 == 0 && n != 0) return false;

  int reversedHalf = 0;

  while (n > reversedHalf) {
    reversedHalf = (reversedHalf * 10) + (n % 10);
    n ~/= 10;
  }

  return n == reversedHalf || n == reversedHalf ~/ 10;
}


void main() {
  print(palindromeNumber(12321)); // expected: true
}
