// 15. N-th term of 1, 3, 6, 10, 15, 21…
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
/// Note: 1-based: n = 1 gives 1.
int nthTriangularNumber(int n) {
  if(n < 1) {
    throw ArgumentError("Input must be a positive integer.");
  }
  return n * (n + 1) ~/ 2;
}

void main() {
  print(nthTriangularNumber(3)); // expected: 6
}
