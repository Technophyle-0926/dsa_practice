// 5. Overlapping Rectangles
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
bool overlappingRectangles(List<int> l1, List<int> r1, List<int> l2, List<int> r2) {
  for (int i = 0; i < 2; i++) {
    if (l1[i] >= r2[i] || l2[i] >= r1[i]) {
      return false;
    }
  }
  return true;
}

void main() {
  print(overlappingRectangles([0, 10], [10, 0], [5, 5], [15, 0])); // expected: true
}
