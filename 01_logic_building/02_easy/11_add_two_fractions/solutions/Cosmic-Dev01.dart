// 11. Add Two Fractions
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
List<int> addTwoFractions(List<int> a, List<int> b) {
  int n1 = a[0], d1 = a[1], n2 = b[0], d2 = b[1];
  if (d1 < 0) { n1 = -n1; d1 = -d1; }
  if (d2 < 0) { n2 = -n2; d2 = -d2; }
  int lcm = d1 * (d2 ~/ _gcd(d1, d2));
  int num = n1 * (lcm ~/ d1) + n2 * (lcm ~/ d2);
  if (num == 0) return [0, 1];
  int g = _gcd(num.abs(), lcm); 
  return [num ~/ g, lcm ~/ g];
}

int _gcd(int a, int b) {
  while (b != 0) { int t = b; b = a % b; a = t; }
  return a;
}

void main() {
  print(addTwoFractions([1, 2], [3, 2])); // expected: [2, 1]
}
