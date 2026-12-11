// 9. LCM
// Problem: ../README.md
// Author: Technophyle-0926

/// Required signature: keep the name and parameters, the leaderboard calls it.
int lcm(int a, int b) {
  var x = a, y = b;
  while (y != 0) {
    final t = x % y;
    x = y;
    y = t;
  }
  return a ~/ x * b;
}

void main() {
  print(lcm(10, 5)); // expected: 10
}
