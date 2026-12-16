// 1. Square Root
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
int squareRoot(int n) {
  if(n < 0) {
    throw ArgumentError("Input must be a non-negative integer.");
  }
  int i = 1;
  while(i * i <= n) {
    i++;
  }
  return i - 1;
}

void main() {
  print(squareRoot(4)); // expected: 2
}
