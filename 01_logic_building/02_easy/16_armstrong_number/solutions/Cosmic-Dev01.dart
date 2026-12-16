// 16. Armstrong Number
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
bool armstrongNumber(int n) {
  if (n < 0) return false;
  if (n < 10) return true; 

  int digits = 0;
  for (int temp = n; temp > 0; temp ~/= 10) {
    digits++;
  }

  int sum = 0;
  for (int temp = n; temp > 0; temp ~/= 10) {
    int digit = temp % 10;

    int power = 1;
    for (int i = 0; i < digits; i++) {
      power *= digit;
    }

    sum += power;
    if (sum > n) return false; 
  }

  return sum == n;
}

void main() {
  print(armstrongNumber(153)); // expected: true
}
