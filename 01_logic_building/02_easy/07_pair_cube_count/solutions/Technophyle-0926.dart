// 7. Pair Cube Count
// Problem: ../README.md
// Author: Technophyle-0926

import 'dart:math';

/// Required signature: keep the name and parameters, the leaderboard calls it.
int pairCubeCount(int n) {
  int count = 0;
  int a = 1;
  int b = pow(n, 1 / 3).round();
  if (b * b * b > n) b--;

  while (a <= b) {
    int sum = a * a * a + b * b * b;
    if (sum == n) {
      count += (a == b) ? 1 : 2;
      a++;
      b--;
    } else if (sum < n) {
      a++;
    } else {
      b--;
    }
  }
  return count;
}

void main() {
  print(pairCubeCount(9)); // expected: 2
}
