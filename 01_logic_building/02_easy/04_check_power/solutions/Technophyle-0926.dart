// 4. Check Power
// Problem: ../README.md
// Author: Technophyle-0926

/// Required signature: keep the name and parameters, the leaderboard calls it.
bool checkPower(int x, int y) {
  if (x == 1) return y == 1;
  if (y == 1) return true;
  if (x == 0) return y == 0;
  if (y <= 0) return false;

  while (y % x == 0) {
    y ~/= x;
  }
  return y == 1;
}

void main() {
  print(checkPower(2, 8)); // expected: true
}
