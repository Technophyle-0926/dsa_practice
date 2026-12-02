// 16. Armstrong Number
// Problem: ../README.md
// Author: Technophyle-0926

import 'dart:math';

/// Required signature: keep the name and parameters, the leaderboard calls it.
bool armstrongNumber(int n) {
  final list = n.abs().toString().split('');
  final power = list.length;
  int sum = 0;
  for (String digit in list) {
    sum += pow(int.parse(digit), power).toInt();
  }
  return sum == n.abs();
}

void main() {
  print(armstrongNumber(153)); // expected: true
}
