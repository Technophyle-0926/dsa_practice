// 5. Swap Two Numbers
// Problem: ../README.md
// Author: Technophyle-0926

/// Required signature: keep the name and parameters, the leaderboard calls it.
/// Note: Return [a, b] after swapping.
List<int> swapTwoNumbers(int a, int b) {
  final temp = a;
  a = b;
  b = temp;

  return [a, b];
}

void main() {
  print(swapTwoNumbers(2, 3)); // expected: [3, 2]
}
