// 2. 3 Divisors
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
/// 
/// 
/// 
int _countDivisors(int x) {
  if (x <= 0) return 0;

  int divisors = 0;
  for (int d = 1; d <= x; d++) {
    if (x % d == 0) {
      divisors++;
      if (divisors > 3) break;
    }
  }
  return divisors;
}

List<int> solve3Divisors(List<int> queries) {
  List<int> result = [];
  for (int n in queries) {
    int count = 0;
    for (int x = 1; x <= n; x++) {
      if (_countDivisors(x) == 3) {
        count++;  
      }
    }
    result.add(count);
  }
  return result;
}

void main() {
  print(solve3Divisors([6])); // expected: [1]
}
