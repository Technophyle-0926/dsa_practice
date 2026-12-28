// 10. Pascal’s Triangle
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
/// Note: Return the first n rows, row i having i + 1 entries.
List<List<int>> pascalsTriangle(int n) {
  final List<List<int>> triangle = [];

  for (int i = 0; i < n; i++) {
    final List<int> row = List.filled(i + 1, 1);

    for (int j = 1; j < i; j++) {
      row[j] = triangle[i - 1][j - 1] + triangle[i - 1][j];
    }

    triangle.add(row);
  }

  return triangle;
}

void main() {
  print(pascalsTriangle(4)); // expected: [[1], [1, 1], [1, 2, 1], [1, 3, 3, 1]]
}
