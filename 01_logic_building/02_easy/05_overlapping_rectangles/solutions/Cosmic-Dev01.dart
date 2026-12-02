// 5. Overlapping Rectangles
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
bool overlappingRectangles(List<int> l1, List<int> r1, List<int> l2, List<int> r2) {
  if (l1[0] >= r2[0] || l2[0] >= r1[0]) {
    return false;
  }

  if (l1[1] >= r2[1] || l2[1] >= r1[1]) {
    return false;
  }

  return true;
}

void main() {
  print(overlappingRectangles([0, 10], [10, 0], [5, 5], [15, 0])); // expected: true
}
