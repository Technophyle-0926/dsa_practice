// 4. Divisibility by 13
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.

bool divisibility13(String s) {
  final digits = s.trim();
  if (digits.isEmpty) {
    throw FormatException('Input string cannot be empty');
  }

  var a = 0;
  for (var i = 0; i < digits.length; i++) {
    final code = digits.codeUnitAt(i);
    if (code < 48 || code > 57) {
      throw FormatException('Invalid digit in "$s"');
    }
    a = (a * 10 + (code - 48)) % 13;
  }

  return a == 0;
}

void main() {
  print(divisibility13("2911285")); // expected: true
}
