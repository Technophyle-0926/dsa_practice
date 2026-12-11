// 8. GCD or HCF
// Problem: ../README.md
// Author: Technophyle-0926

/// Required signature: keep the name and parameters, the leaderboard calls it.
int gcdOrHcf(int a, int b) {
  while(b!=0){
    int temp = b;
    b = a%b;
    a = temp;
  }
  return a;
}

void main() {
  print(gcdOrHcf(20, 28)); // expected: 4
}
