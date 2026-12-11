// 12. Day of the Week
// Problem: ../README.md
// Author: Technophyle-0926

/// Required signature: keep the name and parameters, the leaderboard calls it.
int dayWeek(int d, int m, int y) {
  const t = [0, 3, 2, 5, 0, 3, 5, 1, 4, 6, 2, 4];
  if (m < 3) y -= 1;
  return (d + t[m - 1] + y + y ~/ 4 - y ~/ 100 + y ~/ 400) % 7;
}

void main() {
  print(dayWeek(30, 8, 2010)); // expected: 1
}
