// 14. Decimal to Binary
// Problem: ../README.md
// Author: Technophyle-0926

/// Required signature: keep the name and parameters, the leaderboard calls it.
String decimalBinary(int n) {
  String binary = n.toRadixString(2);
  return binary;
}

void main() {
  print(decimalBinary(12)); // expected: "1100"
}
