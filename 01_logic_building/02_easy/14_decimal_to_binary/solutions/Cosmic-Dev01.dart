// 14. Decimal to Binary
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
String decimalBinary(int n) {
  if(n < 0) {
    throw ArgumentError("Input must be a non-negative integer.");
  }
  if(n == 0) return "0";
  String binary = "";
  while(n > 0) {
    binary = (n % 2).toString() + binary;
    n ~/= 2;
  }
  return binary;
}

void main() {
  print(decimalBinary(12)); // expected: "1100"
}
