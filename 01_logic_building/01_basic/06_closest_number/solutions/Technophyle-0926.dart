// 6. Closest Number
// Problem: ../README.md
// Author: Technophyle-0926

/// Required signature: keep the name and parameters, the leaderboard calls it.
int closestNumber(int n, int m) {
  final rounded = (n/m).truncate();
  final light1 = rounded * m;
  final step = (n * m) > 0 ? m : -m;
  final light2 = light1 + step;
  final value = (n - light1).abs() < (n - light2).abs() ? light1 : light2;
  return value;
}

void main() {
  print(closestNumber(13, 4)); // expected: 12
}
