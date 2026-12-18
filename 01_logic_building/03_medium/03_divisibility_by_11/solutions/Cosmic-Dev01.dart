// 3. Divisibility by 11
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
/// 

bool divisibility11(String s) {
  int n = s.length;
  int oddSum = 0; int evenSum = 0;

  for(int i = 0; i < n; i++) {
    int digit = int.parse(s[i]);
    if(i % 2 == 0) {
      evenSum += digit;
    } else {
      oddSum += digit;
    }
  }

  return (oddSum - evenSum) % 11 == 0;
}


void main() {
  print(divisibility11("76945")); // expected: true
}
