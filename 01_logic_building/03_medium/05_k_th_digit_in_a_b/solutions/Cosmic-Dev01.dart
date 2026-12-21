// 5. K-th Digit in a^b
// Problem: ../README.md
// Author: Cosmic-Dev01

/// Required signature: keep the name and parameters, the leaderboard calls it.
int kThDigitB(int a, int b, int k) {
  if (k < 1) {
    throw ArgumentError('k must be at least 1');
  }
  if (b < 0) {
    throw ArgumentError('b must be non-negative');
  }

  final mod = _powInt(10, k);
  final powerMod = _modPow(a, b, mod);
  final placeDivisor = _powInt(10, k - 1);

  return (powerMod ~/ placeDivisor) % 10;
}

int _powInt(int base, int exp) {
  var result = 1;
  var currentBase = base;
  var currentExp = exp;

  while (currentExp > 0) {
    if (currentExp.isOdd) {
      result *= currentBase;
    }
    currentBase *= currentBase;
    currentExp >>= 1;
  }

  return result;
}

int _modPow(int base, int exp, int mod) {
  if (mod == 1) return 0;

  var result = 1 % mod;
  var currentBase = base % mod;
  if (currentBase < 0) {
    currentBase += mod;
  }
  var currentExp = exp;

  while (currentExp > 0) {
    if (currentExp.isOdd) {
      result = (result * currentBase) % mod;
    }
    currentBase = (currentBase * currentBase) % mod;
    currentExp >>= 1;
  }

  return result;
}

void main() {
  print(kThDigitB(3, 3, 1)); // expected: 7
}
