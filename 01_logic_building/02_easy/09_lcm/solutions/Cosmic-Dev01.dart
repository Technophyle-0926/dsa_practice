// 9. LCM
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
int gcd(int a, int b) {
  while (b != 0) {
    final temp = b;
    b = a % b;
    a = temp;
  }
  return a;
}

int lcm(int a, int b) {
  if (a == 0 || b == 0) return 0;
  final absA = a.abs();
  final absB = b.abs();
  return (absA ~/ gcd(absA, absB)) * absB;
}

void main() {
  print(lcm(10, 5)); // expected: 10
}

