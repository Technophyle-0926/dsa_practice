// 11. Add Two Fractions
// Problem: ../README.md
// Author: Technophyle-0926

/// Required signature: keep the name and parameters, the leaderboard calls it.
List<int> addTwoFractions(List<int> a, List<int> b) {
  final g = _gcd(a[1], b[1]);
  final denominator = a[1] ~/ g * b[1];
  final numerator = a[0] * (denominator ~/ a[1]) + b[0] * (denominator ~/ b[1]);
  final h = _gcd(numerator, denominator);
  return [numerator ~/ h, denominator ~/ h];
}

int _gcd(int a, int b) {
  while (b != 0) {
    final t = a % b;
    a = b;
    b = t;
  }
  return a;
}

void main() {
  print(addTwoFractions([1, 2], [3, 2])); // expected: [2, 1]
}
