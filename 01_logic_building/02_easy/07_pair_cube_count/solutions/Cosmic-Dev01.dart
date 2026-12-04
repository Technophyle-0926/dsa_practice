// 7. Pair Cube Count
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
import 'dart:math';

int pairCubeCount(int n) {
  if (n <= 0) return 0;

  int count = 0;

  for (int i = 1; i * i * i <= n; i++) {
    int a = n - i * i * i;
    if (a < 0) break;

    int j = pow(a, 1 / 3).round();
    while ((j + 1) * (j + 1) * (j + 1) <= a) {
      j++;
    }
    while (j * j * j > a) {
      j--;
    }

    if (j >= i && j * j * j == a) {
      count += (i == j) ? 1 : 2;
    }
  }

  return count;
}
void main() {
  print(pairCubeCount(9)); // expected: 2
}
