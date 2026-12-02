// 4. Check Power
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
bool checkPower(int x, int y) {
  if (y == 1) return true;
  if (x <= 1 || y <= 0) return false;

  int a = 1;
  while (a < y) {
    a *= x;
  }
  return a == y;
}

void main() {
  print(checkPower(2, 8)); // expected: true
}
