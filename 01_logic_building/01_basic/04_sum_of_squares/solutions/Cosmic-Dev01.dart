// 4. Sum of Squares
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
int sumSquares(int n) {
  var sum = 0;
  for (var i = 1; i <= n; i++) {
    sum += i * i;
  }
  return sum;
}

void main() {
  print(sumSquares(2)); // expected: 5
}
