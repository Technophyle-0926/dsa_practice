// 7. Pair Cube Count
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
int pairCubeCount(int n) {
 int count = 0;
  for (int i = 1; i <= n; i++) {
    for (int j = i; j <= n; j++) {
      if (i * i * i + j * j * j == n) {
        count++;
      }
    }
  }
  return count;
}

void main() {
  print(pairCubeCount(9)); // expected: 2
}
